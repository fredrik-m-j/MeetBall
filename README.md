# Game
Ball & bat type of game written in assembly for Amiga.

# Download
https://github.com/fredrik-m-j/MeetBall/releases

# Requirements
A PAL Amiga (sorry, no NTSC) with at least:
* 68000 CPU **
* 512 KB Chip (+ 512 KB slow RAM)
* Kick 1.3
* For 3 or 4 players using joystick - a parallel port adapter, but keyboard can also be used.

If you have a stock Amiga 500 without extra RAM - download MeetBallNOMUSIC.adf.
It *might* work with kick 1.2 (untested)

If you have a harddrive then extract the contents of the lha file wherever you want and double-click the MeetBall icon.

** Not tested with 040 or higher. For real hardware tests I have been limited to an A1200 with a ACA 1233n 030 card + 4-player adapter like this one: https://amigastore.eu/en/41-4-players-adapter-for-amiga.html.

# VS Code Extensions used
* Amiga Assembly for build, run and debug: https://marketplace.visualstudio.com/items?itemName=prb28.amiga-assembly
* Launch Configs for starting WinUAE Debug/Run with keyboard shortcuts (exposes items in launch.json): https://marketplace.visualstudio.com/items?itemName=ArturoDent.launch-config
* 68k Counter for optimizing: https://marketplace.visualstudio.com/items?itemName=gigabates.68kcounter
* GitHub Pull Requests and Issues + gitignore
* Hex Editor

# Other tools used
* Music & sfx: Protracker 2.3D, Audacity 3.x, CuBase LE AI Elements, SSRC and SFXR.
* Graphics: PPaint 7.1, PicCon 2.50.
* Compression: PRO-PACK 2.08.
* exe2adf: http://www.exe2adf.com
* Amiga sprite editor: https://amigafonteditor.ozzyboshi.com/index_sprite.html
* In 2026, M68k Lint: https://github.com/grahambates/m68k-tools/tree/main/packages/m68k-lint

## Credits

* Source structure, was largely based on Amiga Game Dev series heavily revised from there:
        Graeme Cowie (Mcgeezer)
	https://mcgeezer.itch.io
	https://www.amigagamedev.com
* Keyboard interrupt: 
	? - posted by Graeme Cowie (Mcgeezer)
	https://eab.abime.net/showpost.php?p=1411387&postcount=8
* PRINCE-PHAZE101 & RANDY-RAMJAM: 
        STREAMS AND TUTORIALS FROM THE BOOK BY RANDY.
        Some system routines + JOY0 & JOY1 reading is based on RamJam assembly course by Prince of Phaze101: 
	https://princephaze101.wordpress.com
	https://www.youtube.com/playlist?list=PL-i3KPjyWoghwa9ZNAfiKQ-1HGToHn9EJ
        Fabio Ciucci
	http://corsodiassembler.ramjam.it/index_en.htm
* PHOTON-SCOOPEX: 
        (RNDW), exec_lib.i with CALLEXEC macro, ASMSKOOL + AMIGA HARDWARE PROGRAMMING SERIES.
        https://eab.abime.net/showpost.php?p=679652&postcount=6
        http://coppershade.org
        http://coppershade.org/file/CBM-includes-1991.zip
* ROB NOTHERN COMPUTING:
        PRO-PACK
        http://aminet.net/package/util/pack/RNC_ProPack
* DAN SALVATO:
        Efficient use of stacks
        https://youtu.be/lHQkpYhN0yU?t=15097
* FRANK WILLE: 
        MUSIC PLAYER (PTPLAYER).
* HANS WESTMAN: 
        Gameover/highscore music "Ballad" produced circa 1988-1989.
* HIGHPUFF & LUDIS LANGENS: 
        NUMBER CONVERSION (BINARY2DECIMAL).
        https://www.ikod.se/binary2decimal/
* TOM HANDLEY & TOM KROENER: 
        (PARIO) & (CHECKPRT) FOR PARALLEL PORT TESTING.
        PARIO v1.5
        Author:	Tom Handley (thandley at nesbbx.rain.com)
        http://aminet.net/package/docs/hard/pario15
        CheckPrt v1.1
        Author:	kroener at cs.uni-sb.de (Tom Kroener)
        http://aminet.net/package/text/print/CheckPrt
* Parallel port reading: 
        Original source used as a base is from Amiga Mail Volume II
        http://amigadev.elowar.com/read/ADCD_2.1/AmigaMail_Vol2_guide/node01FF.html
        http://amigadev.elowar.com/read/ADCD_2.1/Hardware_Manual_guide/node012E.html#line34
* DNS/WildCop
        Font for the OSDM Oldskool Demomaker (Testaware).
        http://roysac.com/osdm/
        https://www.flickr.com/photos/cumbrowski/3910753171/in/album-72157611369269727/
* XYEZAWR: 
        GFX: Adapted from ANIMATED ORB. (EFFECTS PACK)
        https://xyezawr.itch.io/free-pixel-effects-pack-14-mini-magick-shoots-4
* PAVEL KUTEJNIKOV:
        GFX: based on "Explosion".
        https://opengameart.org/content/explosion-11
* DRPETTER:
        SFX: (SFXR).
        https://www.drpetter.se/project_sfxr.html
* THE HOOLIGAN/DCS:
        Additional sfx.
        http://aminet.net/package/mus/misc/AHXsamples
* DJH0FFMAN:
        Wav2Amiga conversion tool.
        X shifts + cookie-cut minterm lookup: 
        Inspiration from djh0ffman - Knightmare and Twitch streams
        https://github.com/djh0ffman/KnightmareAmiga
        https://www.twitch.tv/djh0ffman
* NAOKI SHIBATA:
        SSRC High Quality Audio Sampling Rate Converter. Sample dithering/noise reduction.
        http://shibatch.sourceforge.net/
* CHUCKY: 
        RECAPPING MY A1200.
* Collision checking using bounding boxes: 
        John Girvin (nivrig)
        https://nivrig.com
	https://gist.github.com/johngirvin/75da8854aa91052e08956e9e558f2dca
* GUY C-J SANDVIK: 
        Shopkeep gfx inspired by his work.
* ?:
        Background gfx solar eclipse based on image
        https://pxhere.com/en/photo/91757

* OTHERS: 
        ALL PEOPLE SPREADING KNOWLEDGE ABOUT AMIGA HW & SW.
