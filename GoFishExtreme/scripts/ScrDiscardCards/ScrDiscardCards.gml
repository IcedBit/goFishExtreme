function ScrDiscardCard(card, deck){
	if ds_list_find_index(deck, card.id) != -1
	{
		var currentInstance = instance_create_layer(card.x, card.y, "Discards", ObjDiscards, {cardType: card.cardType, cardId: array_length(global.discard)})
		array_push(global.discard, currentInstance)
		if global.selectedCard == card
		{
			global.selectedCard = noone
		}
		ds_list_delete(deck, ds_list_find_index(deck, card.id))
		instance_destroy(card)
	}
}