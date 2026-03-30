using { /Fortnite.com/Devices }
using { /Verse.org/Simulation }

score_manager:= class:
    PlayerData:player_data
    BuildZone:build_zone
    Config:game_config
    NotedMissedEvent:event()
    SongCompleteEvent:event()

    Start()<suspends>:void={
        set PlayerData.CurrentScore = 0
        set PlayerData.CurrentStreak = 0

        Config.ScoreHUDDevice.Show(PlayerData.Player, S2M("{PlayerData.CurrentScore}"))
            
        race:
            SongCompleteEvent.Await()
            loop:
                BuildData := BuildZone.BuildEvent.Await()
                AwaitBuildEvent(BuildData)
            loop:
                NotedMissedEvent.Await()
                HandleMiss(PlayerData.Player)
    }

    Cleanup(Player:player):void={
        Config.ScoreHUDDevice.Hide(Player)
        Config.ComboHUDDevice.Hide(Player)
    }

    Reset():void={
        set PlayerData.CurrentStreak = 0
    }

    AwaitBuildEvent(BuildData:tuple(note_type,lane_enum,float))<suspends>:void={
        if:
            Result := BuildData.OverlapsNote[]
            Window := Result(0)
            Prop := Result(1)
        then:
            if (not PlayerData.ScoreData[Window], set PlayerData.ScoreData[Window] = 0){}
             
            if (set PlayerData.ScoreData[Window] += 1):
                Print("{Window.Name} +1")
            
            NoteScore := Floor[Config.BaseNoteScore * Window.ScoreMultiplier] or 0
            set PlayerData.CurrentScore += NoteScore

            set PlayerData.CurrentStreak += 1
            if (PlayerData.CurrentStreak > PlayerData.LongestStreak):
                set PlayerData.LongestStreak = PlayerData.CurrentStreak

            Window.HUDDevice.Show(PlayerData.Player)
            Config.ComboHUDDevice.Show(PlayerData.Player, S2M("X{PlayerData.CurrentStreak}"))
            Config.ScoreHUDDevice.Show(PlayerData.Player, S2M("{PlayerData.CurrentScore}"))
            Prop.Dispose()
        else:
            HandleMiss(PlayerData.Player)
    }

    HandleMiss(Player:player):void={
        set PlayerData.MissedNotes += 1
        set PlayerData.CurrentStreak = 0
        Config.MissHUDDevice.Show(Player)
        Config.ComboHUDDevice.Show(Player, S2M(""))
    }

    (BuildData:tuple(note_type,lane_enum,float)).OverlapsNote()<transacts><decides>:tuple(note_window,creative_prop)={
        BuildStruct := BuildData(0)
        BuildLane := BuildData(1)
        BuildTime:= BuildData(2)

        var BestMatch:?tuple(note_window,creative_prop) = false
        var BestWindowIndex:int = Config.TimingWindows.Length
        var TotalPre:float = 0.0
        var TotalPost:float = 0.0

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

            # Print(
            #     "CandidateNote: Struct={NoteStruct.ToString()}, Lane={NoteLane.ToString()}, " +
            #     "NoteTime={NoteTime}, Delta={Delta}"
            # )

            for (Index -> Window:Config.TimingWindows):
                set TotalPre  += Window.PreDelay
                set TotalPost += Window.PostDelay
                if (Delta >= -TotalPre and Delta <= TotalPost and Index < BestWindowIndex):
                    set BestWindowIndex = Index
                    set BestMatch = option{(Window, NoteProp)}
        
        return BestMatch?
    }