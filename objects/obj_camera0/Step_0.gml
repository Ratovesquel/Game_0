/// @description Update camera

#region MUSIC
if(!audio_is_playing(snd_firstMusic))audio_play_sound(snd_firstMusic,10,false);

#endregion

if (instance_exists(obj_player)){
	xTo = follow.x;
	yTo = follow.y;
}

else if (instance_exists(obj_playerCorpse)){
	xTo = follow.x;
	yTo = follow.y;
}
//Update the object position
x += (xTo - x) / 25;
y += (yTo - y - 15) / 25;

x = clamp(x, viewWidthHalf + buff, room_width -viewWidthHalf - buff);
y = clamp(y, viewHeighthHalf + buff, room_width -viewHeighthHalf - buff);

// Scream shake
if(shake_remain > 0){
	x += random_range(-shake_remain, shake_remain);
	y += random_range(-shake_remain, shake_remain);
	shake_remain = max(0, shake_remain - (1/shake_length)*shake_magnitude);
}

//Update the camera view
camera_set_view_pos(view_camera[0], x-viewWidthHalf, y-viewHeighthHalf);


if (layer_exists("Montains")){
	layer_x("Montains", x/2);
}

if (layer_exists("Trees")){
	layer_x("Trees", x/4);
}
