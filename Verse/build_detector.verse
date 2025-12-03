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
                Lane := Detector.Lane
                Note := Detector.Note
                PropMover:= Detector.PropMover
            do:
                PropMover.Enable()
                PropMover.Begin()
                PropHitEvent := PropMover.PropHitEvent.SubscribeEmpty(OnPropHit, (Detector, Player, Song))
                set HitEventSubscriptions += array{PropHitEvent}

            SongCompleteEvent.Await()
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