using { /Fortnite.com/UI }
using { /UnrealEngine.com/Temporary/SpatialMath }
using { /UnrealEngine.com/Temporary/UI }
using { /Verse.org/Assets }
using { /Verse.org/Colors }
using { /Verse.org/Simulation }

ui_join_lobby:= class:
    Player:player
    Lobbies:[]lobby_manager
    ItemsPerPage:int = 4
    var Canvas:canvas = canvas{}
    var PageNumber:int = 0
    var LobbyList:stack_box = stack_box{Orientation:= orientation.Vertical}
    var LobbyIndex:int = -1
    var Mode:string = "Public"
    var AcceptsInput:logic = false
    CloseUIEvent:event() = event(){}

    ShowUI()<suspends>:tuple(int, string)=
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
        return (LobbyIndex, Mode)
    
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
                            stack_box_slot: #* Lobby List View
                                HorizontalAlignment:= horizontal_alignment.Fill
                                VerticalAlignment:= vertical_alignment.Fill
                                Distribution:= option{0.85}
                                Padding:= margin{Top:= 15.0}
                                Widget:= CreateLobbyListView()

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
                        DefaultText:= S2M("Lobby Selection")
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

    CreateLobbyListView():overlay=
        overlay:
            Slots:= array:
                overlay_slot: #* Lobby List View Background
                    HorizontalAlignment:= horizontal_alignment.Fill
                    VerticalAlignment:= vertical_alignment.Fill
                    Widget:= color_block{DefaultColor:= NamedColors.Black, DefaultOpacity:= 0.3}
                overlay_slot: #* Lobby List View Stack Box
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
                            stack_box_slot: #* Lobby List
                                HorizontalAlignment:= horizontal_alignment.Fill
                                VerticalAlignment:= vertical_alignment.Fill
                                Distribution:= option{0.9}
                                Padding:= margin{Left:= 15.0}
                                Widget:= CreateLobbyList()

    CreatePageButtons():overlay=
        PageUpButton:= button_regular{DefaultText:= S2M("↑")}
        PageUpButton.OnClick().SubscribeWidget(UpdateLobbyList, -1)

        PageDownButton:= button_regular{DefaultText:= S2M("↓")}
        PageDownButton.OnClick().SubscribeWidget(UpdateLobbyList, 1)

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

    CreateLobbyList():overlay=
        PopulateListItems()
        overlay:
            Slots:= array:
                overlay_slot: #* Lobby List Stack Box
                    HorizontalAlignment:= horizontal_alignment.Fill
                    VerticalAlignment:= vertical_alignment.Fill
                    Widget:= LobbyList

    PopulateListItems():void=
        Start := PageNumber * ItemsPerPage
        End := Min(Start + ItemsPerPage, Lobbies.Length) - 1

        for (Index:= Start..End, Lobby:= Lobbies[Index]):
            LobbyList.AddWidget(CreateLobbyItem(Lobby, Index))

    CreateLobbyItem(Lobby:lobby_manager, Index:int):stack_box_slot=
        LobbyItemButton:= if(Index = LobbyIndex) then button_regular{} else button_quiet{}
        LobbyItemButton.OnClick().SubscribeWidget(UpdateLobbyIndex, Index)

        stack_box_slot: #* Lobby Item
            HorizontalAlignment:= horizontal_alignment.Fill
            VerticalAlignment:= vertical_alignment.Top
            Padding:= margin{Bottom:= 40.0}
            Widget:= overlay:
                Slots:= array:
                    overlay_slot: #* Lobby Item BG
                        HorizontalAlignment:= horizontal_alignment.Fill
                        VerticalAlignment:= vertical_alignment.Top
                        Widget:= color_block{DefaultOpacity:= 0.0, DefaultDesiredSize:= vector2{Y:= 152.0}}
                    overlay_slot: #* Lobby Item Button
                        HorizontalAlignment:= horizontal_alignment.Fill
                        VerticalAlignment:= vertical_alignment.Fill
                        Widget:= LobbyItemButton
                    overlay_slot: #* Cover Art Image
                        HorizontalAlignment:= horizontal_alignment.Left
                        VerticalAlignment:= vertical_alignment.Center
                        Padding:= margin{Left:= 40.0}
                        Widget:= texture_block{DefaultImage:= Lobby.Song.CoverArt, DefaultDesiredSize:= vector2{X:= 100.0, Y:= 100.0}}
                    overlay_slot: #* Lobby Name 
                        HorizontalAlignment:= horizontal_alignment.Left
                        VerticalAlignment:= vertical_alignment.Top
                        Padding:= margin{Left:= 160.0, Top:= 30.0}
                        Widget:= text_block{DefaultText:= S2M(Lobby.Song.Name)}
                    overlay_slot: #* Artist Name 
                        HorizontalAlignment:= horizontal_alignment.Left
                        VerticalAlignment:= vertical_alignment.Bottom
                        Padding:= margin{Left:= 160.0, Bottom:= 30.0}
                        Widget:= text_block{DefaultText:= S2M(Lobby.Song.Artist), DefaultTextColor:= color{R:=0.05, G:=0.05, B:=0.05}}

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
                            stack_box_slot: #* Lobby Details
                                HorizontalAlignment:= horizontal_alignment.Fill
                                VerticalAlignment:= vertical_alignment.Fill
                                Distribution:= option{0.19}
                                Padding:= margin{Bottom:= 15.0}
                                Widget:= CreateLobbyDetails()
                            stack_box_slot: #* Difficulty Selection
                                HorizontalAlignment:= horizontal_alignment.Fill
                                VerticalAlignment:= vertical_alignment.Fill
                                Distribution:= option{1.0}
                                Padding:= margin{Top:= 15.0}
                                Widget:= CreateJoinGameSection()

    CreateLobbyDetails():overlay=
        overlay:


    CreateJoinGameSection():overlay=
        StartGameButton:= button_loud{DefaultText:= S2M("Start Game")}
        StartGameButton.OnClick().Subscribe(OnJoinGameClicked)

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
                                            Widget:= overlay{}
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
                                            Widget:= overlay{}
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
                                            Widget:= overlay{}
                            stack_box_slot: #* Start Game Button
                                HorizontalAlignment:= horizontal_alignment.Center
                                VerticalAlignment:= vertical_alignment.Center
                                Distribution:= option{1.0}
                                Padding:= margin{Bottom:= 20.0}
                                Widget:= overlay{}
                            stack_box_slot: #* Start Game Button
                                HorizontalAlignment:= horizontal_alignment.Center
                                VerticalAlignment:= vertical_alignment.Center
                                Widget:= StartGameButton

    UpdateLobbyIndex(Message:widget_message, Index:int):void=
        set LobbyIndex = Index
        UpdateLobbyList(Message, 0)

    OnJoinGameClicked(Message:widget_message):void=
        if (LobbyIndex = -1) then return
        set AcceptsInput = false
        CloseUI()

    OnCancel(Message:widget_message):void=
        set Mode = "Cancel"
        CloseUI()

    UpdateLobbyList(Message:widget_message, Offset:int):void=
        if (Overlay:= overlay[LobbyList.GetParentWidget[]]):
            MaxPages:= (Ceil(Lobbies.Length / ItemsPerPage) or 0) - 1
            set PageNumber = Max(Min(PageNumber + Offset, MaxPages), 0)
            Overlay.RemoveWidget(LobbyList)
            set LobbyList = stack_box{Orientation:= orientation.Vertical}
            PopulateListItems()
            OverlaySlot:= overlay_slot: #* Lobby List Stack Box
                HorizontalAlignment:= horizontal_alignment.Fill
                VerticalAlignment:= vertical_alignment.Fill
                Widget:= LobbyList
            Overlay.AddWidget(OverlaySlot)