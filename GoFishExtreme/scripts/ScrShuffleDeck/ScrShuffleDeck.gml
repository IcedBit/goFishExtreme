function ScrShuffleDeck(){
	array_shuffle_ext(global.deck)
	for (var i = 0; i < array_length(global.deck); i++)
	{
		var currentInstance = global.deck[i]
		currentInstance.image_angle = choose(-6, 6)*irandom(18)
	}
}