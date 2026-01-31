function Input(_type, _key) constructor {
	switch (_type) {
		case KEYBOARD_TYPE:
			if (typeof(_key) == "string") {
				key = ord(_key)
			} else {
				key = _key
			}
			break;
		
		default:
			key = _key
			break;
	}
	
	//press_key = function() {return}
	//released_key = function() {return}
	//hold_key = function() {return}
	
	switch (_type) {
		case KEYBOARD_TYPE:
			press_key = function() {
				return keyboard_check_pressed(key)
			}
			
			released_key = function() {
				return keyboard_check_released(key)
			}
			
			hold_key = function() {
				return keyboard_check(key)
			}
			break;
		
		case MOUSE_TYPE:
			press_key = function() {
				return mouse_check_button_pressed(key)
			}
			
			released_key = function() {
				return mouse_check_button_released(key)
			}
			
			hold_key = function() {
				return mouse_check_button(key)
			}
			break;
	}
}