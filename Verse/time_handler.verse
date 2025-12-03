using { /Verse.org/Simulation }

time_handler:= class:
    var StartTime:float = 0.0
    var Offset:float = 0.0

    Start(StartDelay:float):void={
        set StartTime = GetSimulationElapsedTime()
        set Offset = StartDelay
    }
    
    GetElapsedTime()<transacts>:float = GetSimulationElapsedTime() - StartTime

    GetChartTime()<transacts>:float = GetElapsedTime() - Offset