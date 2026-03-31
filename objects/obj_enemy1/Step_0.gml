#region MOVIMENTATION
vsp = vsp + gvt;

#endregion

#region COLISION

// Don't walk of edges
if((grounded) && (afraidOfHeinght) && (!place_meeting(x+hsp, y+1, obj_wall))){
	hsp = -hsp;
}

// Horizontal colision
if (place_meeting(x+hsp, y, obj_wall)){
	while(!place_meeting(x+sign(hsp), y, obj_wall)){
		x = x + sign(hsp);
	}
	hsp = -hsp;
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
// Animations
if (hsp != 0) image_xscale = sign(hsp) * size;
image_yscale = size;

if(!place_meeting(x, y+1, obj_wall)){
	grounded = false;
	image_speed = 0;
	if(vsp < 0) sprite_index = spr_enemy1Jump
	else sprite_index = spr_enemy1Fall;
}
else {
	grounded = true;
	image_speed = 1;
	if(hsp == 0){
		sprite_index = spr_enemy1;
	}
	else sprite_index = spr_enemy1Walk;
}
#endregion









