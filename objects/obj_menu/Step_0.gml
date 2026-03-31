/// @desc Control menu/animation
#region ANIMATION
//Menu entrance
menu_x += (menu_x_target - menu_x) / menu_speed;


//Menu floating
menu_y = menu_y + sin(timer * -0.03) * 0.5;
timer++;
#endregion

#region MOVE MENU
//Moving the Menu
var axis_v = gamepad_axis_value(0, gp_axislv);

if(menu_control){
	//Up
	if(Keyboard_check_pressed_mutiple(ord("W"), vk_up, vk_backspace) || gamepad_button_check_pressed(0, gp_padu)){
		menu_cursor++;
		if(menu_cursor >= array_length(menu)) menu_cursor = 0;
	}
	
	else if (axis_v < -deadzone && can_move) {
		menu_cursor++;
		if (menu_cursor >= array_length(menu)) menu_cursor = 0;
		can_move = false;
	}
	
	
   //Down
	if(Keyboard_check_pressed_mutiple(ord("S"), vk_down) || gamepad_button_check_pressed(0, gp_padd)){
		menu_cursor--;
		if(menu_cursor < 0) menu_cursor = array_length(menu)-1;
	}
	
	else if (axis_v > deadzone && can_move) {
	    menu_cursor--;
		if (menu_cursor < 0) menu_cursor = array_length(menu) - 1;
		can_move = false;
	}
	
	//Restart can_move
	if (abs(axis_v) < deadzone) {
		can_move = true;
	}
	
	
	//Confirmation
	if(keyboard_check_pressed(vk_enter)) || (gamepad_button_check(0, gp_face1)){
		menu_x_target = gui_width + 200;
		menu_committed = menu_cursor;
		ScreenShake(6, 30);
		menu_control = false;
		audio_play_sound(snd_menuStart, 10, false);
		audio_stop_sound(snd_menuMusic);
	}
}


if(menu_committed != -1) && (menu_x < gui_width+150){
	switch(menu_committed){
		case 2: default: SlideTransition(TRANS_MODE.NEXT); break;
		case 1: {
			if(!file_exists(SAVEFILE)) SlideTransition(TRANS_MODE.NEXT);
			else {
				var file = file_text_open_read(SAVEFILE);
				var target = file_text_read_real(file);
				file_text_close(file);
				SlideTransition(TRANS_MODE.GOTO, target);
			}
		}
		break;
		case 0: game_end(); break;
	
	}
}
#endregion