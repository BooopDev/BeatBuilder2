using { /Fortnite.com/Devices }
using { /Verse.org/Simulation }
using { /UnrealEngine.com/Temporary/Diagnostics }

song_manager := class:
    var SongActive:logic = false
    var EarlyExit:logic = false

    StartSong(Song:song, Track:track, BuildZones:[]build_zone, GameManager:game_manager)<suspends>:void={
        SongStartArray := for (BuildZone:BuildZones, PlayerData := BuildZone.CurrentPlayerDataOP?):
            (BuildZone, PlayerData, Song, Track, GameManager)

        ArraySync(SongStartArray, StartPlaying)
    }

    StartPlaying(BuildZone:build_zone, PlayerData:player_data, Song:song, Track:track, GameManager:game_manager)<suspends>:void={
        BuildZone.ResetData()
        PlayerData.ResetData()
        SongCompleteEvent:event() = event(){}

        TimeHandler := time_handler{}
    
        BeatSpawner:beat_spawner = beat_spawner:
            BuildZone := BuildZone
            Config := GameManager.GameConfig
            Track := Track
            TimeHandler := TimeHandler
            SongCompleteEvent := SongCompleteEvent

        BuildDetector:build_detector = build_detector:
            BuildZone := BuildZone
            Song := Song
            Config := GameManager.GameConfig
            TimeHandler := TimeHandler
            SongCompleteEvent := SongCompleteEvent

        ScoreManager:score_manager = score_manager:
            PlayerData := PlayerData
            BuildZone := BuildZone
            Config := GameManager.GameConfig
            NotedMissedEvent := BeatSpawner.NotedMissedEvent
            SongCompleteEvent := SongCompleteEvent

        set SongActive = true

        race:
            sync:
                TimeHandler.Start(Track.StartDelay)
                PlayAudio(Song.AudioPlayer, PlayerData.Player, Track.StartDelay - GameManager.GameConfig.InputOffset)
                BeatSpawner.Start()
                BuildDetector.Start()
                ScoreManager.Start()
            block:
                BuildZone.PlayerExitEvent.Await()
                set EarlyExit = true
                SongCompleteEvent.Signal()
                Sleep(1.0)
            block:
                Sleep(Song.Duration + Track.StartDelay)
                SongCompleteEvent.Signal()
                Sleep(1.0)

        set SongActive = false
        BeatSpawner.Cleanup()
        BuildDetector.Cleanup()
        ScoreManager.Cleanup(PlayerData.Player)
        Song.AudioPlayer.Stop(PlayerData.Player)

        PlayerDataActive := logic{PlayerData.Player.IsActive[]}
        ScoreScreenOP := PlayerData.UIManager.ScoreScreenOP
        Print(EarlyExit.ToString() + " " + PlayerDataActive.ToString())

        if (not EarlyExit?, PlayerDataActive, ScoreScreen := ScoreScreenOP?):
            Print("Showing Score Screen")
            ScoreScreen.UpdateData(PlayerData)
            ScoreScreen.ShowInteractive()
            GameManager.GameConfig.GoldGranter.GrantItem(PlayerData.Player)
        else:
            Print("Skipping Score Screen")

        GameManager.GameConfig.HubTeleporter.Teleport(PlayerData.Player)
        GameManager.GameConfig.NoteTracker.Assign(PlayerData.Player)
        BuildZone.Unregister()
        BuildZone.ResetData()
        PlayerData.ResetData()
    }

    PlayAudio(AudioPlayer:audio_player_device, Player:player, Delay:float)<suspends>:void={
        Sleep(Delay)
        if (SongActive?):
            AudioPlayer.Play(Player)
    }
