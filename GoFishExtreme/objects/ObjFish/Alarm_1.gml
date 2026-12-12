//tries to take a card

var numOfTypes = array_create(20)
for (var i = 0; i < ds_list_size(global.oppDeck); i++)
{
	numOfTypes[ds_list_find_value(global.oppDeck, i).cardType]++
}
var maxamt = 5
var target = -10
var prefTarg = false
var hasPref = false
var hated = false
for (var i = 0; i < 20; i++)
{
	for (var j = 0; j < array_length(global.memCardHad); j++)
	{
		if global.memCardHad[j][0] == i 
		{
			hasPref = true
			break
		}
	}
	for (var j = 0; j < array_length(global.memCardNot); j++)
	{
		if global.memCardNot[j][0] == i 
		{
			hated = true
			break
		}
	}
	if (numOfTypes[i] <= maxamt || (hasPref && !prefTarg)) && numOfTypes[i] != 0 && !hated
	{
		
		if irandom(1) == 1 || numOfTypes[i] != maxamt {maxamt = numOfTypes[i]}
		target = i
		if !prefTarg || hasPref
		{
			if irandom(1) == 1 || numOfTypes[i] != maxamt || (hasPref && !prefTarg){maxamt = numOfTypes[i]}
			target = i
		}
		if hasPref {prefTarg = true}
	}
	hasPref = false
	hated = false
}

if target == -10 {target = ds_list_find_value(global.oppDeck, 1).cardType}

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
array_push(global.memCardNot, [target, 3])
show_debug_message(string(global.memCardNot))
// more will be done 