image_xscale = 1.5
image_yscale = image_xscale

if !clicked
{
	clicked = true
	instance_create_layer(0, 0, "transition", ObjTransition)
	audio_play_sound(SndStart, 10, false)
	alarm[0] = 90
}