x += (targetX - x) * 0.2
y += (targetY - y) * 0.2
image_angle += angle_difference(targetRot, image_angle) * 0.2

if (array_contains(global.deck, id) && abs(x - targetX) < 5 && abs(y - targetY) < 5)
{
	var currentInstance = instance_create_layer(targetX, targetY, "DrawCards", ObjDrawCards, {cardType: cardType, cardId: cardId})
	global.deck[cardId] = currentInstance
	instance_destroy()
}