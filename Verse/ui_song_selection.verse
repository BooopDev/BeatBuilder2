using { /Fortnite.com/UI }
using { /UnrealEngine.com/Temporary/SpatialMath }
using { /UnrealEngine.com/Temporary/UI }
using { /Verse.org/Assets }
using { /Verse.org/Colors }
using { /Verse.org/Simulation }

ui_song_selection:= class:
    Player:player
    Songs:[]song
    ItemsPerPage:int = 4
    var Canvas:canvas = canvas{}
    var PageNumber:int = 0
    var SongList:stack_box = stack_box{Orientation:= orientation.Vertical}
    var SongIndex:int = -1
    var Difficulty:int = -1
    var Mode:string = "Public"
    var AcceptsInput:logic = false
    CloseUIEvent:event() = event(){}

    ShowUI()<suspends>:tuple(int, int, string)=
        if (PlayerUI:= GetPlayerUI[Player]):
            set Canvas = CreateCanvas()
            PlayerUI.AddWidget(Canvas, player_ui_slot{InputMode:= ui_input_mode.All})
            set AcceptsInput = true

        race: # Wait for player input or timeout
            CloseUIEvent.Await()
            block:
                Sleep(240.0)
                set Mode = "Cancel"
                CloseUI()
        return (SongIndex, Difficulty, Mode)
    
    CloseUI():void=
        if (PlayerUI:= GetPlayerUI[Player]):
            PlayerUI.RemoveWidget(Canvas)
        CloseUIEvent.Signal()
        
    CreateCanvas():canvas=
        canvas:
            Slots:= array:
                canvas_slot: #* Background Fade
                    Anchors:= anchors{}.FullScreen()
                    Widget:= color_block{DefaultColor:= NamedColors.Black, DefaultOpacity:= 0.95}
                canvas_slot: #* Background Fade2
                    Anchors:= anchors{}.FullScreen()
                    Offsets:= margin{}.All(30.0)
                    Widget:= color_block{DefaultColor:= NamedColors.Gray, DefaultOpacity:= 0.6}
                canvas_slot: #* Main Stack Box
                    Anchors:= anchors{}.FullScreen()
                    Offsets:= margin{}.All(30.0)
                    Widget:= stack_box:
                        Orientation:= orientation.Horizontal
                        Slots:= array:
                            stack_box_slot: #* Left Overlay
                                HorizontalAlignment:= horizontal_alignment.Fill
                                VerticalAlignment:= vertical_alignment.Fill
                                Distribution:= option{0.75}
                                Padding:= margin{Left:= 30.0,Right:= 15.0, Top:= 30.0, Bottom:= 30.0}
                                Widget:= CreateLeftOverlay()
                            stack_box_slot: #* Right Overlay
                                HorizontalAlignment:= horizontal_alignment.Fill
                                VerticalAlignment:= vertical_alignment.Fill
                                Distribution:= option{0.25}
                                Padding:= margin{Left:= 15.0, Right:= 30.0, Top:= 30.0, Bottom:= 30.0}
                                Widget:= CreateRightOverlay()
                canvas_slot: #* Cancel Button
                    Offsets:= margin{Left:= 100.0, Top:= 80.0}
                    Widget:= overlay:

                            
    CreateLeftOverlay():overlay=
        overlay:
            Slots:= array:
                overlay_slot: #* Left Stack Box
                    HorizontalAlignment:= horizontal_alignment.Fill
                    VerticalAlignment:= vertical_alignment.Fill
                    Widget:= stack_box:
                        Orientation:= orientation.Vertical
                        Slots:= array:
                            stack_box_slot: #* Header
                                HorizontalAlignment:= horizontal_alignment.Fill
                                VerticalAlignment:= vertical_alignment.Fill
                                Distribution:= option{0.15}
                                Padding:= margin{Bottom:= 15.0}
                                Widget:= CreateHeader()
                            stack_box_slot: #* Song List View
                                HorizontalAlignment:= horizontal_alignment.Fill
                                VerticalAlignment:= vertical_alignment.Fill
                                Distribution:= option{0.85}
                                Padding:= margin{Top:= 15.0}
                                Widget:= CreateSongListView()

    CreateHeader():overlay=
        CloseButton:= button_quiet{DefaultText:= S2M("X")}
        CloseButton.OnClick().Subscribe(OnCancel)
        overlay:
            Slots:= array:
                overlay_slot: #* Header Text
                    HorizontalAlignment:= horizontal_alignment.Left
                    VerticalAlignment:= vertical_alignment.Center
                    Padding:= margin{Left:= 190.0}
                    Widget:= text_block:
                        DefaultText:= S2M("Song Selection")
                        DefaultTextColor:= NamedColors.White
                overlay_slot: #* Close Button Overlay
                    HorizontalAlignment:= horizontal_alignment.Left
                    VerticalAlignment:= vertical_alignment.Center
                    Padding:= margin{Left:= 40.0}
                    Widget:= overlay:
                        Slots:= array:
                            overlay_slot: #* Red BG
                                HorizontalAlignment:= horizontal_alignment.Center
                                VerticalAlignment:= vertical_alignment.Center
                                Widget:= texture_block:
                                    DefaultImage:= Dev.UI.Textures.VeryRoundedSquare
                                    DefaultTint:= NamedColors.Red
                                    DefaultDesiredSize:= vector2{X:= 100.0, Y:= 100.0}
                            overlay_slot: #* Close Button
                                HorizontalAlignment:= horizontal_alignment.Fill
                                VerticalAlignment:= vertical_alignment.Fill
                                Widget:= CloseButton

    CreateSongListView():overlay=
        overlay:
            Slots:= array:
                overlay_slot: #* Song List View Background
                    HorizontalAlignment:= horizontal_alignment.Fill
                    VerticalAlignment:= vertical_alignment.Fill
                    Widget:= color_block{DefaultColor:= NamedColors.Black, DefaultOpacity:= 0.3}
                overlay_slot: #* Song List View Stack Box
                    HorizontalAlignment:= horizontal_alignment.Fill
                    VerticalAlignment:= vertical_alignment.Fill
                    Padding:= margin{}.All(30.0)
                    Widget:= stack_box:
                        Orientation:= orientation.Horizontal
                        Slots:= array:
                            stack_box_slot: #* Page Buttons
                                HorizontalAlignment:= horizontal_alignment.Fill
                                VerticalAlignment:= vertical_alignment.Fill
                                Distribution:= option{0.1}
                                Padding:= margin{Right:= 15.0}
                                Widget:= CreatePageButtons()
                            stack_box_slot: #* Song List
                                HorizontalAlignment:= horizontal_alignment.Fill
                                VerticalAlignment:= vertical_alignment.Fill
                                Distribution:= option{0.9}
                                Padding:= margin{Left:= 15.0}
                                Widget:= CreateSongList()

    CreatePageButtons():overlay=
        PageUpButton:= button_regular{DefaultText:= S2M("↑")}
        PageUpButton.OnClick().SubscribeWidget(UpdateSongList, -1)

        PageDownButton:= button_regular{DefaultText:= S2M("↓")}
        PageDownButton.OnClick().SubscribeWidget(UpdateSongList, 1)

        overlay:
            Slots:= array:
                overlay_slot: #* Page Buttons Stack Box
                    HorizontalAlignment:= horizontal_alignment.Fill
                    VerticalAlignment:= vertical_alignment.Fill
                    Widget:= stack_box:
                        Orientation:= orientation.Vertical
                        Slots:= array:
                            stack_box_slot: #* Page Up Button
                                HorizontalAlignment:= horizontal_alignment.Center
                                VerticalAlignment:= vertical_alignment.Fill
                                Distribution := option{1.0}
                                Padding:= margin{Bottom:= 230.0, Top:= 15.0}
                                Widget:= PageUpButton
                            stack_box_slot: #* Page Down Button
                                HorizontalAlignment:= horizontal_alignment.Center
                                VerticalAlignment:= vertical_alignment.Fill
                                Distribution := option{1.0}
                                Padding:= margin{Top:= 230.0, Bottom:= 15.0}
                                Widget:= PageDownButton

    CreateSongList():overlay=
        PopulateListItems()
        overlay:
            Slots:= array:
                overlay_slot: #* Song List Stack Box
                    HorizontalAlignment:= horizontal_alignment.Fill
                    VerticalAlignment:= vertical_alignment.Fill
                    Widget:= SongList

    PopulateListItems():void=
        Start := PageNumber * ItemsPerPage
        End := Min(Start + ItemsPerPage, Songs.Length) - 1

        for (Index:= Start..End, Song:= Songs[Index]):
            SongList.AddWidget(CreateSongItem(Song, Index))

    CreateSongItem(Song:song, Index:int):stack_box_slot=
        SongItemButton:= if(Index = SongIndex) then button_regular{} else button_quiet{}
        SongItemButton.OnClick().SubscribeWidget(UpdateSongIndex, Index)

        stack_box_slot: #* Song Item
            HorizontalAlignment:= horizontal_alignment.Fill
            VerticalAlignment:= vertical_alignment.Top
            Padding:= margin{Bottom:= 40.0}
            Widget:= overlay:
                Slots:= array:
                    overlay_slot: #* Song Item BG
                        HorizontalAlignment:= horizontal_alignment.Fill
                        VerticalAlignment:= vertical_alignment.Top
                        Widget:= color_block{DefaultOpacity:= 0.0, DefaultDesiredSize:= vector2{Y:= 152.0}}
                    overlay_slot: #* Song Item Button
                        HorizontalAlignment:= horizontal_alignment.Fill
                        VerticalAlignment:= vertical_alignment.Fill
                        Widget:= SongItemButton
                    overlay_slot: #* Cover Art Image
                        HorizontalAlignment:= horizontal_alignment.Left
                        VerticalAlignment:= vertical_alignment.Center
                        Padding:= margin{Left:= 40.0}
                        Widget:= texture_block{DefaultImage:= Song.CoverArt, DefaultDesiredSize:= vector2{X:= 100.0, Y:= 100.0}}
                    overlay_slot: #* Song Name 
                        HorizontalAlignment:= horizontal_alignment.Left
                        VerticalAlignment:= vertical_alignment.Top
                        Padding:= margin{Left:= 160.0, Top:= 30.0}
                        Widget:= text_block{DefaultText:= S2M(Song.Name)}
                    overlay_slot: #* Artist Name 
                        HorizontalAlignment:= horizontal_alignment.Left
                        VerticalAlignment:= vertical_alignment.Bottom
                        Padding:= margin{Left:= 160.0, Bottom:= 30.0}
                        Widget:= text_block{DefaultText:= S2M(Song.Artist), DefaultTextColor:= color{R:=0.05, G:=0.05, B:=0.05}}

    CreateRightOverlay():overlay=
        overlay:
            Slots:= array:
                overlay_slot: #* Right Background
                    HorizontalAlignment:= horizontal_alignment.Fill
                    VerticalAlignment:= vertical_alignment.Fill
                    Widget:= color_block{DefaultColor:= NamedColors.Black, DefaultOpacity:= 0.3}
                overlay_slot: #* Right Stack Box
                    HorizontalAlignment:= horizontal_alignment.Fill
                    VerticalAlignment:= vertical_alignment.Fill
                    Padding:= margin{}.All(30.0)
                    Widget:= stack_box:
                        Orientation:= orientation.Vertical
                        Slots:= array:
                            stack_box_slot: #* Song Details
                                HorizontalAlignment:= horizontal_alignment.Fill
                                VerticalAlignment:= vertical_alignment.Fill
                                Distribution:= option{0.19}
                                Padding:= margin{Bottom:= 15.0}
                                Widget:= CreateSongDetails()
                            stack_box_slot: #* Difficulty Selection
                                HorizontalAlignment:= horizontal_alignment.Fill
                                VerticalAlignment:= vertical_alignment.Fill
                                Distribution:= option{1.0}
                                Padding:= margin{Top:= 15.0}
                                Widget:= CreateDifficultySelection()

    CreateSongDetails():overlay=
        overlay:


    CreateDifficultySelection():overlay=
        EasyButton:= button_quiet{DefaultText:= S2M("Easy")}
        EasyButton.OnClick().SubscribeWidget(UpdateDifficulty, 0)

        NormalButton:= button_quiet{DefaultText:= S2M("Normal")}
        NormalButton.OnClick().SubscribeWidget(UpdateDifficulty, 1)

        HardButton:= button_quiet{DefaultText:= S2M("Hard")}
        HardButton.OnClick().SubscribeWidget(UpdateDifficulty, 2)

        StartGameButton:= button_loud{DefaultText:= S2M("Start Game")}
        StartGameButton.OnClick().Subscribe(OnStartGameClicked)

        ToggleModeButton:= button_regular{DefaultText:= S2M(Mode)}
        ToggleModeButton.OnClick().Subscribe(UpdateMode)

        overlay:
            Slots:= array:
                overlay_slot: #* Difficulty Selection Stack Box
                    HorizontalAlignment:= horizontal_alignment.Fill
                    VerticalAlignment:= vertical_alignment.Fill
                    Widget:= stack_box:
                        Orientation:= orientation.Vertical
                        Slots:= array:
                            stack_box_slot: #* Easy Difficulty
                                HorizontalAlignment:= horizontal_alignment.Fill
                                VerticalAlignment:= vertical_alignment.Top
                                Padding:= margin{Bottom:= 40.0}
                                Widget:= overlay:
                                    Slots:= array:
                                        overlay_slot: #* Easy BG
                                            HorizontalAlignment:= horizontal_alignment.Fill
                                            VerticalAlignment:= vertical_alignment.Top
                                            Widget:= color_block{DefaultColor:= NamedColors.LightGreen, DefaultDesiredSize:= vector2{Y:= 152.0}}
                                        overlay_slot: #* Easy Button
                                            HorizontalAlignment:= horizontal_alignment.Center
                                            VerticalAlignment:= vertical_alignment.Bottom
                                            Padding:= margin{Bottom:= 20.0}
                                            Widget:= EasyButton
                            stack_box_slot: #* Normal Difficulty
                                HorizontalAlignment:= horizontal_alignment.Fill
                                VerticalAlignment:= vertical_alignment.Top
                                Padding:= margin{Bottom:= 40.0}
                                Widget:= overlay:
                                    Slots:= array:
                                        overlay_slot: #* Normal BG
                                            HorizontalAlignment:= horizontal_alignment.Fill
                                            VerticalAlignment:= vertical_alignment.Top
                                            Widget:= color_block{DefaultColor:= NamedColors.Orange, DefaultDesiredSize:= vector2{Y:= 152.0}}
                                        overlay_slot: #* Normal Button
                                            HorizontalAlignment:= horizontal_alignment.Center
                                            VerticalAlignment:= vertical_alignment.Bottom
                                            Padding:= margin{Bottom:= 20.0}
                                            Widget:= NormalButton
                            stack_box_slot: #* Hard Difficulty
                                HorizontalAlignment:= horizontal_alignment.Fill
                                VerticalAlignment:= vertical_alignment.Top
                                Padding:= margin{Bottom:= 40.0}
                                Widget:= overlay:
                                    Slots:= array:
                                        overlay_slot: #* Hard BG
                                            HorizontalAlignment:= horizontal_alignment.Fill
                                            VerticalAlignment:= vertical_alignment.Top
                                            Widget:= color_block{DefaultColor:= NamedColors.Red, DefaultDesiredSize:= vector2{Y:= 152.0}}
                                        overlay_slot: #* Hard Button
                                            HorizontalAlignment:= horizontal_alignment.Center
                                            VerticalAlignment:= vertical_alignment.Bottom
                                            Padding:= margin{Bottom:= 20.0}
                                            Widget:= HardButton
                            stack_box_slot: #* Start Game Button
                                HorizontalAlignment:= horizontal_alignment.Center
                                VerticalAlignment:= vertical_alignment.Center
                                Distribution:= option{1.0}
                                Padding:= margin{Bottom:= 20.0}
                                Widget:= ToggleModeButton
                            stack_box_slot: #* Start Game Button
                                HorizontalAlignment:= horizontal_alignment.Center
                                VerticalAlignment:= vertical_alignment.Center
                                Widget:= StartGameButton

    UpdateDifficulty(Message:widget_message, Index:int):void=
        set Difficulty = Index

    UpdateSongIndex(Message:widget_message, Index:int):void=
        set SongIndex = Index
        UpdateSongList(Message, 0)

    UpdateMode(Message:widget_message):void=
        set Mode = if(Mode = "Public") then "Private" else "Public"
        if (Button:= button_regular[Message.Source]) then Button.SetText(S2M(Mode))

    OnStartGameClicked(Message:widget_message):void=
        if (SongIndex = -1 or Difficulty = -1) then return
        set AcceptsInput = false
        CloseUI()

    OnCancel(Message:widget_message):void=
        set Mode = "Cancel"
        CloseUI()

    UpdateSongList(Message:widget_message, Offset:int):void=
        if (Overlay:= overlay[SongList.GetParentWidget[]]):
            MaxPages:= (Ceil(Songs.Length / ItemsPerPage) or 0) - 1
            set PageNumber = Max(Min(PageNumber + Offset, MaxPages), 0)
            Overlay.RemoveWidget(SongList)
            set SongList = stack_box{Orientation:= orientation.Vertical}
            PopulateListItems()
            OverlaySlot:= overlay_slot: #* Song List Stack Box
                HorizontalAlignment:= horizontal_alignment.Fill
                VerticalAlignment:= vertical_alignment.Fill
                Widget:= SongList
            Overlay.AddWidget(OverlaySlot)