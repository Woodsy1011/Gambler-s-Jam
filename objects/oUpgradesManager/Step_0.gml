if selected = max_selection and createButton = false
{
	createButton = true
	button_confirm = instance_create_layer((game_width-120)/2 ,game_height/2 + 200,"Managers", oButtonUpgrades)
	button_confirm.image_xscale = 17
	button_confirm.image_yscale = 3
}

if selected < max_selection
{
	createButton = false
	instance_destroy(button_confirm)
}