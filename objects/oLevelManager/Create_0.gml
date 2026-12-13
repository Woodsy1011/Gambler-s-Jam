///@desc spawn important stuff
instance_create_layer(0, 0, "Managers", oCameraManager);
instance_create_layer(0, 0, "Managers", oGUIManager);
instance_create_layer(0, 0, "Managers", oLightManager);
instance_create_layer(0, 0, "Managers", oHitstopManager);
instance_create_layer(0, 0, "Managers", oPauseMenu);
instance_create_layer(0, 0, "Managers", oEnemyGrid);
instance_create_layer(0,0,"Managers", oParticleManager);

if (!instance_exists(oRoomLoadManager)) {
	instance_create_layer(0, 0, "Managers", oRoomLoadManager);
}