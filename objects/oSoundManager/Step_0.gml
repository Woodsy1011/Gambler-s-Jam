menu = audio_create_sync_group(false);
audio_play_in_sync_group(menu, sndCrank_Up_That_Menu);
audio_sound_gain(sndCrank_Up_That_Menu, 0.4, 0);

menu_loop = audio_create_sync_group(false);
audio_play_in_sync_group(menu_loop, sndCrank_Up_That_Menu_Loop);
audio_sound_gain(sndCrank_Up_That_Menu_Loop, 0.4, 0);

RE = audio_create_sync_group(false);
audio_play_in_sync_group(RE, sndRampage_Eleven);
audio_sound_gain(sndRampage_Eleven, 0.4, 0);

RE_loop = audio_create_sync_group(false);
audio_play_in_sync_group(RE_loop, sndRampage_Eleven_Loop);
audio_sound_gain(sndRampage_Eleven_Loop, 0.4, 0);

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
		audio_start_sync_group(menu); // Plays song underneath for almost seamless loop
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
		audio_stop_sync_group(menu); // Stops the other song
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