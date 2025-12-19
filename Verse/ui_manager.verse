using { /Fortnite.com/Devices }
using { /Verse.org/Simulation }
using { /UnrealEngine.com/Temporary/Diagnostics }

ui_manager := class:

    var ScoreScreenOP:?ui_score_screen = false
    var ProgressOP:?ui_progress = false
    
    Initialize(Player:player):void={
        ScoreScreen := ui_score_screen{Player := Player}
        set ScoreScreenOP = option{ScoreScreen}
        ScoreScreen.Initialize()

        ProgressUI := ui_progress{Player := Player}
        set ProgressOP = option{ProgressUI}
        ProgressUI.Initialize()
    }