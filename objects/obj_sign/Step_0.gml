if((instance_exists(obj_player)) && (point_in_circle(obj_player.x, obj_player.y, x, y, 64))){
	
	if(gamepad_button_check(0, gp_padd) || (keyboard_check_pressed(ord("S")) || keyboard_check_pressed(vk_space)) && (!instance_exists(obj_text))){
		with(instance_create_layer(x,y-32,layer, obj_text)){
		text = other.text;
		lenght = string_length(text);
		}
	}
	sprite_index = spr_signOutlined;
}

else sprite_index = spr_sign;
