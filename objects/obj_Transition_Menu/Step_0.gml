if transitioning{
	if black_alpha_up{
		black_alpha_value = clamp(black_alpha_value + .01,0, 1)
	}
	if black_alpha_value == 1{
		black_alpha_up = false
		black_alpha_value = clamp(black_alpha_value - .01,0, 1)
	}
	if black_alpha_value == 0 and not black_alpha_up{
		transitioning = false
	}
}