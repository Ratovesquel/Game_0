/// @description Set up camera
viewWidthHalf = camera_get_view_width(view_camera[0]) / 2;
viewHeighthHalf = camera_get_view_height(view_camera[0]) / 2;

follow = obj_player;
shake_length = 0;
shake_magnitude = 0;
shake_remain = 0;
buff = 16;
xTo = xstart;
yTo = ystart;