function ScrFlipCard(card, value){
	if instance_exists(card)
	{
		with (card) {
			if value
			{
				flipped = true
				sprite_index = SprCards
				image_index = cardType
				array_push(global.cardFlipDecay, [card, 3])
			}
			else
			{
				flipped = false	
				sprite_index = SprBack
				image_index = 0
			}
		}
	}
}