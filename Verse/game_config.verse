using { /Fortnite.com/Devices }
using { /Verse.org/Simulation }

game_config<public>:= struct<concrete><public>:
    @editable WallPropAsset<public>:creative_prop_asset = DefaultCreativePropAsset
    @editable FloorPropAsset<public>:creative_prop_asset = DefaultCreativePropAsset
    @editable RampPropAsset<public>:creative_prop_asset = DefaultCreativePropAsset
    @editable RoofPropAsset<public>:creative_prop_asset = DefaultCreativePropAsset
    @editable TimingWindows<public>:[]note_window = array{}
    @editable InputOffset<public>:float = 0.05
    @editable NoteSpawnTileOffset<public>:int = 10
    @editable DestructionDelay<public>:float = 0.05
    @editable HubTeleporter<public>:teleporter_device = teleporter_device{}
    @editable ScoreHUDDevice<public>: hud_message_device = hud_message_device{}
    @editable ComboHUDDevice<public>: hud_message_device = hud_message_device{}
    @editable BaseNoteScore<public>:int = 100
    @editable MissHUDDevice<public>:hud_message_device = hud_message_device{}
    @editable GoldGranter<public>:item_granter_device = item_granter_device{}
    @editable NoteTracker<public>:tracker_device = tracker_device{}