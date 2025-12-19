using { /Fortnite.com/Devices }
using { /Fortnite.com/Devices/CreativeAnimation }
using { /UnrealEngine.com/Temporary/SpatialMath }
using { /Verse.org/Simulation }
using { /Verse.org/Concurrency }

beat_spawner:= class:
    BuildZone:build_zone
    Config:game_config
    Track:track
    TimeHandler:time_handler
    SongCompleteEvent:event()
    NotedMissedEvent:event() = event(){}
    var SpawnedProps:[]creative_prop = array{}

    Start()<suspends>:void={
        DecodedNotes:= DecodeNotes(Track.Notes)

        race:
            ArraySync(DecodedNotes, SpawnNote)
            SongCompleteEvent.Await()
    }

    Cleanup():void={
        for (Prop:SpawnedProps, Prop.IsValid[]) do Prop.Dispose()
    }

    Reset():void={
        Cleanup()
        set SpawnedProps = array{}
    }

    SpawnNote(Structure:note_type, Side:lane_enum, NoteTime:float)<suspends>:void={
        MoveStartTime := NoteTime - Track.NoteMoveTime
        ChartNow := TimeHandler.GetChartTime()
        WaitTime := MoveStartTime - ChartNow

        if (WaitTime > 0.0) then Sleep(WaitTime)

        NoteProp := SpawnNoteProp(Structure, Side)

        set BuildZone.NoteQueue += array{(Structure, Side, NoteTime, NoteProp)}
            
        # Print(
        #     "SpawnNote: Struct={Structure.ToString()}, Side={Side.ToString()}, " +
        #     "NoteTime={NoteTime}, MoveStartTime={MoveStartTime}, " +
        #     "ChartNow={TimeHandler.GetChartTime()}"
        # )

        NoteProp.Move(NoteTime)
    }

    SpawnNoteProp(Structure:note_type, Side:lane_enum):creative_prop={
        var Transform:transform = BuildZone.GetTransform()
        var RightVector:vector3 = Transform.Rotation.GetLocalForward() * 256.0
        ForwardVector:= Transform.Rotation.GetLocalRight() * (512.0 * -Config.NoteSpawnTileOffset)

        if (Side = lane_enum.LeftLane) then set RightVector = -RightVector
        set Transform.Translation = Transform.Translation + (RightVector + ForwardVector)
        
        PropAsset:= case(Structure):
            note_type.RoofNote => Config.RoofPropAsset
            note_type.WallNote => Config.WallPropAsset
            note_type.FloorNote => Config.FloorPropAsset
            note_type.RampNote => Config.RampPropAsset

        SpawnResult:= SpawnProp(PropAsset, Transform)
        if (Prop:= SpawnResult(0)?):
            set SpawnedProps += array{Prop}
            return Prop

        Print("Failed to spawn note")
        return creative_prop{}
    }

    (Prop:creative_prop).Move(Time:float)<suspends>:void={
        if (AnimController:= Prop.GetAnimationController[]):
            KeyFrames:= array:
                keyframe_delta:
                    DeltaLocation:= Prop.GetTransform().Rotation.GetLocalRight() * (512.0 * Config.NoteSpawnTileOffset)
                    DeltaRotation:= rotation{}
                    Time:= Track.NoteMoveTime
                    Interpolation:= InterpolationTypes.Linear
                keyframe_delta: # Additional movement to get the note past the player
                    DeltaLocation:= Prop.GetTransform().Rotation.GetLocalRight() * 256.0
                    DeltaRotation:= rotation{}
                    DeltaScale:= vector3{}
                    Time:= Track.NoteMoveTime / (Config.NoteSpawnTileOffset * 1.0) 
                    Interpolation:= InterpolationTypes.Linear

            AnimController.SetAnimation(KeyFrames, ?Mode:= animation_mode.OneShot)
            AnimController.Play()
            AnimController.MovementCompleteEvent.Await()
            if (Prop.IsValid[]):
                Prop.Dispose()
                NotedMissedEvent.Signal()
    }

    DecodeNotes(Notes:[]tuple(int, float)):[]tuple(note_type,lane_enum,float)={
        for:
            Note:Notes
            Structure:= case (Floor(Note(0)/2)):
                0 => note_type.RoofNote
                1 => note_type.WallNote
                2 => note_type.FloorNote
                3 => note_type.RampNote
            Side:= case (Mod[Note(0),2]):
                0 => lane_enum.LeftLane
                1 => lane_enum.RightLane
            Time:= Note(1) * 0.001
        do:
            (Structure, Side, Time)
    }