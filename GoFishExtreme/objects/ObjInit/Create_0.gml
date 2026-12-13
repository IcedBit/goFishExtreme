randomise()

global.currentDeck = ds_list_create()
global.deck = array_create(0)
global.oppDeck = ds_list_create()
global.discard = array_create(0)
global.selectedCard = noone

global.cardTakes = 0
global.cardFlipDecay = []

global.yourTurn = true

global.playScore = 0
global.oppScore = 0

global.won = false
global.winner = 0

audio_stop_sound(global.music)
global.music = audio_play_sound(SndMain, 10, true)

for (var i = 0; i < 20; i++)
{
	array_push(global.deck, i, i, i, i)
}
show_debug_message(string(global.deck))
global.deck = array_shuffle(global.deck)
show_debug_message(string(global.deck))

for (var i = 0; i < 80; i++)
{
	global.deck[i] = instance_create_layer(0, 0, "DrawCards", ObjDrawCards, {cardId: i, cardType: global.deck[i]})
}

window_enable_borderless_fullscreen(true)

repeat (7)
{
	ScrDrawOpp()
	ScrDrawPlayer()
}