function ScrFindCard(targetType, user, taken, uList, tList){
	var list = ds_list_create()
	var filter = instance_number(taken)
	for (var i = 0; i < instance_number(taken); i++)
	{
		ds_list_add(list, instance_find(taken, i))
	}
	var target = ds_list_create()
	for (var i = 0; i < filter; i++)
	{
		var currentInstance = list[| i]
		if (currentInstance.cardType == targetType)
		{
			ds_list_add(target, currentInstance);
		}
	}
	ds_list_destroy(list)
	if !ds_list_empty(target)
	{
		for (var i = 0; i < ds_list_size(target); i++)
		{	
			with (ds_list_find_value(target, i))
			{
				var card = instance_create_layer(x, y, "Instances", user, {cardType: cardType})
				ds_list_add(uList, card)
				if global.selectedCard == self
				{
					global.selectedCard = noone
				}	
				ds_list_delete(tList, ds_list_find_index(tList, self.id))
				instance_destroy()	
			}
		}
		return true
	}
	else
	{
		return false	
	}
}