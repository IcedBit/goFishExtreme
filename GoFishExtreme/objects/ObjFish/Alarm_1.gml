//tries to take a card

var numOfTypes = array_create(20)
for (var i = 0; i < ds_list_size(global.oppDeck); i++)
{
	numOfTypes[ds_list_find_value(global.oppDeck, i).cardType]++
}
var maxamt = 5
var target = 0
for (var i = 0; i < 20; i++)
{
	if numOfTypes[i] <= maxamt && numOfTypes[i] != 0
	{
		if irandom(1) == 1 || numOfTypes[i] != maxamt {maxamt = numOfTypes[i]}
		target = i
	}
}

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
	}
}
else
{
	image_index = 4
	alarm[0] = 60
}
// more will be done 