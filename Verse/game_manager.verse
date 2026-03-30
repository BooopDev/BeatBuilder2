using { /Fortnite.com/Devices }
using { /Verse.org/Simulation }
using { /UnrealEngine.com/Temporary/Diagnostics }
using { /UnrealEngine.com/Temporary/UI }
using { /Verse.org/Random }
using { /UnrealEngine.com/Temporary/SpatialMath }

game_manager := class(creative_device):
    @editable BuildZones:[]build_zone = array{}
    @editable Lobbies:[]lobby_manager = array{}
    @editable AudioPlayerBindings:[]song_audio_binding = array{}
    @editable GameConfig:game_config = game_config{}

    @editable CreateLobbyButton:button_device = button_device{}
    @editable JoinLobbyButton:button_device = button_device{}

    @editable TestProp:creative_prop = creative_prop{}

    @editable SongSwitches:[]song_switch = array{}
    @editable DifficultySwitches:[]song_switch = array{}

    var Songs:[]song = array{}
    var PlayerList:[player]player_data = map{}
    SessionManager:session_manager = session_manager{}


    OnBegin<override>()<suspends>:void={
        InitializeSongs()

        CreateLobbyButton.InteractedWithEvent.Subscribe(OnCreateLobbyInteracted)
        JoinLobbyButton.InteractedWithEvent.Subscribe(OnJoinLobbyInteracted)

        SessionManager.Initialize(Self)
        for (Lobby:Lobbies) do Lobby.Initialize(Self)
        for (BuildZone:BuildZones) do BuildZone.Initialize()

        Print("{Lobbies.Length} Lobbies Found")
        Print ("{Songs.Length} Songs Found")
        Print("{BuildZones.Length} Buildzones Found")
        # spawn {TestLoop()}
    }

    TestLoop()<suspends>:void={
        if (FortChar := GetPlayspace().GetFortCharacter[0]):
            loop:
                Sleep(0.2)
                Print("TestProp: {TestProp.GetTransform().Translation}\n Player: {FortChar.GetTransform().Translation}")
    }

    InitializeSongs():void={
        set Songs = array:
            songs.bbl_drizzy{}
            songs.bussin{}
            songs.invincible{}
            songs.uwu_burst{}
            songs.the_raven{}
            songs.dead_of_night{}
            songs.fearless{}
            songs.royalty{}
            songs.bussin_snapped{}
            songs.favela{}

        BindingNames := for (Binding:AudioPlayerBindings) do Binding.SongName
        SongNames := for (Song:Songs) do Song.Name

        if (BindingNames.HasDuplicates[]):
            Debug.LogError("Duplicate Audio Player Binding Names Found")
        if (SongNames.HasDuplicates[]):
            Debug.LogError("Duplicate Songs Found")
        
        var SuccessCount:int = 0
        
        for:
            Song:Songs
            AudioPlayerBinding:AudioPlayerBindings
            AudioPlayerBinding.SongName = Song.Name
        do:
            set Song.AudioPlayer = AudioPlayerBinding.AudioPlayer
            set SuccessCount += 1
            
        if (SuccessCount <> Songs.Length):
            Debug.LogError("Not all Songs were matched with an Audio Player Binding")
    }

    OnCreateLobbyInteracted(Agent:agent):void={
        if (Player := Agent.TryGetPlayer[]):
            spawn { TryCreateLobby(Player) }
    }

    OnJoinLobbyInteracted(Agent:agent):void={
        if (Player := Agent.TryGetPlayer[]):
            spawn { TryJoinRandomLobby(Player) }
    }

    TryCreateRandomLobby(Player:player)<suspends>:void={
        if:
            Lobby := GetHostableLobby[]
            Song := Songs[7] #! Hardcoded Temporarily
            Track := Song.Tracks[0] #! Hardcoded Temporarily
        then:
            Lobby.ConfigureAndJoin(Player, Song, Track, lobby_privacy.Public)
            GameConfig.NoteTracker.Remove(Player)
            Print("Created Random Lobby With {Song.Name} ({Track.Name})")
        else:
            Print("Failed To Create Random Lobby")
    }

    TryCreateLobby(Player:player)<suspends>:void={
        if:
            Lobby := GetHostableLobby[]
            Song := GetCurrentSongSwitchValue[Player]
            Track := GetCurrentDifficultySwitchValue[Song, Player]
        then:
            Lobby.ConfigureAndJoin(Player, Song, Track, lobby_privacy.Public)
            GameConfig.NoteTracker.Remove(Player)
            Print("Created Random Lobby With {Song.Name} ({Track.Name})")
        else:
            Print("Failed To Create Random Lobby")
    }

    TryJoinRandomLobby(Player:player)<suspends>:void={
        if (Lobby := GetJoinableLobby[]):
            Lobby.Join(Player)
            GameConfig.NoteTracker.Remove(Player)
            Print("Joined Random Lobby With {Lobby.Song.Name} ({Lobby.Track.Name})")
        else:
            Print("Failed To Join Random Lobby")
    }

    GetHostableLobby()<decides><transacts>:lobby_manager={
        AvailableLobbies := for:
            Lobby:Lobbies
            Lobby.State = lobby_state.Available
        do:
            Lobby

        AvailableLobbies[0]
    }

    GetJoinableLobby()<decides><transacts>:lobby_manager={
        AvailableLobbies := for:
            Lobby:Lobbies
            Lobby.State = lobby_state.Waiting
            Lobby.Privacy = lobby_privacy.Public
            Lobby.Players.Length < Lobby.MaxPlayerCount
        do:
            Lobby

        AvailableLobbies[0]
    }

    GetAvailableBuildZone()<decides><transacts>:build_zone={
        AvailableBuildZones:= for (BuildZone:BuildZones, not BuildZone.CurrentPlayerDataOP?) do BuildZone
        AvailableBuildZones[0]
    }

    GetCurrentSongSwitchValue(Player:player)<transacts><decides>:song={
        var SongOP:?song = false

        for:
            SongSwitch:SongSwitches
        do:
            if (SongSwitch.Switch.GetCurrentState[Player]):
                for (Song:Songs, Song.Name = SongSwitch.Name):
                    set SongOP = option{Song}
        
        return SongOP? or Songs[0]
    }

    GetCurrentDifficultySwitchValue(Song:song, Player:player)<transacts><decides>:track={
        var TrackOP:?track = false

        for:
            DifficultySwitch:DifficultySwitches
        do:
            if (DifficultySwitch.Switch.GetCurrentState[Player]):
                for (Track:Song.Tracks, Track.Name = DifficultySwitch.Name):
                    set TrackOP = option{Track}

        return TrackOP? or Song.Tracks[0]
    }