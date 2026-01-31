if (global.pause) {
	alarm[0] = 1
	exit
}
if (!actived or dead) {exit}

var _pop_up = instance_create_layer(0, 0, "ins_ui", obj_popup)

switch (message_id) {
	default:
		timer_alarm_0 = game_get_speed(gamespeed_fps) * 15
		
		_pop_up.message_up = "YOU CAN ENTER THE OTHER WORLD WITH YOUR MASK PRESSING 'E'."
		_pop_up.message_down = "IN THE OTHER WORLD YOU WILL BE ABLE TO COLLECT RESOURCES AND EXPLORE THE PLACE. BUT BE CAREFUL..."
		break;
	
	case 1:
		timer_alarm_0 = game_get_speed(gamespeed_fps) * 15
		
		_pop_up.message_up = "THERE ARE MANY MONSTERS IN THE OTHER WORLD."
		_pop_up.message_down = "YOU ARE SAFE IN THIS WORLD, BUT YOU WON'T BE ABLE TO DO MUCH."
		break;
	
	case 2:
		timer_alarm_0 = game_get_speed(gamespeed_fps) * 15
		
		_pop_up.message_up = "YOU WILL HAVE TO COLLECT ALL 4 GEMS TO RETURN SAFELY TO YOUR WORLD."
		_pop_up.message_down = "LIKE THE RESOURCES, GEMS CAN ONLY BE COLLECTED IN THE OTHER WORLD."
		break;
	
	case 3:
		_pop_up.message_up = "BUT YOU WILL BE ABLE TO SEE THE GEMS, EVEN WHILE IN THIS WORLD."
		_pop_up.message_down = "OH.. BE CAREFUL WITH YOUR SANITY. BYE!"
		break;
}

message_id++