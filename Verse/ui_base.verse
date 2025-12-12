using { /Fortnite.com/Devices }
using { /Verse.org/Simulation }
using { /UnrealEngine.com/Temporary/Diagnostics }
using { /UnrealEngine.com/Temporary/UI }

ui_base := class<abstract>:
    Player:player
    var Canvas:canvas = canvas{}
    var IsOpen:logic = false

    Initialize():void={
        set Canvas = CreateCanvas()
    }

    CreateCanvas():canvas

    Show():void=
        if(Player.IsActive[], PlayerUI := GetPlayerUI[Player], not IsOpen?):
            PlayerUI.AddWidget(Canvas, player_ui_slot{InputMode := ui_input_mode.None})
            set IsOpen = true

    ShowInteractive():void=
        if(Player.IsActive[], PlayerUI := GetPlayerUI[Player], not IsOpen?):
            PlayerUI.AddWidget(Canvas, player_ui_slot{InputMode := ui_input_mode.All})
            set IsOpen = true

    Hide():void=
        if(Player.IsActive[], PlayerUI := GetPlayerUI[Player]):
            PlayerUI.RemoveWidget(Canvas)
            set IsOpen = false 