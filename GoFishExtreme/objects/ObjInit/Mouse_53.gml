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
		if (instance_exists(global.currentDeck[| targetId]) && target == global.selectedCard) || global.cardTakes > 0
		{
			global.selectedCard = noone
		}
		else
		{
			global.selectedCard = target.id
			ObjCardTexts.image_index = global.selectedCard.cardType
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
					//rubic cube (unused)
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
									ScrDiscardCard(currentInstance, global.currentDeck)
								}
							}
						}
					}
				}
				else if global.selectedCard.cardType == 7
				{
					//hermit
					for (var j = 0; j < 3; j++)
					{
						var targets = ds_list_create()
						for (var i = 0; i < ds_list_size(global.oppDeck); i++)
						{
							var currentInstance = global.oppDeck[| i]
							if (instance_exists(currentInstance) && !currentInstance.flipped)
							{
								ds_list_add(targets, currentInstance)
							}
						}
						if ds_list_size(targets) > 0
						{
							var currentInstance = targets[| irandom(ds_list_size(targets) - 1)]
							ScrFlipCard(currentInstance, true)
						}
						ds_list_destroy(targets)
					}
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
								ScrDiscardCard(currentInstance, global.currentDeck)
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
					if ds_list_size(global.oppDeck) > 0
					{
						global.cardTakes += 1
					}
					
				}
				else if global.selectedCard.cardType == 13
				{
					//gun
					for (var i = 0; i < 2; i++)
					{
						if ds_list_size(global.oppDeck) > 0
						{
							ScrDiscardCard(global.oppDeck[| irandom(ds_list_size(global.oppDeck) - 1)], global.oppDeck)
						}
					}
				}
				else if global.selectedCard.cardType == 8
				{
					//credit card
					for (var i = 0; i < 2; i++)
					{
						ScrDrawPlayer()
					}
					
				}
				ScrDiscardCard(global.selectedCard, global.currentDeck)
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
					audio_play_sound(SndYay, 10, false)
					global.yourTurn = true
				}
				else
				{
					audio_play_sound(SndBoo, 10, false)
					global.yourTurn = false
					ScrDiscardToDeck()
					for (var i = 0; i < array_length(global.cardFlipDecay); i++)
					{
						global.cardFlipDecay[i][1]--
						if global.cardFlipDecay[i][1] <= 0
						{
							ScrFlipCard(global.cardFlipDecay[i][0], false)
							array_delete(global.cardFlipDecay, i, 1)
							i--
						}
					}
					show_debug_message(string(global.cardFlipDecay))
				}
			}
			else
			{
				with (ObjFish)
				{
					image_index = 3
					image_xscale = 1.2
					image_yscale = 1.2
					alarm[2] = 60	
				}
				audio_play_sound(SndYay, 10, false)
			}
			array_push(global.memCardHad, [global.selectedCard.cardType, 5])
		}
		global.selectedCard = noone
	}
	else 
	{	
		if target.object_index == ObjOppCard && global.cardTakes > 0
		{
			var card = instance_create_layer(target.x, target.y, "Instances", ObjCard, {cardType: target.cardType})
			ds_list_add(global.currentDeck, card)
			instance_destroy(target)
			ds_list_delete(global.oppDeck, ds_list_find_index(global.oppDeck, target))
			global.cardTakes -= 1
		}
		else
		{
			global.selectedCard = noone
		}
	}
}
else {global.selectedCard = noone}