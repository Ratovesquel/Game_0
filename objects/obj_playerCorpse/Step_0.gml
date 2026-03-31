show_debug_message("Corpse sprite: " + string(sprite_index));
show_debug_message("image_index: " + string(image_index) + " | image_speed: " + string(image_speed));


if(done == 0){
#region MOVIMENTATION
vsp = vsp + gvt;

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
	if (vsp > 0){
		done = 1;
		alarm[0] = 80;
	} 
	
	while(!place_meeting(x, y+sign(vsp), obj_wall)){
		y = y + sign(vsp);
	}
	vsp = 0;
}

y = y + vsp;
#endregion
}