//input
var confirm = keyboard_check_pressed(confirm_key)

//typing effect
text_progress = min(text_progress + text_speed, text_length)

//finished typing?
if text_progress == text_length{
	if confirm{
		next()	
	}
}
else if confirm{
	text_progress = text_length	
}