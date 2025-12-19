using { /Fortnite.com/Characters }
using { /Fortnite.com/Devices }
using { /UnrealEngine.com/Temporary/SpatialMath }
using { /Verse.org/Simulation }
using { /Verse.org/Simulation/Tags }

lobby_manager := class(creative_device):
    @editable HoldingZone:barrier_device = barrier_device{}
    @editable ReadyUpCounter:player_counter_device = player_counter_device{}
    @editable ReadyUpText:creative_prop = creative_prop{}
    @editable ReadyUpTimer:timer_device = timer_device{}
    @editable ReadyUpSwitch:switch_device = switch_device{}
    @editable ExitButton:button_device = button_device{}
    @editable SpawnPoints:[]mutator_zone_device = array{}
    
    var GameManagerOP:?game_manager = false
    var Host:?player = false
    var Players:[]player = array{}
    var State:lobby_state = lobby_state.Available
    var Privacy:lobby_privacy = lobby_privacy.Private
    var AllocatedBuildZones:[]build_zone = array{}

    var Song:song = song{}
    var Track:track = track{}
    var MaxPlayerCount:int = 4

    var TimerActive:logic = false
    var ReadyUpTimerStart:vector3 = vector3{}
    var ReadyUpTimerEnd:vector3 = vector3{}

    OnBegin<override>()<suspends>:void={
        set ReadyUpTimerStart = ReadyUpTimer.Translation()
        set ReadyUpTimerEnd = ReadyUpTimer.Translation() - vector3{Y:=10.0}

        ReadyUpSwitch.StateChangesEvent.Subscribe(OnReadyStatusChanged)
        ExitButton.InteractedWithEvent.Subscribe(Leave)
        ReadyUpTimer.SuccessEvent.Subscribe(OnTimerSucceeds)

        ResetDevices()
    }

    Initialize(GameManager:game_manager):void={
        set GameManagerOP = option {GameManager}
    }

    ConfigureAndJoin(NewHost:player, NewSong:song, NewTrack:track, NewPrivacy:lobby_privacy):void={
        if (State <> lobby_state.Available):
            return Print("Lobby (" + P2M(NewHost) + ", {NewSong.Name}, {NewTrack.Name}) not available to configure")
            
        set Host = option{NewHost}
        set Song = NewSong
        set Track = NewTrack
        set Privacy = NewPrivacy
        set State = lobby_state.Waiting
        set Players = array{}
        
        ResetDevices()
        Join(NewHost)
    }

    Join(Player:player):void={
        if (State <> lobby_state.Waiting):
            return Print("Join rejected: lobby not waiting")
        if (Players.Length >= MaxPlayerCount):
            return Print("Join rejected: lobby full")
        if (Players.Find[Player]):
            return Print("Join ignored: player already in lobby")
            
        if:
            FortChar := Player.GetFortCharacter[]
            FortChar.TeleportTo[HoldingZone.Translation() + vector3{Z:=100.0}, HoldingZone.Rotation().ApplyYaw(DegreesToRadians(-90.0))]
        then:
            set Players = Players + array{Player}
            ReadyUpSwitch.SetState(Player, false)
            OnReadyStatusChanged()

            Print("Player Joined Lobby: " + P2M(Player))
        else:
            Print("Failed to teleport player into lobby")
    }

    Leave(Agent:agent):void={
        if:
            Player := player[Agent]
            Players.Find[Player]
            GameManager := GameManagerOP?
        then:
            if (Player = Host?):
                Print("Host Left Lobby, Cleaning Up Lobby")
                for (P:Players) do GameManager.GameConfig.HubTeleporter.Teleport(P)
                Cleanup()
            else:
                Print("Player Left Lobby: " + P2M(Player))
                set Players = Players.RemoveAllElements(Player)
                GameManager.GameConfig.HubTeleporter.Teleport(Player)
                OnReadyStatusChanged()
    }

    OnReadyStatusChanged():void={
        if (State <> lobby_state.Waiting) then return

        ActivePlayers := for (Player:Players, Player.IsActive[]) do Player
        set Players = ActivePlayers

        ReadyUpCounter.UnregisterAll()
        ReadyUpCounter.SetTargetCount(Players.Length)

        for (Player:Players, ReadyUpSwitch.GetCurrentState[Player]):
            ReadyUpCounter.Register(Player)
            
        if (ReadyUpCounter.IsPassingTest[]):
            AllPlayersReady()
        else:
            WaitingForPlayers()
    }

    AllPlayersReady():void={
        if (State <> lobby_state.Waiting or TimerActive?) then return
        set TimerActive = true

        Print("All Players Ready in Lobby")
        ReadyUpText.Hide()
        if (ReadyUpTimer.TeleportTo[ReadyUpTimerStart, ReadyUpTimer.Rotation()]){}
        ReadyUpTimer.Start()
    }

    WaitingForPlayers():void={
        if (State <> lobby_state.Waiting or not TimerActive?) then return
        set TimerActive = false

        Print("Not All Players Ready in Lobby")
        ReadyUpText.Show()
        if (ReadyUpTimer.TeleportTo[ReadyUpTimerEnd, ReadyUpTimer.Rotation()]){}
        ReadyUpTimer.Reset()
    }

    OnTimerSucceeds(Agent:?agent):void={
        if (State = lobby_state.Waiting and Host? and Players.Length > 0):
            set TimerActive = false
            set State = lobby_state.Active 
            spawn {StartSong()}
    }

    StartSong()<suspends>:void={
        if (GameManager := GameManagerOP?):
            BuildZones := InitializeBuildZones()

            SongManager := song_manager{}
            SongManager.StartSong(Song, Track, BuildZones, GameManager)
            Cleanup()
    }

    InitializeBuildZones():[]build_zone={
        set AllocatedBuildZones = array{}
        if (GameManager := GameManagerOP?):
            for:
                Index -> Player:Players
                PlayerData := GameManager.PlayerList[Player]
            do:
                if:
                    BuildZone := GameManager.GetAvailableBuildZone[]
                    SpawnPoint:= SpawnPoints[Index].GetTransform()
                    BuildZone.TeleportTo[SpawnPoint.Translation, SpawnPoint.Rotation]
                then:
                    set PlayerData.CurrentBuildZoneOP = option{BuildZone}
                    BuildZone.Register(PlayerData)
                    BuildZone.Teleporter.Teleport(Player)
                    set AllocatedBuildZones += array{BuildZone}
                else:
                    Debug.LogError("Not enough available build zones for all players!")
                    Err()

        return AllocatedBuildZones
    }

    ResetDevices():void={
        set TimerActive = false
        ReadyUpText.Show()
        ReadyUpTimer.Reset()
        ReadyUpCounter.SetTargetCount(MaxPlayerCount)
        ReadyUpCounter.UnregisterAll()
        if (ReadyUpTimer.TeleportTo[ReadyUpTimerEnd, ReadyUpTimer.Rotation()]){}
    }

    Cleanup():void={
        ResetDevices()

        for (BuildZone:AllocatedBuildZones) do BuildZone.Unregister()
        set AllocatedBuildZones = array{}
        set Host = false
        set Song = song{}
        set Track = track{}
        set Privacy = lobby_privacy.Private
        set State = lobby_state.Available
        set Players = array{}
    }