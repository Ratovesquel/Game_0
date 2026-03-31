/// @desc Draw black bars

if (mode != TRANS_MODE.OFF){
	draw_set_color(c_black);
	draw_rectangle(0, 0, width, percent*half_height, false);
	draw_rectangle(0, height, width, height - (percent*half_height), false);
	}
	
	

//	 show the state of transition mode
//draw_set_color(c_white);
//draw_text(50, 50, string(percent))

//draw_set_color(c_white);
//draw_text(50, 70, "mode:")

//draw_set_color(c_white);
//switch (mode){
//			case 0: {
//				draw_text(97, 70, "OFF")
//				break;
//			}
			
//			case 1: {
//				draw_text(97, 70, "NEXT")							
//				break;
//			}
			
//			case 2: {
//				draw_text(97, 70, "GOTO")							
//				break;
//			}
			
//			case 3: {
//				draw_text(97, 70, "RESTART")
//				break;
//			}
//			case 4: {
//				draw_text(97, 70, "INTRO")
//				break;
//			}
//}