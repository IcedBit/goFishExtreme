image_index = cardType
tarX = 896 - abs((cardId - 1) % 3) * 32

if cardId > 0 {tarY = 480 - cardId * 16}
else {tarY = 60 - cardId * 16}
alarm[0] = 1