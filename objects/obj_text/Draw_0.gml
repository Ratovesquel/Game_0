var wHalf = w/2;

//Draw the box
draw_set_color(c_black);
draw_set_alpha(0.5);
draw_roundrect_ext(x-wHalf-border, y -h-(border*2), x+wHalf+border,y,15,15,false);
draw_sprite(spr_textTriangle, 0, x, y);
draw_set_alpha(1);

//Draw text
draw_set_color(c_white);
draw_set_font(fnt_signs);
draw_set_halign(fa_center);
draw_set_valign(fa_top);

draw_text(x, y-h-border, current_text);
