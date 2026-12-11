depth = -100
symbol = instance_create_layer(x,y,"Managers", oArtefactSymbol)
symbol.depth = -101

asignTier = function()
{
	if artefactTier = 1
	{
		image_index = 3
	}
	if artefactTier = 2
	{
		image_index = 2
	}
	if artefactTier = 3
	{
		image_index = 1
	}
	if artefactTier = 4
	{
		image_index = 0
	}
}

asignSymbol = function()
{
	if artefactType = "shootBullets"
	{
		symbol.image_index = 0
	}
	if artefactType = "bulletsExplode"
	{
		symbol.image_index = 1
	}
	if artefactType = "fireSword"
	{
		symbol.image_index = 2
	}
	if artefactType = "fireRange"
	{
		symbol.image_index = 3
	}
	if artefactType ="deflectBullets"
	{
		symbol.image_index = 4
	}
	if artefactType = "playerRoll"
	{
		symbol.image_index = 5
	}
	if artefactType = "rollBomb"
	{
		symbol.image_index = 6
	}
	if artefactType = "enemiesExplode"
	{
		symbol.image_index = 7
	}
	if artefactType = "chargeAttack"
	{
		symbol.image_index = 8
	}
	if artefactType = "secondWind"
	{
		symbol.image_index = 9
	}
	if artefactType = "cursedWind"
	{
		symbol.image_index = 10
	}
	if artefactType = "createHealth"
	{
		symbol.image_index = 11
	}
	if artefactType = "placeFlowers"
	{
		symbol.image_index = 12
	}
	if artefactType = "flowersFire"
	{
		symbol.image_index = 13
	}
}