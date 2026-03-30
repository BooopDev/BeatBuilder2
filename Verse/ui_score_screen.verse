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
        Print("Initializing Score Screen UI")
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

    UpdateData(PlayerData:player_data):void={
        for (Window -> Count : PlayerData.ScoreData):
            case(Window.Name):
                "Perfect" => set ScoreScreenWidget.PerfectScore = Count
                "Amazing" => set ScoreScreenWidget.AmazingScore = Count
                "Great"   => set ScoreScreenWidget.GreatScore = Count
                "Okay"    => set ScoreScreenWidget.OkayScore = Count
                "NearMiss"=> set ScoreScreenWidget.NearMissScore = Count
                _ => # 

        set ScoreScreenWidget.MissScore = PlayerData.MissedNotes
        set ScoreScreenWidget.TotalScore = PlayerData.CurrentScore
        set ScoreScreenWidget.TotalStreak = PlayerData.LongestStreak
    }

    OnContinue(Message:widget_message):void={
        Print("Continue Button Pressed")
        Hide()
    }