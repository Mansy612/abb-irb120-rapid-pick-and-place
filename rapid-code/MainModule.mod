MODULE MainModule
	CONST robtarget home:=[[310.27,-3.32,549.35],[0.00211282,0.0282006,-0.999599,-0.00104499],[-1,0,-5,0],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
	CONST robtarget home10:=[[320.31,118.06,374.83],[0.00211189,0.0282035,-0.999599,-0.00104319],[0,0,-4,0],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
	CONST robtarget point1:=[[320.31,118.06,374.83],[0.00211008,0.0281996,-0.9996,-0.00104378],[0,0,-4,0],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
	CONST robtarget point11:=[[320.31,118.06,200.26],[0.00211253,0.028196,-0.9996,-0.00104556],[0,0,-4,0],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
	CONST robtarget pickup1:=[[320.31,118.06,200.26],[0.00211253,0.028196,-0.9996,-0.00104556],[0,0,-4,0],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
	CONST robtarget pickup11:=[[320.31,118.06,375.10],[0.00210983,0.028199,-0.9996,-0.00104235],[0,0,-4,0],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
	CONST robtarget afterpick:=[[320.31,118.06,375.10],[0.00211059,0.0281982,-0.9996,-0.00104463],[0,0,-4,0],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
	CONST robtarget afterpick10:=[[490.92,169.24,320.60],[0.00210642,0.0281928,-0.9996,-0.00104404],[0,0,-4,0],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
	CONST robtarget release:=[[490.92,169.24,320.60],[0.00210604,0.0281972,-0.9996,-0.00104601],[0,0,-4,0],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
	CONST robtarget release10:=[[490.92,169.24,200.49],[0.00210679,0.0281987,-0.9996,-0.00104466],[0,0,-4,0],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
	CONST robtarget finalrelease:=[[490.92,169.24,200.49],[0.00210726,0.0281975,-0.9996,-0.00104608],[0,0,-4,0],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
	CONST robtarget finalrelease10:=[[490.92,169.24,372.13],[0.00210637,0.0281955,-0.9996,-0.00104597],[0,0,-4,0],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
	CONST robtarget afterrelease:=[[490.92,169.24,372.13],[0.00210751,0.0281976,-0.9996,-0.00104367],[0,0,-4,0],[9E+09,9E+09,9E+09,9E+09,9E+09,9E+09]];
	PROC main()
		MoveL home, v1000, fine, tool0;
		MoveL startingpoint, v1000, fine, tool0;
		MoveL firstpickup, v1000, fine, tool0;
		Set DO16_GRIPPER_ON;
		MoveL afterpick, v1000, fine, tool0;
		MoveL release, v1000, fine, tool0;
		MoveL lastrelease, v1000, fine, tool0;
		Reset DO16_GRIPPER_ON;
		MoveL afterrelease, v1000, fine, tool0;
        
        !2nd peg
        MoveL Offs(startingpoint,0,-25,0), v1000, fine, tool0;
        MoveL Offs(firstpickup,0,-25,0), v1000, fine, tool0;
        Set DO16_GRIPPER_ON;
        MoveL Offs(afterpick,0,-25,0), v1000, fine, tool0;
        MoveL Offs(release,-30,0,0), v1000, fine, tool0;
        MoveL Offs(lastrelease,-30,0,0), v1000, fine, tool0;
        Reset DO16_GRIPPER_ON;
        MoveL Offs(afterrelease,-30,0,0), v1000, fine, tool0;
        
        !3rd peg
        MoveL Offs(startingpoint,0,-50,0), v1000, fine, tool0;
        MoveL Offs(firstpickup,0,-50,0), v1000, fine, tool0;
        Set DO16_GRIPPER_ON;
        MoveL Offs(afterpick,0,-50,0), v1000, fine, tool0;
        MoveL Offs(release,-60,0,0), v1000, fine, tool0;
        MoveL Offs(lastrelease,-60,0,0), v1000, fine, tool0;
        Reset DO16_GRIPPER_ON;
        MoveL Offs(afterrelease,-60,0,0), v1000, fine, tool0;
        
        !4th peg
        MoveL Offs(startingpoint,0,-75,0), v1000, fine, tool0;
        MoveL Offs(firstpickup,0,-75,0), v1000, fine, tool0;
        Set DO16_GRIPPER_ON;
        MoveL Offs(afterpick,0,-75,0), v1000, fine, tool0;
        MoveL Offs(release,-90,0,0), v1000, fine, tool0;
        MoveL Offs(lastrelease,-90,0,0), v1000, fine, tool0;
        Reset DO16_GRIPPER_ON;
        MoveL Offs(afterrelease,-90,0,0), v1000, fine, tool0;
        
        !5th peg
        MoveL Offs(startingpoint,0,-100,0), v1000, fine, tool0;
        MoveL Offs(firstpickup,0,-100,0), v1000, fine, tool0;
        Set DO16_GRIPPER_ON;
        MoveL Offs(afterpick,0,-100,0), v1000, fine, tool0;
        MoveL Offs(release,-120,0,0), v1000, fine, tool0;
        MoveL Offs(lastrelease,-120,0,0), v1000, fine, tool0;
        Reset DO16_GRIPPER_ON;
        MoveL Offs(afterrelease,-120,0,0), v1000, fine, tool0;
        
        
        
        !14th peg
        MoveL Offs(startingpoint,-30,-150,0), v500, fine, tool0;
		MoveL Offs(firstpickup,-30,-150,0), v500, fine, tool0;
		Set DO16_GRIPPER_ON;
		MoveL Offs(afterpick,-30,-50,0), v500, fine, tool0;
		MoveL Offs(release,-120,-50,0), v500, fine, tool0;
		MoveL Offs(lastrelease,-120,-50,0), v500, fine, tool0;
		Reset DO16_GRIPPER_ON;
		MoveL Offs(afterrelease,-120,-50,0), v500, fine, tool0;
        
        !15th peg
        MoveL Offs(startingpoint,-60,0,0), v500, fine, tool0;
		MoveL Offs(firstpickup,-60,-0,0), v500, fine, tool0;
		Set DO16_GRIPPER_ON;
		MoveL Offs(afterpick,-60,0,0), v500, fine, tool0;
		MoveL Offs(release,-90,-50,0), v500, fine, tool0;
		MoveL Offs(lastrelease,-90,-50,0), v500, fine, tool0;
		Reset DO16_GRIPPER_ON;
		MoveL Offs(afterrelease,-90,-50,0), v500, fine, tool0;
        
        !16th peg
        MoveL Offs(startingpoint,-60,-25,0), v500, fine, tool0;
		MoveL Offs(firstpickup,-60,-25,0), v500, fine, tool0;
		Set DO16_GRIPPER_ON;
		MoveL Offs(afterpick,-60,-25,0), v500, fine, tool0;
		MoveL Offs(release,-60,-50,0), v500, fine, tool0;
		MoveL Offs(lastrelease,-60,-50,0), v500, fine, tool0;
		Reset DO16_GRIPPER_ON;
		MoveL Offs(afterrelease,-60,-50,0), v500, fine, tool0;
        
        !17th peg
        MoveL Offs(startingpoint,-60,-50,0), v500, fine, tool0;
		MoveL Offs(firstpickup,-60,-50,0), v500, fine, tool0;
		Set DO16_GRIPPER_ON;
		MoveL Offs(afterpick,-60,-50,0), v500, fine, tool0;
		MoveL Offs(release,-30,-50,0), v500, fine, tool0;
		MoveL Offs(lastrelease,-30,-50,0), v500, fine, tool0;
		Reset DO16_GRIPPER_ON;
		MoveL Offs(afterrelease,-30,-50,0), v500, fine, tool0;
        
        !18th peg
        MoveL Offs(startingpoint,-60,-75,0), v500, fine, tool0;
		MoveL Offs(firstpickup,-60,-75,0), v500, fine, tool0;
		Set DO16_GRIPPER_ON;
		MoveL Offs(afterpick,-60,-75,0), v500, fine, tool0;
		MoveL Offs(release,0,-50,0), v500, fine, tool0;
		MoveL Offs(lastrelease,0,-50,0), v500, fine, tool0;
		Reset DO16_GRIPPER_ON;
		MoveL Offs(afterrelease,0,-50,0), v500, fine, tool0;
        
        !19th peg
        MoveL Offs(startingpoint,-60,-100,0), v500, fine, tool0;
		MoveL Offs(firstpickup,-60,-100,0), v500, fine, tool0;
		Set DO16_GRIPPER_ON;
		MoveL Offs(afterpick,-60,-100,0), v500, fine, tool0;
		MoveL Offs(release,0,-75,0), v500, fine, tool0;
		MoveL Offs(lastrelease,0,-75,0), v500, fine, tool0;
		Reset DO16_GRIPPER_ON;
		MoveL Offs(afterrelease,0,-75,0), v500, fine, tool0;
        
        !20th peg
        MoveL Offs(startingpoint,-60,-125,0), v500, fine, tool0;
		MoveL Offs(firstpickup,-60,-125,0), v500, fine, tool0;
		Set DO16_GRIPPER_ON;
		MoveL Offs(afterpick,0,-125,0), v500, fine, tool0;
		MoveL Offs(release,0,-100,0), v500, fine, tool0;
		MoveL Offs(lastrelease,0,-100,0), v500, fine, tool0;
		Reset DO16_GRIPPER_ON;
		MoveL Offs(afterrelease,0,-100,0), v500, fine, tool0;
        
        
        MoveL home, v1000, fine, tool0;
        
	ENDPROC
ENDMODULE