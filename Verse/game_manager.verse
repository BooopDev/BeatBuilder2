using { /Fortnite.com/Devices }
using { /Verse.org/Simulation }
using { /UnrealEngine.com/Temporary/Diagnostics }

game_manager := class(creative_device):
    var Songs:[]song = array:
        songs.bbl_drizzy{}
        songs.bussin{}
        songs.invincible{}
        songs.uwu_burst{}
        songs.the_raven{}
        songs.dead_of_night{}
        songs.fearless{}
        songs.royalty{}
        songs.bussin_snapped{}

    @editable CreateLobbyButton:button_device = button_device{}
    @editable JoinLobbyButton:button_device = button_device{}
    @editable AudioPlayers:[]audio_player_device = array{}
    @editable NoteTracker:tracker_device = tracker_device{}
    @editable GameConfig:game_config = game_config{}
    @editable BuildZones:[]build_zone = array{}
    var Lobbies:[]lobby_manager = array{}
    var PlayerList:[player]player_data = map{}

    SessionManager:session_manager = session_manager{}

    OnBegin<override>()<suspends>:void=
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
        
        CreateLobbyButton.InteractedWithEvent.Subscribe(OnCreateLobbyInteracted)
        JoinLobbyButton.InteractedWithEvent.Subscribe(OnJoinLobbyInteracted)
        set Lobbies = GetLobbies()
        for(Index->Song:Songs, AudioPlayer := AudioPlayers[Index]) do set Song.AudioPlayer = AudioPlayer

        SessionManager.Initialize(Self)
        Print("{Lobbies.Length} Lobbies Found")
        Print ("{Songs.Length} Songs Found")
        Print("{BuildZones.Length} Buildzones Found")

    OnCreateLobbyInteracted(Agent:agent):void = spawn{OpenCreateLobbyUI(Agent)}
    OnJoinLobbyInteracted(Agent:agent):void = spawn{OpenJoinLobbyUI(Agent)}

    OpenCreateLobbyUI(Agent:agent)<suspends>:void=
        if (Player:= player[Agent]):
            Result:= ui_song_selection{Player:= Player, Songs:= Songs}.ShowUI()
            if (Result(2) = "Cancel") then return
            
            Print("SongIndex: {Result(0)}, Difficulty: {Result(1)}, Mode: {Result(2)}")
            CreateNewLobby(Player, Result(0), Result(1), Result(2))
            NoteTracker.Remove(Agent)

    OpenJoinLobbyUI(Agent:agent)<suspends>:void=
        if (Player:= player[Agent]):
            AvailableLobbies := for(Lobby:Lobbies, Lobby.IsAvailable?, Lobby.Host?, Lobby.Players.Length > 0) do Lobby
            Result:= ui_join_lobby{Player:= Player, Lobbies:= AvailableLobbies}.ShowUI()
            if (Result(1) = "Cancel") then return
            
            Print("LobbyIndex: {Result(0)}")
            JoinLobby(Player, Result(0))
            NoteTracker.Remove(Agent)

    CreateNewLobby(Host:player, SongIndex:int, Difficulty:int, Mode:string):void=
        if (Lobby:= GetAvailableLobby[], Song := Songs[SongIndex], Track := Song.Tracks[Difficulty]):
            set Lobby.Host = option {Host}
            set Lobby.IsAvailable = if (Mode = "Public") then true else false
            set Lobby.IsPublic = if (Mode = "Public") then true else false
            set Lobby.Song = Song
            set Lobby.Track = Track
            Lobby.TeleportPlayer(Host)

    JoinLobby(Player:player, LobbyIndex:int):void={
        if (Lobby := Lobbies[LobbyIndex], Lobby.IsAvailable?, Lobby.Host?, Lobby.Players.Length > 0):
            Lobby.TeleportPlayer(Player)
    }

    GetLobbies():[]lobby_manager=
        Objects:= FindCreativeObjectsWithTag(lobby_tag{})
        for (Object:Objects, Lobby:= lobby_manager[Object]):
            set Lobby.GameManagerOP = option{Self}
            Lobby
    
    GetAvailableLobby()<decides><transacts>:lobby_manager=
        AvailableLobbies:= for (Lobby: Lobbies, Lobby.IsAvailable?) do Lobby
        AvailableLobbies[0]

    GetAvailableBuildZone()<decides><transacts>:build_zone={
        AvailableBuildZones:= for (BuildZone:BuildZones, not BuildZone.PlayerOP?) do BuildZone
        AvailableBuildZones[0]
    }