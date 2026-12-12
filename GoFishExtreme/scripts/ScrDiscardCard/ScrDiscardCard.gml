function ScrDiscardCard(card){
	if ds_list_find_index(global.currentDeck, card.id) != -1
	{
		var currentInstance = instance_create_layer(global.selectedCard.x, global.selectedCard.y, "Discards", ObjDiscards, {cardType: card.cardType, cardId: array_length(global.discard)})
		array_push(global.discard, currentInstance)
		if global.selectedCard == card
		{
			global.selectedCard = noone
		}
		ds_list_delete(global.currentDeck, ds_list_find_index(global.currentDeck, card.id))
		instance_destroy(card)
	}
}