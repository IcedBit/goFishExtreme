//	if position_meeting(mouse_x + offset*dcos(angle), mouse_y + offset*dsin(angle), id) && 0 == 1
//	{
//		offset = 25
	//}
	//else
	//{
	//	offset = max(0, 25-point_distance(x, y, mouse_x, mouse_y)/4)
	//}
if ds_exists(global.currentDeck, ds_type_list)
{
	var list = global.currentDeck //ds_list_create()
	var filter = ds_list_size(list) //instance_position_list(mouse_x, mouse_y, all, list, false)
	var target = noone
	var targetDepth = infinity
	for (var i = 0; i < filter; i++)
	{
		var currentInstance = list[| i]
		if (currentInstance.depth < targetDepth && position_meeting(mouse_x, mouse_y, currentInstance))
		{
			targetDepth = currentInstance.depth
			target = currentInstance
		}
	}
	//ds_list_destroy(list)
	for (var i = 0; i < ds_list_size(global.currentDeck); i++)
	{
		var currentInstance = global.currentDeck[| i]
		currentInstance.offset = max(0, 25-point_distance(currentInstance.x, currentInstance.y, mouse_x, mouse_y)/4)
	}
	if target != noone
	{
		var targetId = ds_list_find_index(global.currentDeck, target.id)
		if instance_exists(global.currentDeck[| targetId])
		{
			global.currentDeck[| targetId].offset = 25
		}
	}
	
	var numOfTypes = array_create(20)
	for (var i = 0; i < 20; i++)
	{
		numOfTypes[i] = []
	}
	for (var i = 0; i < ds_list_size(global.currentDeck); i++)
	{
		array_push(numOfTypes[ds_list_find_value(global.currentDeck, i).cardType], ds_list_find_value(global.currentDeck, i))
	}
	for (var i = 0; i < 20; i++) //starting here it breaks, please help
	{
		if array_length(numOfTypes[i]) >= 4
		{
			for (var n = 0; n < 4; n++)
			{
				var index = numOfTypes[i][n]
				instance_create_layer(index.x, index.y, "Discards", ObjBook, {cardType: index.cardType})
				ds_list_delete(global.currentDeck, ds_list_find_index(global.currentDeck, index))
				instance_destroy(index)
			}
		}
	}
	show_debug_message(string(numOfTypes))
}