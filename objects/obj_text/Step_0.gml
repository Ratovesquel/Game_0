letters += spd;
current_text = string_copy(text, 1, floor(letters));

draw_set_font(fnt_menu);
if(h == 0) h = string_height(text)/3;
w = string_width(text)/2;

// Destroy when done
if(letters >= lenght) && (keyboard_check(vk_anykey)){
	instance_destroy();
	with(obj_camera0) follow = obj_player;
}
