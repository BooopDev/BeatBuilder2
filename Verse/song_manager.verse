using { /Fortnite.com/Devices }
using { /Verse.org/Simulation }
using { /UnrealEngine.com/Temporary/Diagnostics }

song_manager := class:
    SongCompleteEvent:event() = event(){}

    StartSong(Song:song, Track:track, BuildZones:[]build_zone, Config:game_config)<suspends>:void={
        SongStartArray := for (BuildZone:BuildZones, Player := BuildZone.PlayerOP?):
            (BuildZone, Player, Song, Track, Config)

        ArraySync(SongStartArray, StartPlaying)
    }

    StartPlaying(BuildZone:build_zone, Player:player, Song:song, Track:track, Config:game_config)<suspends>:void={
        BuildZone.ResetData()

        TimeHandler:= time_handler{}
        TimeHandler.Start(Track.StartDelay)
    
        BeatSpawner:beat_spawner = beat_spawner:
            BuildZone:= BuildZone
            Config:= Config
            Track:= Track
            TimeHandler:= TimeHandler
            SongCompleteEvent := SongCompleteEvent

        BuildDetector:build_detector = build_detector:
            BuildZone:= BuildZone
            Song := Song
            Config:= Config
            TimeHandler:= TimeHandler
            SongCompleteEvent := SongCompleteEvent

        ScoreManager:score_manager = score_manager:
            BuildZone:= BuildZone
            Config:= Config
            NotedMissedEvent:= BeatSpawner.NotedMissedEvent
            SongCompleteEvent := SongCompleteEvent

        spawn {PlayAudio(Song.AudioPlayer, Player, Track.StartDelay - Config.InputOffset)}

        race:
            BeatSpawner.Start()
            BuildDetector.Start()
            ScoreManager.Start()
            BuildZone.ExitEvent.Await()
            Sleep(Song.Duration + Track.StartDelay + 2.0)

        BeatSpawner.Cleanup()
        BuildDetector.Cleanup()
        ScoreManager.Cleanup(Player)

        SongCompleteEvent.Signal()
        Song.AudioPlayer.Stop(Player)
        BuildZone.ResetData()
    }

    PlayAudio(AudioPlayer:audio_player_device, Player:player, Delay:float)<suspends>:void={
        Sleep(Delay)
        AudioPlayer.Play(Player)
    }
