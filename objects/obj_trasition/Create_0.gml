enum TRANS_MODE{
	OFF,
	NEXT,
	GOTO,
	RESTART,
	INTRO
}

width = display_get_gui_width();
height = display_get_gui_height();
half_height = height / 2;

mode = TRANS_MODE.INTRO;
percent = 1;
target = room;