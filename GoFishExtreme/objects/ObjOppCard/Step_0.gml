cardId = ds_list_find_index(global.oppDeck, id)
time += 1
if cardId == -1
{
	show_debug_message("CARD " + string(id) + " COULD NOT BE FOUND")
}
else
{
	var radius = window_get_width
	angle = 45*((cardId-(ds_list_size(global.oppDeck)/2-0.5))*2/max(10,ds_list_size(global.oppDeck)))-90
	var targetX = radius*dcos(angle)+ 960*0.5
	var targetY = (radius*dsin(angle)+radius)/2 + 200*0.8
	x += (targetX - x) * 0.2
	y += (targetY - y) * 0.2
	image_angle = (-angle+90)/2+270
}