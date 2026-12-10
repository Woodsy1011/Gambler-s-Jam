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
invulnerable = false
invulnerableTimer = 0
invulnerableTimerMax = 40

damageFlashTimer = 0;
damageFlashTimerMax = 12;

//-----Power Ups-----
powerFireBullets = false
powerBulletsExplode = false

powerFireSword = false
powerIncreasedFire = false

powerDeflectBullets = false

powerPlayerRoll = false
powerRollBomb = false

powerEnemiesExplode = true

powerChargeAttack = false

powerSecondWind = false
powerSecondHeal = false

powerCreateHealth10 = false
powerCreateHealth5 = false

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