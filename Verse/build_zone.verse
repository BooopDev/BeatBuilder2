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
    @editable ExitButton:button_device = button_device{}

    var CurrentPlayerDataOP:?player_data = false
    var InitialTransform:transform = transform{}
    var NoteQueue:[]tuple(note_type,lane_enum,float,creative_prop) = array{}

    BuildEvent:event(tuple(note_type,lane_enum,float)) = event(tuple(note_type,lane_enum,float)){}
    LeftHitEvent:event(note_detector) = event(note_detector){}
    RightHitEvent:event(note_detector) = event(note_detector){}
    PlayerExitEvent:event() = event(){}

    Initialize():void={
        ResetData()
        set InitialTransform = GetTransform()
        SubscribePropMovers()
        ExitButton.InteractedWithEvent.Subscribe(OnExitButtonInteracted)
    }

    OnExitButtonInteracted(Agent:agent):void={
        PlayerExitEvent.Signal()
    }

    Register(PlayerData:player_data):void={
        ResetData()
        set CurrentPlayerDataOP = option {PlayerData}
    }

    Unregister():void={
        ResetData()
        set CurrentPlayerDataOP = false
        TeleportTo[InitialTransform] or void
    }

    ResetData():void={
        for (Detector:Detectors, PropMover := Detector.PropMover, PropNote := Detector.NoteProp):
            PropMover.Reset()
            PropMover.Disable()
            PropMover.Reset()
            FixedTransform := transform:
                    Translation := PropMover.GetTransform().Translation
                    Scale := vector3{X:=0.33, Y:=0.33, Z:=0.33}

            PropNote.TeleportTo[FixedTransform] or void
                
        LeftExplosive.Reset()
        RightExplosive.Reset()
        set NoteQueue = array{}
    }

    SubscribePropMovers():void={
        for (Detector:Detectors, PropMover := Detector.PropMover):
            PropMover.PropHitEvent.SubscribeEmpty(OnPropHit, Detector)
    }

    OnPropHit(Detector:note_detector):void={
        if (Detector.Lane = lane_enum.LeftLane):
            LeftHitEvent.Signal(Detector)
        else:
            RightHitEvent.Signal(Detector)
    }