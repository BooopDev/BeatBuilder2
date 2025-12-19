using { /Fortnite.com/Characters }
using { /Verse.org/Simulation }

player_data := class<unique>:
    Player:player
    Agent:agent
    FortChar:fort_character
    UIManager:ui_manager

    var CurrentBuildZoneOP:?build_zone = false
    var ScoreData:[note_window]int = map{}
    var MissedNotes:int = 0
    var CurrentScore:int = 0
    var LongestStreak:int = 0
    var CurrentStreak:int = 0

    RemovedEvent:event() = event(){}

    ResetData():void={
        set ScoreData = map{}
        set CurrentScore = 0
        set MissedNotes = 0
        set LongestStreak = 0
        set CurrentStreak = 0
    }
