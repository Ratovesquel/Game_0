hsp = 0;
vsp = 0;
gvt = 0.25;
done = 0;
image_speed = 1;

ScreenShake(6,60);
audio_play_sound(snd_enemy1Death, 10, false);
game_set_speed(30, gamespeed_fps);

with(obj_camera0) follow = other.id; 