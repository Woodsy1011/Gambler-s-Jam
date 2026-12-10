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



//----------Power Ups----------

upgrades = {
    powerFireBullets : {                //an individual upgrade
        enabled : false,                //whether this upgrade is enabled or not
        tier : 0,                       //current tier. 0 is not enabled, then 1, 2, 3 and 4
        tierThresholds : [3, 5, 7, 9],  //hearts corresponding to tiers - 3-5, 6-7, 8-9, 10+
        tierValues : [1, 2, 3, 5],      //value that changes based on tier - here, the amount of bullets fired
    },
    powerBulletsExplode : {
        enabled : false,
        tier : 0,
        tierThresholds : [4, 5, 7, 9],
        tierValues : [1, 1.2, 1.5, 2],  //radius of explosions
    },
    powerFireSword : {
        enabled : false,
        tier : 0,
        tierThresholds : [1, 3, 6, 9],
        tierValues : [0.2, 0.3, 0.4, 0.5],  //damage of fire from sword
    },
    powerIncreasedFire : {
        enabled : false,
        tier : 0,
        tierThresholds : [1, 3, 6, 9],
        tierValues : [1, 1.4, 2, 3],  //range of fire sweep
    },
    powerDeflectBullets : {
        enabled : false,
        tier : 0,
        tierThresholds : [1, 4, 7, 9],
        tierValues : [1, 1.5, 2, 3],  //multiply speed of bullets. maybe damage too ?
    },
    powerPlayerRoll : {
        enabled : false,
        tier : 0,
        tierThresholds : [1, 3, 5, 7],
        tierValues : [1, 1.5, 2, 3],  //multiply distance of roll
    },
    powerRollBomb : {
        enabled : false,
        tier : 0,
        tierThresholds : [4, 6, 7, 9],
        tierValues : [1, 2, 3, 4],  //number of bombs
    },
    powerEnemiesExplode : {
        enabled : false,
        tier : 0,
        tierThresholds : [3, 5, 7, 9],
        tierValues : [1, 1.2, 1.5, 2],  //radius of explosions
    },
    powerChargeAttack : {
        enabled : false,
        tier : 0,
        tierThresholds : [3, 5, 7, 8],
        tierValues : [1, 0.8, 0.7, 0.6],  //time to charge
    },
    powerSecondWind : {
        enabled : false,
        tier : 0,
        tierThresholds : [1, 3, 6, 9],
        tierValues : [6, 8, 10, 12],  //hearts restored
    },
    powerCursedWind : {
        enabled : false,
        tier : 0,
        tierThresholds : [4, 6, 8, 10],
        tierValues : [2, 4, 6, 8],  //cursed hearts restored
    },
    powerCreateHealth : {
        enabled : false,
        tier : 0,
        tierThresholds : [1, 3, 5, 6],
        tierValues : [10, 8, 6, 4],  //enemies killed for health
    },
    powerPlaceFlowers : {
        enabled : false,
        tier : 0,
        tierThresholds : [1, 3, 5, 8],  //pretend it scaled (does nothing)
        tierValues : [1, 1, 1, 1],      //doesn't actually do anything
    },
    powerFlowersFire : {
        enabled : false,
        tier : 0,
        tierThresholds : [1, 3, 5, 8],
        tierValues : [0.2, 0.3, 0.4, 0.5],  //damage of fire from flowers
    },
}


usedLife = false
enemiesKilled = 0

sword = instance_create_layer(x, y, "Player", oSword);

enum states {
	normal,
	in_shop,
}

player_state = states.normal;

//shader definition
_uniColour = shader_get_uniform(shdColourReplace, "u_replaceColour");