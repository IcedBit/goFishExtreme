//	if position_meeting(mouse_x + offset*dcos(angle), mouse_y + offset*dsin(angle), id) && 0 == 1
//	{
//		offset = 25
	//}
	//else
	//{
	//	offset = max(0, 25-point_distance(x, y, mouse_x, mouse_y)/4)
	//}
if ds_exists(global.oppDeck, ds_type_list)
{
	var list = global.oppDeck //ds_list_create()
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
	for (var i = 0; i < ds_list_size(global.oppDeck); i++)
	{
		var currentInstance = global.oppDeck[| i]
		if global.cardTakes <= 0
		{
			currentInstance.offset = 0
		}
		else
		{
			currentInstance.offset = max(0, 25-point_distance(currentInstance.x, currentInstance.y, mouse_x, mouse_y)/4)
		}
	}
	if target != noone
	{
		var targetId = ds_list_find_index(global.oppDeck, target.id)
		if instance_exists(global.oppDeck[| targetId]) and global.cardTakes > 0
		{
			global.oppDeck[| targetId].offset = 25
		}
	}
}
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
		if global.cardTakes > 0
		{
			currentInstance.offset = 0
		}
		else
		{
			currentInstance.offset = max(0, 25-point_distance(currentInstance.x, currentInstance.y, mouse_x, mouse_y)/4)
		}
	}
	if target != noone
	{
		var targetId = ds_list_find_index(global.currentDeck, target.id)
		if instance_exists(global.currentDeck[| targetId]) and global.cardTakes <= 0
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
	for (var i = 0; i < 20; i++)
	{
		if array_length(numOfTypes[i]) >= 4
		{
			global.playScore++
			for (var j = 0; j < 4; j++)
			{
				var index = numOfTypes[i][j]
				instance_create_layer(index.x, index.y, "Discards", ObjBook, {cardType: index.cardType, cardId: global.playScore})
				ds_list_delete(global.currentDeck, ds_list_find_index(global.currentDeck, index))
				instance_destroy(index)
			}
		}
	}
	
	numOfTypes = array_create(20)
	for (var i = 0; i < 20; i++)
	{
		numOfTypes[i] = []
	}
	for (var i = 0; i < ds_list_size(global.oppDeck); i++)
	{
		array_push(numOfTypes[ds_list_find_value(global.oppDeck, i).cardType], ds_list_find_value(global.oppDeck, i))
	}
	for (var i = 0; i < 20; i++)
	{
		if array_length(numOfTypes[i]) >= 4
		{
			global.oppScore++
			for (var j = 0; j < 4; j++)
			{
				var index = numOfTypes[i][j]
				instance_create_layer(index.x, index.y, "Discards", ObjBook, {cardType: index.cardType, cardId: -global.oppScore})
				ds_list_delete(global.oppDeck, ds_list_find_index(global.oppDeck, index))
				instance_destroy(index)
			}
		}
	}
	
	if global.yourTurn && ds_list_size(global.currentDeck) == 0
	{
		ScrDrawPlayer()
		global.yourTurn = false
	}
	
	if ds_list_size(global.currentDeck) == 0 && ds_list_size(global.oppDeck) == 0 && array_length(global.deck) == 0
	{
		if global.playScore > global.oppScore {room_goto(Room3)}
		else {room_goto(Room4)}
	}
	if ds_list_size(global.deck) == 0 && array_length(global.discard) == 0
	{
		ScrDiscardToDeck()
	}
}