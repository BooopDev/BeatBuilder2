using { /Fortnite.com/Characters }
using { /Fortnite.com/Devices }
using { /UnrealEngine.com/Temporary/SpatialMath }
using { /Verse.org/Simulation }
using { /Verse.org/Simulation/Tags }

lobby_tag := class(tag){}
lobby_manager := class(creative_device):
    @editable HoldingZone:barrier_device = barrier_device{}
    @editable ReadyUpCounter:player_counter_device = player_counter_device{}
    @editable ReadyUpZone:mutator_zone_device = mutator_zone_device{}
    @editable ReadyUpText:creative_prop = creative_prop{}
    @editable ReadyUpTimer:timer_device = timer_device{}
    @editable SpawnPoints:[]mutator_zone_device = array{}
    var GameManagerOP:?game_manager = false
    var ReadyUpTimerStart:vector3 = vector3{}
    var ReadyUpTimerEnd:vector3 = vector3{}
    var Host:?player = false
    var Players:[]player = array{}
    var IsAvailable:logic = true
    var IsPublic:logic = false
    var Song:song = song{}
    var Track:track = track:
        Name:= ""
        Notes:= array{}
        StarThresholds:= array{}
        NoteMoveTime:= 0.0
        StartDelay:= 1.0

    OnBegin<override>()<suspends>:void=
        set ReadyUpTimerStart = ReadyUpTimer.Translation()
        set ReadyUpTimerEnd = ReadyUpTimer.Translation() - vector3{Y:=10.0}
        ReadyUpZone.AgentEntersEvent.SubscribeAgent(OnCheckCounter, true)
        ReadyUpZone.AgentExitsEvent.SubscribeAgent(OnCheckCounter, false)
        ReadyUpCounter.CountSucceedsEvent.Subscribe(AllPlayersReady)
        ReadyUpCounter.CountFailsEvent.Subscribe(WaitingForPlayers)
        ReadyUpTimer.SuccessEvent.Subscribe(OnTimerSucceeds)
        ReadyUpTimer.Reset()
        WaitingForPlayers()

    TeleportPlayer(Player:player):void=
        if:
            FortChar:= Player.GetFortCharacter[]
            FortChar.TeleportTo[HoldingZone.Translation() + vector3{Z:=100.0}, HoldingZone.Rotation().ApplyYaw(DegreesToRadians(-90.0))]
        then:
            set Players += array{Player}
            if (Players.Length >= 4) then set IsAvailable = false
            ReadyUpCounter.SetTargetCount(Players.Length)
            ReadyUpCounter.CompareToTarget()

    OnCheckCounter(Agent:agent, Enter:logic):void=
        if (Enter?) then ReadyUpCounter.Register(Agent)
        else ReadyUpCounter.Unregister(Agent)
        ReadyUpCounter.CompareToTarget()

    AllPlayersReady():void=
        ReadyUpText.Hide()
        if (ReadyUpTimer.TeleportTo[ReadyUpTimerStart, ReadyUpTimer.Rotation()]){}
        ReadyUpTimer.Start()

    WaitingForPlayers():void=
        ReadyUpText.Show()
        if (ReadyUpTimer.TeleportTo[ReadyUpTimerEnd, ReadyUpTimer.Rotation()]){}
        ReadyUpTimer.Reset()

    OnTimerSucceeds(Agent:?agent):void=
        WaitingForPlayers()
        ReadyUpCounter.Reset()
        
        set IsAvailable = false

        spawn {StartSong()}

    StartSong()<suspends>:void={
        if (GameManager := GameManagerOP?):
            BuildZones := InitializeBuildZones()

            SongManager:= song_manager{}
            SongManager.StartSong(Song, Track, BuildZones, GameManager.GameConfig)
            
            for (Player:Players):
                GameManager.GameConfig.HubTeleporter.Teleport(Player)
                GameManager.GoldGranter.GrantItem(Player)
                
            Cleanup()
    }

    InitializeBuildZones():[]build_zone={
        Print("Players Initialized: {Players.Length}")
        for:
            Index -> Player:Players
            BuildZone:= GameManagerOP?.PlayerList[Player].BuildZone
            SpawnPoint:= SpawnPoints[Index].GetTransform()
            BuildZone.TeleportTo[SpawnPoint.Translation, SpawnPoint.Rotation]
        do:
            Print("Buildzone tp")
            BuildZone.Teleporter.Teleport(Player)
            BuildZone
    }

    Cleanup():void={
        set IsAvailable = true
        set Host = false
        set Players = array{}
        set Song = song{}
        set Track = track:
            Name:= ""
            Notes:= array{}
            StarThresholds:= array{}
            NoteMoveTime:= 0.0
            StartDelay:= 1.0
    }