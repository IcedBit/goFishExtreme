targetY = 350 + cardId*2
image_angle += sign(0 - image_angle) * 6
y += (targetY - y) * 0.5
cardId = array_get_index(global.deck, id)
depth = -cardId