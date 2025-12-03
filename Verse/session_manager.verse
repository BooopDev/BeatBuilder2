using { /Fortnite.com/Characters }
using { /Fortnite.com/Devices }
using { /Fortnite.com/UI }
using { /UnrealEngine.com/Temporary/UI }
using { /Verse.org/Colors }
using { /Verse.org/Simulation }
using { /Verse.org/Simulation/Tags }

player_data := class<unique>:
    Player:player
    Agent:agent
    FortChar:fort_character
    BuildZone:build_zone
    RemovedEvent:event() = event(){}

session_manager := class():
    var GameManagerOP: ?game_manager = false

    Initialize(GameManager : game_manager):void={
        set GameManagerOP = option{GameManager}
        SetupPlayers()
    }

    SetupPlayers():void={
        if (Playspace := GameManagerOP?.GetPlayspace()):
            Playspace.PlayerAddedEvent().Subscribe(RegisterPlayer)
            Playspace.PlayerRemovedEvent().Subscribe(RemovePlayer)

            Players := Playspace.GetPlayers()
            for (Player:Players) do RegisterPlayer(Player)
    }

    RegisterPlayer(Player:player):void={
        if:
            GameManager := GameManagerOP?
            not GameManager.PlayerList[Player]

            NewPlayerData := player_data:
                Player := Player
                Agent := Player
                BuildZone := GameManager.GetAvailableBuildZone[]
                FortChar := Player.GetFortCharacter[]

            set GameManager.PlayerList[Player] = NewPlayerData
        then:
            NewPlayerData.BuildZone.Initialize(Player)
            Print("SessionManager:\n"+ P2M(Player) + " registered")
    }

    RemovePlayer(Player:player):void={
        if:
            GameManager := GameManagerOP?
            PlayerData := GameManager.PlayerList[Player]
        then:
            var NewList:[player]player_data = map{}
            for (Key -> Value : GameManager.PlayerList, Key <> Player):
                set NewList = ConcatenateMaps(NewList, map{Key => Value})
            set GameManager.PlayerList = NewList
            PlayerData.RemovedEvent.Signal()
            PlayerData.BuildZone.ExitEvent.Signal()
            Print("SessionManager:\n"+ P2M(Player) + " removed")
    }