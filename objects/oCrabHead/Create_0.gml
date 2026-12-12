event_inherited();

//----------Left Arm----------
instance_create_layer(x - 112,y + 16,"Enemies", oCrabLeftPincer)
instance_create_layer(x - 80,y,"Enemies", oCrabLeftPincerArm)

//----------Right Arm----------
instance_create_layer(x + 112,y + 16,"Enemies", oCrabRightPincer)
instance_create_layer(x + 80,y,"Enemies", oCrabRightPincerArm)


//----------Body----------
instance_create_layer(x,y - 48,"Enemies", oCrabBody)

//----------Left Legs----------
instance_create_layer(x - 80,y - 16,"Enemies", oCrabLeftLegFront)
instance_create_layer(x - 96,y - 48,"Enemies", oCrabLeftLegMiddle)
instance_create_layer(x - 80,y - 64,"Enemies", oCrabLeftLegBack)

//----------Right Legs----------
instance_create_layer(x + 80,y - 16,"Enemies", oCrabRightLegFront)
instance_create_layer(x + 96,y - 48,"Enemies", oCrabRightLegMiddle)
instance_create_layer(x + 80,y - 64,"Enemies", oCrabRightLegBack)