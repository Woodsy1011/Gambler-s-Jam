menu = audio_create_sync_group(false);
audio_play_in_sync_group(menu, sndCrank_Up_That_Menu);
audio_sound_gain(sndCrank_Up_That_Menu, 0.2, 0);

menu_loop = audio_create_sync_group(false);
audio_play_in_sync_group(menu_loop, sndCrank_Up_That_Menu_Loop);
audio_sound_gain(sndCrank_Up_That_Menu_Loop, 0.2, 0);


RE = audio_create_sync_group(false);
audio_play_in_sync_group(RE, sndRampage_Eleven);
audio_sound_gain(sndRampage_Eleven, 0.2, 0);

RE_loop = audio_create_sync_group(false);
audio_play_in_sync_group(RE_loop, sndRampage_Eleven_Loop);
audio_sound_gain(sndRampage_Eleven_Loop, 0.2, 0);


SYH = audio_create_sync_group(false);
audio_play_in_sync_group(RE, snd_Spend_Your_Heart);
audio_sound_gain(snd_Spend_Your_Heart, 0.2, 0);

SYH_loop = audio_create_sync_group(false);
audio_play_in_sync_group(RE_loop, snd_Spend_Your_Heart_Loop);
audio_sound_gain(snd_Spend_Your_Heart_Loop, 0.2, 0);


AllIn = audio_create_sync_group(false);
audio_play_in_sync_group(RE, snd_All_In);
audio_sound_gain(snd_All_In, 0.2, 0);

AllIn_loop = audio_create_sync_group(false);
audio_play_in_sync_group(RE_loop, snd_All_In_Loop);
audio_sound_gain(snd_All_In_Loop, 0.2, 0);


CUTE = audio_create_sync_group(false);
audio_play_in_sync_group(RE, snd_Crabbed_Up_To_Eleven);
audio_sound_gain(snd_Crabbed_Up_To_Eleven, 0.2, 0);

CUTE_loop = audio_create_sync_group(false);
audio_play_in_sync_group(RE_loop, snd_Crabbed_Up_To_Eleven_Loop);
audio_sound_gain(snd_Crabbed_Up_To_Eleven_Loop, 0.2, 0);


if global.songvariant = 0{
if !looping{
	if global.playingmusic = false{ // Checks if music is playing
		songtimer = 2613;
	  audio_start_sync_group(menu); // Allows music to constantly play if in a level
	  global.playingmusic = true; // Prevents overlap
	}

	if global.playingmusic = true and songtimer >= 0{ // Clock for the song
		songtimer --;
	}
	if songtimer <= 5{ // When the song nears end, starts another underneath
		audio_start_sync_group(menu_loop); // Plays song underneath for almost seamless loop
		songtimerloop = 2613; // Resets song timer
		looping = true;
	}
	if songtimer <= 0{
		audio_stop_sync_group(menu); // Stops the other song
	}
}

if looping{
	if global.playingmusic = false{ // Checks if music is playing
		songtimerloop = 2613;
	  audio_start_sync_group(menu_loop); // Allows music to constantly play if in a level
	  global.playingmusic = true; // Prevents overlap
	}

	if global.playingmusic = true and songtimerloop >= 0{ // Clock for the song
		songtimerloop --;
	}
	if songtimerloop <= 5{ // When the song nears end, starts another underneath
		audio_start_sync_group(menu); // Plays song underneath for almost seamless loop
		songtimer = 2613; // Resets song timer
		looping = false;
	}
	if songtimerloop <= 0{
		audio_stop_sync_group(menu_loop); // Stops the other song
	}
}
}

if global.songvariant = 1{
if !looping{
	if global.playingmusic = false{ // Checks if music is playing
		songtimer = 2625;
	  audio_start_sync_group(RE); // Allows music to constantly play if in a level
	  global.playingmusic = true; // Prevents overlap
	}

	if global.playingmusic = true and songtimer >= 0{ // Clock for the song
		songtimer --;
	}
	if songtimer <= 5{ // When the song nears end, starts another underneath
		audio_start_sync_group(RE_loop); // Plays song underneath for almost seamless loop
		songtimerloop = 2625; // Resets song timer
		looping = true;
	}
	if songtimer <= 0{
		audio_stop_sync_group(RE); // Stops the other song
	}
}

if looping{
	if global.playingmusic = false{ // Checks if music is playing
		songtimerloop = 2625;
	  audio_start_sync_group(RE_loop); // Allows music to constantly play if in a level
	  global.playingmusic = true; // Prevents overlap
	}

	if global.playingmusic = true and songtimerloop >= 0{ // Clock for the song
		songtimerloop --;
	}
	if songtimerloop <= 5{ // When the song nears end, starts another underneath
		audio_start_sync_group(RE); // Plays song underneath for almost seamless loop
		songtimer = 2625; // Resets song timer
		looping = false;
	}
	if songtimerloop <= 0{
		audio_stop_sync_group(RE_loop); // Stops the other song
	}
}
}

