using { /Fortnite.com/Devices }
using { /UnrealEngine.com/Temporary/SpatialMath }
using { /Verse.org/Simulation }
using { /Verse.org/Simulation/Tags }

build_zone_tag := class(tag){}

build_zone:= class<unique>(creative_device):
    @editable Lanes:[]lane = array{}
    @editable Detectors:[]note_detector = array{}
    @editable LeftExplosive:explosive_device = explosive_device{}
    @editable RightExplosive:explosive_device = explosive_device{}
    @editable Teleporter:teleporter_device = teleporter_device{}
    var PlayerOP:?player = false
    var InitialTransform:?transform = false
    var NoteQueue:[]tuple(note_type,lane_enum,float,creative_prop) = array{}
    var CurrentScore:int = 0
    var LongestStreak:int = 0
    var HasInitialized:logic = false
    BuildEvent:event(tuple(note_type,lane_enum,float)) = event(tuple(note_type,lane_enum,float)){}
    
    LeftHitEvent:event(note_detector) = event(note_detector){}
    RightHitEvent:event(note_detector) = event(note_detector){}
    ExitEvent:event() = event(){}

    Initialize(Player:player):build_zone=
        ResetData()
        set PlayerOP = option {Player}
        set InitialTransform = option{GetTransform()}
        if (not HasInitialized?):
            SubscribePropMovers(Player)
            set HasInitialized = true
        return Self

    Unregister():void={
        set PlayerOP = false
        set CurrentScore = 0
        set LongestStreak = 0
        set NoteQueue = array{}
    }

    ResetData():void={
        set CurrentScore = 0
        set LongestStreak = 0
        set NoteQueue = array{}
    }

    SubscribePropMovers(Player:player):void={
        for (Detector:Detectors):
            Detector.PropMover.PropHitEvent.SubscribeEmpty(OnPropHit, Detector)
    }

    OnPropHit(Detector:note_detector):void={
        if (Detector.Lane = lane_enum.LeftLane):
            LeftHitEvent.Signal(Detector)
        else:
            RightHitEvent.Signal(Detector)
    }