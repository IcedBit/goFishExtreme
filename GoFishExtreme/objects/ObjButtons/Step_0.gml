if global.selectedCard == noone || !global.yourTurn
{
	vis = false
	x = -999
	y = -999
}
else
{
	var car = global.selectedCard.cardType
	if car == 4 || car == 7 || car == 5 || car == 6 || car == 13 || car == 8 || buttonId != 2
	{
		if !vis
		{
			vis = true
			x = global.selectedCard.x
			y = global.selectedCard.y
		}
		y -= (y - (global.selectedCard.y - 150)) * 0.1
		x -= (x - (global.selectedCard.x - 150 * (buttonId - 1))) * 0.2
	}
	else
	{
		vis = false
		x = -999
		y = -999
	}
}