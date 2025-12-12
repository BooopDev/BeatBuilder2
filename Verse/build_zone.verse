using { /Fortnite.com/Devices }
using { /UnrealEngine.com/Temporary/SpatialMath }
using { /Verse.org/Simulation }
using { /Verse.org/Simulation/Tags }

build_zone_tag := class(tag){}

build_zone:= class<unique>(creative_device):
    @editable Detectors:[]note_detector = array{}
    @editable LeftExplosive:explosive_device = explosive_device{}
    @editable RightExplosive:explosive_device = explosive_device{}
    @editable Teleporter:teleporter_device = teleporter_device{}
    var PlayerOP:?player = false
    var InitialTransform:?transform = false
    var NoteQueue:[]tuple(note_type,lane_enum,float,creative_prop) = array{}

    var PerfectScore:int = 0
    var AmazingScore:int = 0
    var GreatScore:int = 0
    var OkayScore:int = 0
    var NearMissScore:int = 0
    var MissScore:int = 0
    var CurrentScore:int = 0
    var LongestStreak:int = 0

    UIManager:ui_manager = ui_manager{}

    BuildEvent:event(tuple(note_type,lane_enum,float)) = event(tuple(note_type,lane_enum,float)){}
    LeftHitEvent:event(note_detector) = event(note_detector){}
    RightHitEvent:event(note_detector) = event(note_detector){}
    ExitEvent:event() = event(){}

    Initialize():void={
        ResetData()
        set InitialTransform = option{GetTransform()}
        SubscribePropMovers()
    }

    Register(Player:player):void={
        ResetData()
        UIManager.Initialize(Player)
        set PlayerOP = option {Player}
    }

    Unregister():void={
        ResetData()
        set PlayerOP = false
    }

    ResetData():void={
        set CurrentScore = 0
        set LongestStreak = 0
        set PerfectScore = 0
        set AmazingScore = 0
        set GreatScore = 0
        set OkayScore = 0
        set NearMissScore = 0
        set MissScore = 0
        set NoteQueue = array{}
    }

    SubscribePropMovers():void={
        for (Detector:Detectors):
            Detector.PropMover.PropHitEvent.SubscribeEmpty(OnPropHit, Detector)
    }

    OnPropHit(Detector:note_detector):void={
        if (Detector.Lane = lane_enum.LeftLane):
            LeftHitEvent.Signal(Detector)
        else:
            RightHitEvent.Signal(Detector)
    }