if global.songvariant = 2{
if !looping{
	if global.playingmusic = false{ // Checks if music is playing
		songtimer = 3248;
	  audio_start_sync_group(SYH); // Allows music to constantly play if in a level
	  global.playingmusic = true; // Prevents overlap
	}

	if global.playingmusic = true and songtimer >= 0{ // Clock for the song
		songtimer --;
	}
	if songtimer <= 5{ // When the song nears end, starts another underneath
		audio_start_sync_group(SYH_loop); // Plays song underneath for almost seamless loop
		songtimerloop = 3248; // Resets song timer
		looping = true;
	}
	if songtimer <= 0{
		audio_stop_sync_group(SYH); // Stops the other song
	}
}

if looping{
	if global.playingmusic = false{ // Checks if music is playing
		songtimerloop = 3248;
	  audio_start_sync_group(SYH_loop); // Allows music to constantly play if in a level
	  global.playingmusic = true; // Prevents overlap
	}

	if global.playingmusic = true and songtimerloop >= 0{ // Clock for the song
		songtimerloop --;
	}
	if songtimerloop <= 5{ // When the song nears end, starts another underneath
		audio_start_sync_group(SYH); // Plays song underneath for almost seamless loop
		songtimer = 3248; // Resets song timer
		looping = false;
	}
	if songtimerloop <= 0{
		audio_stop_sync_group(SYH_loop); // Stops the other song
	}
}
}

if global.songvariant = 3{
if !looping{
	if global.playingmusic = false{ // Checks if music is playing
		songtimer = 2030;
	  audio_start_sync_group(AllIn); // Allows music to constantly play if in a level
	  global.playingmusic = true; // Prevents overlap
	}

	if global.playingmusic = true and songtimer >= 0{ // Clock for the song
		songtimer --;
	}
	if songtimer <= 5{ // When the song nears end, starts another underneath
		audio_start_sync_group(AllIn_loop); // Plays song underneath for almost seamless loop
		songtimerloop = 2030; // Resets song timer
		looping = true;
	}
	if songtimer <= 0{
		audio_stop_sync_group(AllIn); // Stops the other song
	}
}

if looping{
	if global.playingmusic = false{ // Checks if music is playing
		songtimerloop = 2030;
	  audio_start_sync_group(AllIn_loop); // Allows music to constantly play if in a level
	  global.playingmusic = true; // Prevents overlap
	}

	if global.playingmusic = true and songtimerloop >= 0{ // Clock for the song
		songtimerloop --;
	}
	if songtimerloop <= 5{ // When the song nears end, starts another underneath
		audio_start_sync_group(AllIn); // Plays song underneath for almost seamless loop
		songtimer = 2030; // Resets song timer
		looping = false;
	}
	if songtimerloop <= 0{
		audio_stop_sync_group(AllIn_loop); // Stops the other song
	}
}
}

if global.songvariant = 4{
if !looping{
	if global.playingmusic = false{ // Checks if music is playing
		songtimer = 4060;
	  audio_start_sync_group(CUTE); // Allows music to constantly play if in a level
	  global.playingmusic = true; // Prevents overlap
	}

	if global.playingmusic = true and songtimer >= 0{ // Clock for the song
		songtimer --;
	}
	if songtimer <= 5{ // When the song nears end, starts another underneath
		audio_start_sync_group(CUTE_loop); // Plays song underneath for almost seamless loop
		songtimerloop = 4060; // Resets song timer
		looping = true;
	}
	if songtimer <= 0{
		audio_stop_sync_group(CUTE); // Stops the other song
	}
}

if looping{
	if global.playingmusic = false{ // Checks if music is playing
		songtimerloop = 4060;
	  audio_start_sync_group(CUTE_loop); // Allows music to constantly play if in a level
	  global.playingmusic = true; // Prevents overlap
	}

	if global.playingmusic = true and songtimerloop >= 0{ // Clock for the song
		songtimerloop --;
	}
	if songtimerloop <= 5{ // When the song nears end, starts another underneath
		audio_start_sync_group(CUTE); // Plays song underneath for almost seamless loop
		songtimer = 4060; // Resets song timer
		looping = false;
	}
	if songtimerloop <= 0{
		audio_stop_sync_group(CUTE_loop); // Stops the other song
	}
}
}