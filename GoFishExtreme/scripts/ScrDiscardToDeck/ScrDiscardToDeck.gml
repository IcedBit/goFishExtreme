function ScrDiscardToDeck(){
	for (var i = 0; i < array_length(global.discard); i++)
	{
		var currentInstance = global.discard[i]
		currentInstance.cardId = array_length(global.deck)
		array_push(global.deck, currentInstance)
		currentInstance.targetX = 40
		currentInstance.targetY = 50 + currentInstance.cardId * 2
		currentInstance.depth = -currentInstance.cardId
		show_debug_message(currentInstance.targetY)
	}
	//array_foreach(global.deck, function(v, i)
	//{
	//	show_debug_message("{0}: {1}", i, v)
	//})
	//show_debug_message(array_length(global.deck))
	global.discard = []
}