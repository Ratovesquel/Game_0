/// @desc Move the player to another level

with (obj_player){
	if(hasControl){
		hasControl = false;
		SlideTransition(TRANS_MODE.GOTO, other.target);
	}
	
}

