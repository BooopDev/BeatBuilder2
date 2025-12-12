using { /Fortnite.com/Devices }
using { /Verse.org/Simulation }

lane_enum<public> := enum:
    LeftLane,
    RightLane

note_type<public> := enum:
    WallNote,
    FloorNote,
    RampNote,
    RoofNote

(Lane:lane_enum).ToString()<transacts>:string={
    case(Lane):
        lane_enum.LeftLane => "Left"
        lane_enum.RightLane => "Right"
}

(Note:note_type).ToString()<transacts>:string={
    case(Note):
        note_type.WallNote => "Wall Note"
        note_type.FloorNote => "Floor Note"
        note_type.RampNote => "Ramp Note"
        note_type.RoofNote => "Roof Note"
}

note_detector<public> := class<concrete>:
    @editable Lane<public>: lane_enum = lane_enum.LeftLane
    @editable Note<public>: note_type = note_type.WallNote
    @editable PropMover<public>: prop_mover_device = prop_mover_device{}

note_window<public>:= class<unique><concrete>:
    @editable Name<public>:string = ""
    @editable PreDelay<public>:float = 0.0
    @editable PostDelay<public>:float = 0.0
    @editable ScoreMultiplier<public>:float = 1.0
    @editable HUDDevice<public>:hud_message_device = hud_message_device{}
    @editable Accuracy<public>:float = 1.0