using { /Fortnite.com/Devices }
using { /Verse.org/Simulation }

score_manager:= class:
    BuildZone:build_zone
    Config:game_config
    NotedMissedEvent:event()
    SongCompleteEvent:event()
    var CurrentStreak:int = 0
    
    Start()<suspends>:void={
        if (Player:= BuildZone.PlayerOP?):
            Config.ScoreHUDDevice.Show(Player, S2M("{BuildZone.CurrentScore}"))
                
            race:
                SongCompleteEvent.Await()
                loop:
                    AwaitBuildEvent()
                loop:
                    AwaitMissEvent()
    }

    Cleanup(Player:player):void={
        Config.ScoreHUDDevice.Hide(Player)
        Config.ComboHUDDevice.Hide(Player)
    }

    AwaitBuildEvent()<suspends>:void={
        BuildData:= BuildZone.BuildEvent.Await()
        if (Result:= BuildData.OverlapsNote()?, Window:= Result(0), Prop:= Result(1), Player:= BuildZone.PlayerOP?):
            if (Window.Name <> "Miss"):
                set BuildZone.CurrentScore += Window.Score
                set CurrentStreak += 1

                if (CurrentStreak > BuildZone.LongestStreak):
                    set BuildZone.LongestStreak = CurrentStreak

            Window.HUDDevice.Show(Player)
            Config.ComboHUDDevice.Show(Player, S2M("X{CurrentStreak}"))
            Config.ScoreHUDDevice.Show(Player, S2M("{BuildZone.CurrentScore}"))
            Prop.Dispose()
    }
    
    AwaitMissEvent()<suspends>:void={
        NotedMissedEvent.Await()
        if (Player:= BuildZone.PlayerOP?, Window:= Config.TimingWindows[Config.TimingWindows.Length - 1]):
            set CurrentStreak = 0
            Window.HUDDevice.Show(Player)
            Config.ComboHUDDevice.Show(Player, S2M(""))
    }

    (BuildData:tuple(note_type,lane_enum,float)).OverlapsNote()<transacts>:?tuple(note_window,creative_prop)={
        BuildStruct := BuildData(0)
        BuildLane := BuildData(1)
        BuildTime:= BuildData(2)

        var BestMatch:?tuple(note_window,creative_prop) = false
        var BestWindowIndex:int = Config.TimingWindows.Length
        var TotalPre:float = 0.0
        var TotalPost:float = 0.0

        Print(
            "CheckingOverlap: Struct={BuildStruct.ToString()}, Lane={BuildLane.ToString()}, " +
            "BuildTime={BuildTime}"
        )

        for:
            NoteData:BuildZone.NoteQueue
            NoteStruct := NoteData(0)
            NoteLane := NoteData(1)
            NoteTime := NoteData(2)
            NoteProp := NoteData(3)
            NoteProp.IsValid[]
            NoteStruct = BuildStruct
            NoteLane = BuildLane
        do:
            Delta := (BuildTime + Config.InputOffset) - NoteTime
            set TotalPre = 0.0
            set TotalPost = 0.0

            Print(
                "CandidateNote: Struct={NoteStruct.ToString()}, Lane={NoteLane.ToString()}, " +
                "NoteTime={NoteTime}, Delta={Delta}"
            )

            for (Index -> Window:Config.TimingWindows):
                set TotalPre  += Window.PreDelay
                set TotalPost += Window.PostDelay
                if (Delta >= -TotalPre and Delta <= TotalPost and Index < BestWindowIndex):
                    set BestWindowIndex = Index
                    set BestMatch = option{(Window, NoteProp)}
        
        if (BestMatch?):
            return BestMatch
        else if (MissWindow := Config.TimingWindows[Config.TimingWindows.Length - 1]):
            return option{(MissWindow, creative_prop{})}
        else:
            return false
    }