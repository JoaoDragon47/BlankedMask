window_set_cursor(cr_none)

if (!audio_is_playing(snd_background)) {
	audio_play_sound(snd_background, AUDIO_PRIORITY_MUSIC, true, 0.15)
}

alpha = 0
angle = 0
fading = false

y_offset = 0
offset_side = 0
offset_max = 12
offset_strenght = 0.1