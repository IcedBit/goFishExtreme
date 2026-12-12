randomise()

global.currentDeck = ds_list_create()
global.deck = array_create(0)
global.oppDeck = ds_list_create()
global.discard = array_create(0)
global.selectedCard = noone

global.yourTurn = true

global.playScore = 0
global.oppScore = 0

for (var i = 0; i < 16; i++)
{
	array_push(global.deck, i, i, i, i)
}
show_debug_message(string(global.deck))
global.deck = array_shuffle(global.deck)
show_debug_message(string(global.deck))

for (var i = 0; i < 64; i++)
{
	global.deck[i] = instance_create_layer(0, 0, "DrawCards", ObjDrawCards, {cardId: i, cardType: global.deck[i]})
}

window_enable_borderless_fullscreen(true)

display_reset(0, true)

repeat (7)
{
	ScrDrawOpp()
	ScrDrawPlayer()
}