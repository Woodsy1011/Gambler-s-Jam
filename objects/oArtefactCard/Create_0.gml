depth = -100
symbol = instance_create_layer(x,y-19,"Managers", oArtefactSymbol)
symbol.depth = -101
artefactName = ""
artefactTier = 0
artefactType = 0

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
	if artefactName = "shootBullets"
	{
		symbol.image_index = 0
	}
	if artefactName = "bulletsExplode"
	{
		symbol.image_index = 1
	}
	if artefactName = "fireSword"
	{
		symbol.image_index = 2
	}
	if artefactName = "fireRange"
	{
		symbol.image_index = 3
	}
	if artefactName ="deflectBullets"
	{
		symbol.image_index = 4
	}
	if artefactName = "playerRoll"
	{
		symbol.image_index = 5
	}
	if artefactName = "rollBomb"
	{
		symbol.image_index = 6
	}
	if artefactName = "enemiesExplode"
	{
		symbol.image_index = 7
	}
	if artefactName = "chargeAttack"
	{
		symbol.image_index = 8
	}
	if artefactName = "secondWind"
	{
		symbol.image_index = 9
	}
	if artefactName = "cursedWind"
	{
		symbol.image_index = 10
	}
	if artefactName = "createHealth"
	{
		symbol.image_index = 11
	}
	if artefactName = "placeFlowers"
	{
		symbol.image_index = 12
	}
	if artefactName = "flowersFire"
	{
		symbol.image_index = 13
	}
}