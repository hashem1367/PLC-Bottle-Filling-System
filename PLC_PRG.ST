PROGRAM PLC_PRG
VAR
	(*Inputs*)
	
	StartButton : BOOL := FALSE;
	StopButton : BOOL := FALSE;
	BottleSensor : BOOL := FALSE;
	ResetCounter : BOOL := FALSE;
	
	
	(*Outputs*)
	ConveyorMotor : BOOL := FALSE;
	FillValve : BOOL := FALSE;
	
	(*Status Lamps*)
	RunningLamp : BOOL := FALSE;
	StoppedLamp : BOOL := TRUE;
	AlarmLamp : BOOL := FALSE;
 
	(* Counter *)
	BottleCount : INT := 0;
	
	(* Function Blocks *)
	FillTimer : TON;
	SensorTrigger : R_TRIG;
	
	(* Internal Variables *)
	Filling : BOOL := FALSE;
	
END_VAR





(* Implementation*)

IF StartButton THEN

	ConveyorMotor := TRUE;
	RunningLamp := TRUE;
	StoppedLamp := FALSE;

END_IF;


IF StopButton THEN
	ConveyorMotor := FALSE;
	RunningLamp := FALSE;
	StoppedLamp := TRUE;
END_IF;

IF BottleSensor THEN

    ConveyorMotor := FALSE;
    RunningLamp := FALSE;
    StoppedLamp := TRUE;

    FillValve := TRUE;
    Filling := TRUE;

END_IF;

(* TIMER *)

FillTimer(IN := Filling, PT:= T#5S);
IF FillTimer.Q THEN

    FillValve := FALSE;
    Filling := FALSE;

    ConveyorMotor := TRUE;
    RunningLamp := TRUE;
    StoppedLamp := FALSE;

END_IF;

SensorTrigger(CLK := FillTimer.Q);

IF SensorTrigger.Q THEN
    BottleCount := BottleCount + 1;
END_IF;

IF ResetCounter THEN
    BottleCount := 0;
END_IF;







