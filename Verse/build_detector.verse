using { /Verse.org/Simulation }

build_detector:= class:
    BuildZone:build_zone
    Config:game_config
    TimeHandler:time_handler
    Song:song
    SongCompleteEvent:event()
    var HitEventSubscriptions:[]cancelable = array{}

    Start()<suspends>:void={
        if (Player := BuildZone.PlayerOP?):
            for:
                Detector:BuildZone.Detectors
                PropMover:= Detector.PropMover
            do:
                PropMover.Enable()
                PropMover.Begin()

            race:
                SongCompleteEvent.Await()
                loop:
                    Detector := BuildZone.LeftHitEvent.Await()
                    spawn {NewBuildDetected(Detector, Player, Song)}
                    Sleep(0.0)
                loop:
                    Detector := BuildZone.RightHitEvent.Await()
                    spawn {NewBuildDetected(Detector, Player, Song)}
                    Sleep(0.0)
    }

    Cleanup():void={
        Print("BuildDetector Cleanup called")
        for (Subscription:HitEventSubscriptions) do Subscription.Cancel
    }

    OnPropHit(Detector:note_detector, Player:player, SongData:song):void={
        spawn{NewBuildDetected(Detector, Player, SongData)}
    }

    NewBuildDetected(Detector:note_detector, Player:player, SongData:song)<suspends>:void={
        Detector.PropMover.Reset()
        BuildChartTime := TimeHandler.GetChartTime()

        Print(
            "BuildDetected: Note={Detector.Note.ToString()}, Lane={Detector.Lane.ToString()}, " +
            "BuildChartTime={BuildChartTime}, SongName ={SongData.Name}"
        )

        BuildZone.BuildEvent.Signal(Detector.Note, Detector.Lane, BuildChartTime)
        Sleep(Config.DestructionDelay)

        ExplosiveDevice := if (Detector.Lane = lane_enum.LeftLane) then BuildZone.LeftExplosive else BuildZone.RightExplosive

        ExplosiveDevice.Reset()
        ExplosiveDevice.Explode(Player)

        DelayTicks(2)

        Detector.PropMover.Begin()
    }