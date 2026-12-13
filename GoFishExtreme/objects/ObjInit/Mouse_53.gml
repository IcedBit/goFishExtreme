var list = ds_list_create()
var filter = instance_position_list(mouse_x, mouse_y, all, list, false)
var target = noone
var targetDepth = infinity
for (var i = 0; i < filter; i++)
{
	var currentInstance = list[| i]
	if (currentInstance.depth < targetDepth)
	{
		targetDepth = currentInstance.depth
		target = currentInstance
	}
}
ds_list_destroy(list)
if target != noone
{
	if target.object_index == ObjCard
	{
		var targetId = ds_list_find_index(global.currentDeck, target.id)
		if instance_exists(global.currentDeck[| targetId]) && target == global.selectedCard
		{
			global.selectedCard = noone
		}
		else
		{
			global.selectedCard = target.id
		}
		
	}
	else if target.object_index == ObjButtons
	{
		var buttonPressed = target.buttonId
		if buttonPressed == 2
		{
			var targetId = ds_list_find_index(global.currentDeck, global.selectedCard.id)
			if instance_exists(global.currentDeck[| targetId])
			{
				if global.selectedCard.cardType == 2
				{
					//rubic cube
					ScrShuffleDeck()
				}
				else if global.selectedCard.cardType == 6
				{
					//wheel of forutne
					if choose(true, false)
					{
						for (var i = 0; i < irandom(2)+1; i++)
						{
							ScrDrawPlayer()
						}
					}
					else
					{
						for (var i = 0; i < irandom(2)+1; i++)
						{
							if ds_list_size(global.currentDeck) > 0
							{
								var currentInstance = global.currentDeck[| irandom(ds_list_size(global.currentDeck) - 1)]
								if (currentInstance != global.selectedCard)
								{
									ScrDiscardCard(currentInstance)
								}
							}
						}
					}
				}
				else if global.selectedCard.cardType == 7
				{
					//hermit
				}
				else if global.selectedCard.cardType == 5
				{
					//tower
					for (var i = 0; i < 3; i++)
					{
						if ds_list_size(global.currentDeck) > 0
						{
							var currentInstance = global.currentDeck[| irandom(ds_list_size(global.currentDeck) - 1)]
							if (currentInstance != global.selectedCard)
							{
								ScrDiscardCard(currentInstance)
							}
						}
					}
					for (var i = 0; i < 3; i++)
					{
						ScrDrawPlayer()
					}
				}
				else if global.selectedCard.cardType == 4
				{
					//raccoon
				}
				ScrDiscardCard(global.selectedCard)
			}
		}
		else if buttonPressed == 0
		{
			if !ScrFindCard(global.selectedCard.cardType, ObjCard, ObjOppCard, global.currentDeck, global.oppDeck)
			{	
				ScrDrawPlayer()
				if ds_list_find_value(global.currentDeck, ds_list_size(global.currentDeck) - 1).cardType == global.selectedCard.cardType 
				{
					with (ObjFish)
					{
						image_index = 3
						image_xscale = 1.2
						image_yscale = 1.2
						alarm[2] = 60	
					}
					global.yourTurn = true
				}
				else {global.yourTurn = false}
			}
			array_push(global.memCardHad, [global.selectedCard.cardType, 5])
			if !global.yourTurn
			{
				with (ObjFish)
				{
					image_index = 3
					image_xscale = 1.2
					image_yscale = 1.2
					alarm[2] = 60	
				}	
			}
		}
		global.selectedCard = noone
	}
	else 
	{	
		global.selectedCard = noone
		
		if target.object_index == ObjOppCard
		{
			with (target)
			{
				if flipped
				{
					flipped = false	
					sprite_index = SprBack
					image_index = 0
				}
				else
				{
					flipped = true
					sprite_index = SprCards
					image_index = cardType

				}
			}
		}
	}
}
else {global.selectedCard = noone}