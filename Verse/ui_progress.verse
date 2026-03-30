using { /Fortnite.com/Devices }
using { /Fortnite.com/UI }
using { /Verse.org/Simulation }
using { /UnrealEngine.com/Temporary/Diagnostics }
using { /UnrealEngine.com/Temporary/UI }
using { /UnrealEngine.com/Temporary/SpatialMath }
using { Assets.UI }
using { UI.Devices.HUDController.Widgets }
ui_progress := class(ui_base):
    
    var ProgressWidget:UW_HCD07 = UW_HCD07{}

    Initialize<override>():void={
        (super:)Initialize()
        Print("Initializing Progress UI")
        UpdateProgress(0, 0.0)
    }

    CreateCanvas<override>():canvas={
        canvas:
            Slots := array:
                canvas_slot:
                    Widget := ProgressWidget
                    Anchors := anchors{}.FullScreen()

    }

    UpdateProgress(Streak:int, Progress:float):void={
        set ProgressWidget.Streak = Streak
        set ProgressWidget.PlayerProgress = Progress
        set ProgressWidget.PartyProgress = Progress
    }