/// @desc Menu/Bars

#macro SAVEFILE "Save.sav"

gui_width = display_get_gui_width();
gui_height = display_get_gui_height();
gui_marguin = 25.5;

menu_x = gui_width + 300;
menu_y = gui_height - gui_marguin;
menu_x_target = gui_width - gui_marguin;
menu_speed = 25; //lower its faster
menu_font = fnt_menu;
menu_itemheight = font_get_size(fnt_menu);
menu_committed = -1;
menu_control = true;

menu[2] = "New game";
menu[1] = "Continue";
menu[0] = "Quit";

menu_cursor = array_length(menu)-1;

color = c_aqua;

timer = 0;

//Controls
can_move = true;
deadzone = 0.5;


audio_play_sound(snd_menuMusic, 10, false);
