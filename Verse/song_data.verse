using { /Fortnite.com/Devices }
using { /Verse.org/Assets }
using { /Verse.org/Simulation }

song := class<castable>:
    Name:string = ""
    Artist:string = ""
    var AudioPlayer:audio_player_device = audio_player_device{}
    CoverArt:texture = Dev.UI.Textures.VeryRoundedSquare
    Tracks:[]track = array{}
    Duration:float = 0.0

track := class:
    Name:string
    Notes:[]tuple(int,float)
    StarThresholds:[]int
    NoteMoveTime:float
    StartDelay:float = 3.0
    