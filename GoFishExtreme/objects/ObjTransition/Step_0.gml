image_alpha -= (image_alpha - goTo) / 5;
if image_alpha = 1 && goTo == 1
{
	goTo = 1.1
	alarm[0] = 40
}
else if image_alpha == 0 && goTo == 0
{
	instance_destroy()
}