x_vel = 0;
y_vel = 0;

playerScore = 0

move_speed = 6.5;
diag = 1;
move_acceleration = 0.6;
move_deceleration = 1.0;

attackDelay = 0
maxattackDelay = 10

bulletSpeed = 8

playerHealth = 12
invulnerable = false
invulnerableTimer = 0
invulnerableTimerMax = 40

sword = instance_create_layer(x, y, "Player", oSword);

enum states {
	normal,
	in_shop,
}

player_state = states.normal;