using { /Fortnite.com/Devices }
using { /Fortnite.com/UI }
using { /Verse.org/Simulation }
using { /UnrealEngine.com/Temporary/Diagnostics }
using { /UnrealEngine.com/Temporary/UI }
using { /UnrealEngine.com/Temporary/SpatialMath }
using { Assets.UI }

ui_score_screen := class(ui_base):
    
    var ScoreScreenWidget:ScoreScreen = ScoreScreen{}
    ContinueButton:button_loud = button_loud{}

    Initialize<override>():void={
        (super:)Initialize()
        ContinueButton.OnClick().Subscribe(OnContinue)
        ContinueButton.SetText(S2M("Continue"))
    }
    CreateCanvas<override>():canvas={
        canvas:
            Slots := array:
                canvas_slot:
                    Widget := ScoreScreenWidget
                    Anchors := anchors{}.FullScreen()
                canvas_slot:
                    Widget := ContinueButton
                    Anchors := anchors{}.Bottom()
                    Offsets := CreateMargin(0,-120,500,80)
                    Alignment := vector2{X:=0.5,Y:=1.0}

    }

    UpdateData(BuildZone:build_zone):void={
        set ScoreScreenWidget.PerfectScore = BuildZone.PerfectScore
        set ScoreScreenWidget.AmazingScore = BuildZone.AmazingScore
        set ScoreScreenWidget.GreatScore = BuildZone.GreatScore
        set ScoreScreenWidget.OkayScore = BuildZone.OkayScore
        set ScoreScreenWidget.NearMissScore = BuildZone.NearMissScore
        set ScoreScreenWidget.MissScore = BuildZone.MissScore
        set ScoreScreenWidget.TotalScore = BuildZone.CurrentScore
        set ScoreScreenWidget.TotalStreak = BuildZone.LongestStreak
    }

    OnContinue(Message:widget_message):void={
        Print("Continue Button Pressed")
        Hide()
    }