image_xscale = 0.75 + ((image_xscale - 0.75) / 2)
image_yscale = image_xscale

if time > -1
{
	x += xoff / 10
	image_angle += xoff / 10
	y -= yoff-- / 5
}