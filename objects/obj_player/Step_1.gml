if (global.pause) {exit}

if (!actived or dead) {exit}

if (mouse_wheel_up()) {
	slot_item_selected--
	if (slot_item_selected < 0) {
		slot_item_selected = inventory.size - 1
	}
}


if (mouse_wheel_down()) {
	slot_item_selected++
	if (slot_item_selected >= inventory.size) {
		slot_item_selected = 0
	}
}


for (var i = 1; i <= inventory.size; i++) {
	if (keyboard_check_pressed(ord(string(i)))) {
		slot_item_selected = i - 1
	}
}