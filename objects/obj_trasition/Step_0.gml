/// @desc Restart and Trans Mode

#region RESTART SYSTEM
if (keyboard_check_pressed(ord("R")) || gamepad_button_check(0, gp_start)){
	game_set_speed(60,gamespeed_fps);
	SlideTransition(TRANS_MODE.RESTART);
}
#endregion

#region SEMI-RESTART SYSTEM
if (keyboard_check_pressed(ord("T")) || gamepad_button_check(0, gp_select)){
	game_set_speed(60,gamespeed_fps);
	SlideTransition(TRANS_MODE.GOTO, room);
}
#endregion

#region TRAS MODE OPERATION
if (mode != TRANS_MODE.OFF){
	if (mode == TRANS_MODE.INTRO){
		percent = max(0, percent - max((percent/10), 0.005));
	}
	else{
		percent = min(1.2, percent + max(((1.2 - percent)/10), 0.005));
	}
	
	if(percent == 1.2 || percent == 0){
		switch (mode){
			case TRANS_MODE.INTRO: {
				mode = TRANS_MODE.OFF;
				break;
			}
			
			case TRANS_MODE.NEXT: {
				mode = TRANS_MODE.INTRO;
				room_goto_next();				
				break;
			}
			
			case TRANS_MODE.GOTO: {
				mode = TRANS_MODE.INTRO;
				room_goto(target);				
				break;
			}
			
			case TRANS_MODE.RESTART: {
				game_restart();
				break;
			}
		}
	}

}
#endregion