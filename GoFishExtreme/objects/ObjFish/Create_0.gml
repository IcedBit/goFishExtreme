targX = 480
targY = 96
x = targX
y = targY
time = 0

active = false

// this will go in init eventually
global.memCardHad = array_create(0)  //cards the fish knows you have
global.memCardNot = array_create(0) //cards the fish knows you don't have
// if code works mem items should only last 3 turns before forgeting, so the fish doesn't turn into AM