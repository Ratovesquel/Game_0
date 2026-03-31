if(hasControl){	
#region KEYBOARD IMPUT
key_left = keyboard_check(vk_left) || keyboard_check(ord("A"));
key_right = keyboard_check(vk_right) || keyboard_check(ord("D"));
key_up = keyboard_check(vk_up) || keyboard_check(ord("W"));
#endregion

#region CONTROLLER
if ((key_left) || (key_right) || (key_up)){
	controller = 0;
}

if ((abs(gamepad_axis_value(0, gp_axislh)) > global.deadZone) || (gamepad_button_check(0, gp_padl)) || (gamepad_button_check(0, gp_padr))){
	key_left = abs(min(gamepad_axis_value(0, gp_axislh), 0)) || gamepad_button_check(0, gp_padl);
	key_right = max(gamepad_axis_value(0, gp_axislh), 0) || gamepad_button_check(0, gp_padr);
	controller = 1;
}

if (gamepad_button_check(0, gp_face1)){
	key_up = 1;
	controller = 1;
}
#endregion
}else{
	key_left = 0;
	key_right = 0;
	key_up = 0;
}

#region MOVIMENTATION

var move = key_right - key_left;

hsp = move * walksp;

vsp = vsp + gvt;

// jumping
canJump--;
if ((canJump > 0) && (key_up)){
	vsp = -6.25;
	canJump = 0;
}
#endregion

#region COLISION
// Horizontal colision
if (place_meeting(x+hsp, y, obj_wall)){
	while(!place_meeting(x+sign(hsp), y, obj_wall)){
		x = x + sign(hsp);
	}
	hsp = 0;
}

x = x + hsp;


// Vertical colision
if (place_meeting(x, y+vsp, obj_wall)){
	while(!place_meeting(x, y+sign(vsp), obj_wall)){
		y = y + sign(vsp);
	}
	vsp = 0;
}

y = y + vsp;
#endregion

#region ANIMATION

timerWalk++;

// Animations
if (hsp != 0) image_xscale = sign(hsp);

if(!place_meeting(x, y+1, obj_wall)){
	image_speed = 0;
	timerWalk = 0;
	if(vsp < 0) sprite_index = spr_playerJump_v3;
	else sprite_index = spr_playerFall_v3;
}
else {
	canJump = 6;
	if(sprite_index == spr_playerFall_v3){
		audio_sound_pitch(snd_landing, random_range(0.7, 1.3));
		audio_play_sound(snd_landing, 5, false);
	}
	
	image_speed = 1;
	
	if(hsp == 0){
		sprite_index = spr_player_v3;
	}
	else{
		sprite_index = spr_playerWalk_v3;
		if(playStep){
			audio_play_sound(choose(snd_footStep1, snd_footStep2, snd_footStep3), 1, false);
			playStep = false;
		}
		
		if(timerWalk >= 24) {
			playStep = true;
			timerWalk = 0;
		}
	}

}
#endregion

