
function Keyboard_check_pressed_mutiple(){
	for(var i = 0; i < argument_count; i++){
		if(keyboard_check_pressed(argument[i])) return true;
	}

}