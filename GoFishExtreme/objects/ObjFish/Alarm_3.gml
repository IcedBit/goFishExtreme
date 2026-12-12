if !ScrFindCard(target, ObjOppCard, ObjCard, global.oppDeck, global.currentDeck)
{
	ScrDrawOpp()
	if ds_list_find_value(global.oppDeck, ds_list_size(global.oppDeck) - 1).cardType == target 
	{
		image_index = 4
		alarm[0] = 60
	}
	else
	{
		global.yourTurn = true
		active = false
		image_index = 3
		image_xscale = 1.2
		image_yscale = 1.2
		alarm[2] = 60
		for (var i = 0; i < array_length(global.memCardHad); i++)
		{
			if --global.memCardHad[i][1] <= 0
			{
				array_delete(global.memCardHad, i, 1)
				i--
			}
		}
		for (var i = 0; i < array_length(global.memCardNot); i++)
		{
			if --global.memCardNot[i][1] <= 0
			{
				array_delete(global.memCardNot, i, 1)
				i--
			}
		}
	}
}
else
{
	image_index = 4
	alarm[0] = 60
}
