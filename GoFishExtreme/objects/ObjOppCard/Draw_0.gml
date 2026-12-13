draw_sprite_ext(sprite_index, image_index, x + offset*dcos(angle), y + offset*dsin(angle), image_xscale, image_yscale, image_angle, image_blend, image_alpha)
if global.cardTakes > 0
{
	gpu_set_blendmode(bm_add)
	draw_sprite_ext(sprite_index, image_index, x + offset*dcos(angle), y + offset*dsin(angle), image_xscale*1.1, image_yscale*1.1, image_angle, c_yellow, (sin(time*0.1) + 1) * 0.5)
	gpu_set_blendmode(bm_normal)
}