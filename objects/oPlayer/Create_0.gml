x_vel = 0;
y_vel = 0;
mask_index = sPlayerIdleChibiVersion

global.playerScore = 0

move_speed = 5;
move_acceleration = 0.6;
move_deceleration = 1.0;

attackDelay = 0
maxattackDelay = 20
hitstopOccured = false;

bulletSpeed = 8

playerHealth = 12
corruptHearts = 0
playerHealthMax = 12 - corruptHearts
invulnerable = false
invulnerableTimer = 0
invulnerableTimerMax = 40

damageFlashTimer = 0;
damageFlashTimerMax = 12;



//----------Artefacts----------

artefacts = {
    shootBullets : {					//an individual artefact upgrade
		name : "Shoot\nbullets",		//name of the struct as seen on cards
		name2 : "shootBullets",			//actual name of the struct
		iconIndex : 0,					//what frame of sArtefactSymbols to draw
        enabled : false,  				//whether this upgrade is enabled or not
        tier : 0,						//current tier. 0 is not enabled, then 1, 2, 3 and 4
        tierThresholds : [3, 5, 6, 8],	//minimum hearts per tier - 3-4, 5-6, 7-8, 9+
        bulletsToFire : [1, 2, 3, 5],	//value that changes based on tier - here, the amount of bullets fired
    },
    bulletsExplode : {
		name : "Bullets\nExplode",
		name2 : "bulletsExplode",
		iconIndex : 1,
        enabled : false,
        tier : 0,
        tierThresholds : [4, 5, 7, 9],
        explosionRadius : [0.8, 1, 1.2, 1.4],  //radius of explosions
    },
    fireSword : {
		name : "Fire Attack",	
		name2 : "fireSword",
		iconIndex : 2,
        enabled : false,
        tier : 0,
        tierThresholds : [1, 3, 5, 7],
        fireDamage : [0.2, 0.3, 0.4, 0.5],  //damage of fire from sword
    },
    fireRange : {
		name : "Fire Range",
		name2 : "fireRange",
		iconIndex : 3,
        enabled : false,
        tier : 0,
        tierThresholds : [1, 3, 6, 9],
        fireRange : [1, 1.3, 1.7, 2],  //range of fire sweep
    },
    deflectBullets : {
		name : "Deflect\nprojectiles",	
		name2 : "deflectBullets",
		iconIndex : 4,
        enabled : false,
        tier : 0,
        tierThresholds : [1, 3, 5, 7],
        bulletSpeed : [1, 1.5, 2, 3],  //multiply speed of bullets. maybe damage too ?
    },
    playerDash : {
		name : "Dash",
		name2 : "playerDash",
		iconIndex : 5,	
        enabled : false,
        tier : 0,
        tierThresholds : [1, 3, 5, 7],
        dashDistance : [1, 1.2, 1.5, 1.8],  //multiply distance of dash
    },
    dashBomb : {
		name : "Bomb rush",
		name2 : "dashBomb",
		iconIndex : 6,
        enabled : false,
        tier : 0,
        tierThresholds : [2, 4, 6, 8],
        bombChance : [25, 50, 75, 100],  //chance to create a bomb
    },
    enemiesExplode : {
		name : "Enemies\nExplode",
		name2 : "enemiesExplode",
		iconIndex : 7,	
        enabled : false,
        tier : 0,
        tierThresholds : [3, 5, 7, 9],
        explosionRadius : [1, 1.2, 1.5, 2],  //radius of explosions
    },
    chargeAttack : {
		name : "Charge\nAttack",
		name2 : "chargeAttack",
		iconIndex : 8,
        enabled : false,
        tier : 0,
        tierThresholds : [3, 5, 7, 9],
        chargeTime : [1, 0.8, 0.7, 0.6],  //time to charge
		//might need cooldown and damage changes too
    },
    secondWind : {
		name : "Second Wind",
		name2 : "secondWind",
		iconIndex : 9,	
        enabled : false,
        tier : 0,
        tierThresholds : [1, 3, 6, 9],
        heartsRestored : [6, 8, 10, 12],  //hearts restored
    },
    cursedWind : {
		name : "Cursed Wind",	
		name2 : "cursedWind",
		iconIndex : 10,
        enabled : false,
        tier : 0,
        tierThresholds : [4, 5, 7, 8],
        cursedRestored : [2, 3, 4, 5],  //cursed hearts restored
    },
    createHealth : {
		name : "Enemies\ndrop health",	
		name2 : "createHealth",
		iconIndex : 11,
        enabled : false,
        tier : 0,
        tierThresholds : [1, 3, 5, 6],
        enemiesToKill : [10, 8, 6, 4],  //enemies killed for health
    },
    placeFlowers : {
		name : "Place\nflowers",
		name2 : "placeFlowers",
		iconIndex : 12,	
        enabled : false,
        tier : 0,
        tierThresholds : [1, 3, 5, 8],  //pretend it scales (does nothing)
    },
    flowersFire : {
		name : "Fire\nflowers",
		name2 : "flowersFire",
		iconIndex : 13,	
        enabled : false,
        tier : 0,
        tierThresholds : [4, 6, 7, 8],
        fireDamage : [0.2, 0.3, 0.4, 0.5],  //damage of fire from flowers
    },
	multiSword : {
		name : "Multi Sword",
		name2 : "multiSword",
		iconIndex : 14,
        enabled : false,
        tier : 0,
        tierThresholds : [3, 5, 7, 9],
        swordNumber : [1, 2, 3, 4],  //number of extra swords
	}
}

//artefacts that are available from the start.
//these get removed once you've bought them, and new ones can
//enter rotation e.g. Second Wind gets replaced with Cursed Wind
available_artefacts = 	[artefacts.shootBullets, artefacts.fireSword, artefacts.deflectBullets, artefacts.playerDash,
						artefacts.enemiesExplode, artefacts.secondWind, artefacts.createHealth,
					 artefacts.multiSword];

//available_artefacts = 	[artefacts.shootBullets, artefacts.fireSword];


bulletsExplodeAdded = false;
bulletAngleOffset = 12;
usedSecondWind = false;
enemiesKilled = 0;

is_dashing = false;
dash_calculated = false;
dash_speed = 16;
time_dashing = 0;
dash_base_deceleration = 0.9;	//ideally ~1/50th the dash speed
dash_end_deceleration = 1.25;	//rarely used but should be higher
do_dash_effect = true;
prev_positions = [];	//holds previous player positions for dash effect

//----------Upgrades----------
move_speed_mult = 1
move_speed_number = 0

sword_damage_mult = 1
sword_damage_number = 0

sword_range_mult = 1
sword_range_number = 0

attack_speed_div = 1
attack_speed_number = 0

artefact_reroll = 0
artefact_reroll_number = 0

heal_hearts = 0
heal_hearts_number = 0


sword_count = 1;
swords = [instance_create_layer(x, y, "Player", oSword)];
swords[0].sword_id = 1;

enum states {
	normal,
	in_shop,
	in_upgrades,
}

player_state = states.normal;

//shader definition
_uniColour = shader_get_uniform(shdColourReplace, "u_replaceColour");