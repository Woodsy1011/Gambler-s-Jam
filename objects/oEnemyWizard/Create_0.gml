event_inherited()
enemyPathVariables()
//How close the player needs to be to stop walking
attack_dis = 20
//How close the player needs to be to start shooting fire balls
attackDistance = 300

//Fire ball 1
fireBall_1 = instance_create_layer(x,y,"Enemies", oEnemyFireBall)
fireBall_1.creator = id
//Setting how offset they are when rotating around wizard
fireBall_1.position_offset = 0

//Fire ball 2
fireBall_2 = instance_create_layer(x,y,"Enemies", oEnemyFireBall)
fireBall_2.creator = id
fireBall_2.position_offset = 360

//Fire ball 3
fireBall_3 = instance_create_layer(x,y,"Enemies", oEnemyFireBall)
fireBall_3.creator = id
fireBall_3.position_offset = 720

startTimer = false

invulnerable = false
invulnerableTimer = 0
invulnerableTimerMax = 10

//Timer for the fire rotating
fireBallTimer = 0
//Timer for when the fire ball should be released
releaseFireTimer = 0

x_vel = 0;
y_vel = 0;

attackStart = false