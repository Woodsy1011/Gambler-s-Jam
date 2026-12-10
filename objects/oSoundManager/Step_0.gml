music = audio_create_sync_group(false);
audio_play_in_sync_group(music, sndCrank_Up_That_Menu);
audio_sound_gain(sndCrank_Up_That_Menu, 1, 0);

music_loop = audio_create_sync_group(false);
audio_play_in_sync_group(music_loop, sndCrank_Up_That_Menu_Loop);
audio_sound_gain(sndCrank_Up_That_Menu_Loop, 1, 0);

if !looping{
	if global.playingmusic = false{ // Checks if music is playing
		songtimer = 2620;
	  audio_start_sync_group(music); // Allows music to constantly play if in a level
	  global.playingmusic = true; // Prevents overlap
	}

	if global.playingmusic = true and songtimer >= 0{ // Clock for the song
		songtimer --;
	}
	if songtimer <= 5{ // When the song nears end, starts another underneath
		audio_start_sync_group(music); // Plays song underneath for almost seamless loop
		songtimerloop = 2620; // Resets song timer
		looping = true;
	}
	if songtimer <= 0{
		audio_stop_sync_group(music); // Stops the other song
	}
}

if looping{
	if global.playingmusic = false{ // Checks if music is playing
		songtimerloop = 2620;
	  audio_start_sync_group(music_loop); // Allows music to constantly play if in a level
	  global.playingmusic = true; // Prevents overlap
	}

	if global.playingmusic = true and songtimerloop >= 0{ // Clock for the song
		songtimerloop --;
	}
	if songtimerloop <= 5{ // When the song nears end, starts another underneath
		audio_start_sync_group(music); // Plays song underneath for almost seamless loop
		songtimer = 2620; // Resets song timer
		looping = false;
	}
	if songtimerloop <= 0{
		audio_stop_sync_group(music); // Stops the other song
	}
}