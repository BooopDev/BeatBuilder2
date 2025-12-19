using { /Verse.org/Simulation }

time_handler:= class:
    var StartTime:float = 0.0
    var Offset:float = 0.0

    Start(StartDelay:float)<suspends>:void={
        set StartTime = GetSimulationElapsedTime()
        set Offset = StartDelay
    }
    
    Reset():void={
        set StartTime = 0.0
        set Offset = 0.0
    }
    
    GetElapsedTime()<transacts>:float = GetSimulationElapsedTime() - StartTime

    GetChartTime()<transacts>:float = GetElapsedTime() - Offset