if !instance_exists(oCrabHead) and create_win_menu = false
{
	create_win_menu = true
	instance_create_layer(x,y,"Managers", oWinMenu)
}