/// @desc Drawing menu

draw_set_font(fnt_menu);
draw_set_halign(fa_right);
draw_set_valign(fa_bottom);

for(var i = 0; i < array_length(menu); i++){
	var offset = 2;
	var txt = menu[i];
	if(menu_cursor == i){
		txt = string_insert("> ", txt, 0);
		color = c_white;
	}
	else{
		color = c_gray;
	}
	var xx = menu_x;
	var yy = menu_y - (menu_itemheight * i * 1.5);
	draw_set_color(c_black);
	draw_text(xx+offset, yy, txt);
	draw_text(xx-offset, yy, txt);
	draw_text(xx, yy+offset, txt);
	draw_text(xx, yy-offset, txt);
	draw_set_color(color);
	draw_text(xx, yy, txt);
}

draw_set_halign(fa_left);
draw_set_font(fnt_creditMenu);
var txtCredit  = "Made by Rat - @pixels_pbpbr";

draw_set_color(c_black);
draw_text(gui_marguin-2, gui_height - gui_marguin, txtCredit);
draw_text(gui_marguin+2, gui_height - gui_marguin, txtCredit);
draw_text(gui_marguin, gui_height - gui_marguin-2, txtCredit);
draw_text(gui_marguin, gui_height - gui_marguin+2, txtCredit);

draw_set_color(c_white);
draw_text(gui_marguin, gui_height - gui_marguin, txtCredit);