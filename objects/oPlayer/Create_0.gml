x_vel = 0;
y_vel = 0;
mask_index = sPlayerIdleChibiVersion

playerScore = 0

move_speed = 6.5;
move_acceleration = 0.6;
move_deceleration = 1.0;

attackDelay = 0
maxattackDelay = 10

bulletSpeed = 8

playerHealth = 12
corruptHearts = 0
playerHealthMax = 12
invulnerable = false
invulnerableTimer = 0
invulnerableTimerMax = 40

damageFlashTimer = 0;
damageFlashTimerMax = 12;

//-----Power Ups-----

powerFireBullets = false
//Number of bullets
pFBTiers = [1, 2, 3, 5]
pFBTierThresholds = [3, 6, 8, 11]

powerBulletsExplode = false
//Radius of explosions
pBETiers = [1, 1.2, 1.5, 2]
pFBTierThresholds = [3, 5, 7, 11]

powerFireSword = false
//Damage of fire
pFSTiers = [1, 2, 3, 4]

powerIncreasedFire = false
//Range of fire
pIFTiers = [1, 2, 3, 4]

powerDeflectBullets = false
//Speed of deflected bullets
pDBTiers = [1, 2, 3, 4]

powerPlayerRoll = false
//Distance of roll
pPRTiers = [1, 2, 3, 4]

powerRollBomb = false
//Number of bombs
pRBTiers = [1, 2, 3, 4]

powerEnemiesExplode = false
//Radius of explosions
pEETiers = [1, 2, 3, 4]

powerChargeAttack = false
//Time to charge
pCATiers = [1, 2, 3, 4]

powerSecondWind = true
powerSecondHeal = false
usedLife = false

powerCreateHealth10 = false
powerCreateHealth5 = false
enemiesKilled = 0

powerPlaceFlowers = false
powerFlowersFire = false

sword = instance_create_layer(x, y, "Player", oSword);

enum states {
	normal,
	in_shop,
}

player_state = states.normal;

//shader definition
_uniColour = shader_get_uniform(shdColourReplace, "u_replaceColour");