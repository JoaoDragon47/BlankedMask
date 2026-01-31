if (global.pause) {exit}

if (timer_alarm_0 > 0) {
	timer_alarm_0--
	if (timer_alarm_0 <= 0 and alarm[0] <= 0) {
		alarm[0] = 1
	}
}

if (!actived) {exit}

run_state()