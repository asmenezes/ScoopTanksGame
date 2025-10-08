package;

import haxe.io.Bytes;
import haxe.io.Path;
import lime.utils.AssetBundle;
import lime.utils.AssetLibrary;
import lime.utils.AssetManifest;
import lime.utils.Assets;

#if sys
import sys.FileSystem;
#end

#if disable_preloader_assets
@:dox(hide) class ManifestResources {
	public static var preloadLibraries:Array<Dynamic>;
	public static var preloadLibraryNames:Array<String>;
	public static var rootPath:String;

	public static function init (config:Dynamic):Void {
		preloadLibraries = new Array ();
		preloadLibraryNames = new Array ();
	}
}
#else
@:access(lime.utils.Assets)


@:keep @:dox(hide) class ManifestResources {


	public static var preloadLibraries:Array<AssetLibrary>;
	public static var preloadLibraryNames:Array<String>;
	public static var rootPath:String;


	public static function init (config:Dynamic):Void {

		preloadLibraries = new Array ();
		preloadLibraryNames = new Array ();

		rootPath = null;

		if (config != null && Reflect.hasField (config, "rootPath")) {

			rootPath = Reflect.field (config, "rootPath");

			if(!StringTools.endsWith (rootPath, "/")) {

				rootPath += "/";

			}

		}

		if (rootPath == null) {

			#if (ios || tvos || webassembly)
			rootPath = "assets/";
			#elseif android
			rootPath = "";
			#elseif (console || sys)
			rootPath = lime.system.System.applicationDirectory;
			#else
			rootPath = "./";
			#end

		}

		#if (openfl && !flash && !display)
		openfl.text.Font.registerFont (__ASSET__OPENFL__flixel_fonts_nokiafc22_ttf);
		openfl.text.Font.registerFont (__ASSET__OPENFL__flixel_fonts_monsterrat_ttf);
		
		#end

		var data, manifest, library, bundle;

		data = '{"name":null,"assets":"aoy4:pathy31:assets%2Fdata%2Fmap_Barrels.csvy4:sizei924y4:typey4:TEXTy2:idR1y7:preloadtgoR0y24:assets%2Fdata%2Fmap.jsonR2i7474R3R4R5R7R6tgoR0y28:assets%2Fdata%2FTileSet.jsonR2i308R3R4R5R8R6tgoR0y23:assets%2Fdata%2Fmap.csvR2i1098R3R4R5R9R6tgoR0y23:assets%2Fdata%2Fmap.tmxR2i3954R3R4R5R10R6tgoR0y30:assets%2Fdata%2Fmap_Blocks.csvR2i924R3R4R5R11R6tgoR0y32:assets%2Fdata%2FStateMachine.svgR2i4994R3R4R5R12R6tgoR2i594719R3y5:MUSICR5y32:assets%2Fmusic%2FFarty-McSty.mp3y9:pathGroupaR14y32:assets%2Fmusic%2FFarty-McSty.ogghR6tgoR2i325403R3y5:SOUNDR5R16R15aR14R16hgoR0y36:assets%2Fmusic%2Fmusic-goes-here.txtR2i41R3R4R5R18R6tgoR2i789420R3R13R5y37:assets%2Fmusic%2FAnalog-Nostalgia.mp3R15aR19y37:assets%2Fmusic%2FAnalog-Nostalgia.ogghR6tgoR2i437619R3R17R5R20R15aR19R20hgoR0y24:assets%2Fsounds%2FselectR2i12058R3y6:BINARYR5R21R6tgoR0y36:assets%2Fsounds%2Fsounds-go-here.txtR2i27R3R4R5R23R6tgoR0y23:assets%2Fsounds%2FshootR2i33254R3R4R5R24R6tgoR0y24:assets%2Fsounds%2FpickupR2i40736R3R4R5R25R6tgoR0y31:assets%2Fimages%2FTileSheet.pngR2i40531R3y5:IMAGER5R26R6tgoR0y36:assets%2Fimages%2Ftank_darkLarge.pngR2i15620R3R27R5R28R6tgoR0y37:assets%2Fimages%2FexplosionSmoke5.pngR2i16647R3R27R5R29R6tgoR0y33:assets%2Fimages%2FBarrelSheet.pngR2i13363R3R27R5R30R6tgoR0y32:assets%2Fimages%2FBlockSheet.pngR2i26702R3R27R5R31R6tgoR0y32:assets%2Fimages%2Ftank_green.pngR2i15118R3R27R5R32R6tgoR2i8220R3R13R5y26:flixel%2Fsounds%2Fbeep.mp3R15aR33y26:flixel%2Fsounds%2Fbeep.ogghR6tgoR2i39706R3R13R5y28:flixel%2Fsounds%2Fflixel.mp3R15aR35y28:flixel%2Fsounds%2Fflixel.ogghR6tgoR2i33629R3R17R5R36R15aR35R36hgoR2i6840R3R17R5R34R15aR33R34hgoR2i15744R3y4:FONTy9:classNamey35:__ASSET__flixel_fonts_nokiafc22_ttfR5y30:flixel%2Ffonts%2Fnokiafc22.ttfR6tgoR2i29724R3R37R38y36:__ASSET__flixel_fonts_monsterrat_ttfR5y31:flixel%2Ffonts%2Fmonsterrat.ttfR6tgoR0y33:flixel%2Fimages%2Fui%2Fbutton.pngR2i222R3R27R5R43R6tgoR0y36:flixel%2Fimages%2Flogo%2Fdefault.pngR2i484R3R27R5R44R6tgoR0y43:flixel%2Fimages%2Ftransitions%2Fdiamond.pngR2i236R3R27R5R45R6tgoR0y53:flixel%2Fimages%2Ftransitions%2Fdiagonal_gradient.pngR2i730R3R27R5R46R6tgoR0y42:flixel%2Fimages%2Ftransitions%2Fsquare.pngR2i209R3R27R5R47R6tgoR0y42:flixel%2Fimages%2Ftransitions%2Fcircle.pngR2i299R3R27R5R48R6tgh","rootPath":null,"version":2,"libraryArgs":[],"libraryType":null}';
		manifest = AssetManifest.parse (data, rootPath);
		library = AssetLibrary.fromManifest (manifest);
		Assets.registerLibrary ("default", library);
		

		library = Assets.getLibrary ("default");
		if (library != null) preloadLibraries.push (library);
		else preloadLibraryNames.push ("default");
		

	}


}

#if !display
#if flash

@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_data_map_barrels_csv extends null { }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_data_map_json extends null { }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_data_tileset_json extends null { }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_data_map_csv extends null { }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_data_map_tmx extends null { }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_data_map_blocks_csv extends null { }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_data_statemachine_svg extends null { }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_music_farty_mcsty_mp3 extends null { }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_music_farty_mcsty_ogg extends null { }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_music_music_goes_here_txt extends null { }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_music_analog_nostalgia_mp3 extends null { }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_music_analog_nostalgia_ogg extends null { }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_sounds_select extends null { }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_sounds_sounds_go_here_txt extends null { }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_sounds_shoot extends null { }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_sounds_pickup extends null { }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_images_tilesheet_png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_images_tank_darklarge_png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_images_explosionsmoke5_png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_images_barrelsheet_png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_images_blocksheet_png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__assets_images_tank_green_png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__flixel_sounds_beep_mp3 extends null { }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__flixel_sounds_flixel_mp3 extends null { }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__flixel_sounds_flixel_ogg extends null { }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__flixel_sounds_beep_ogg extends null { }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__flixel_fonts_nokiafc22_ttf extends null { }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__flixel_fonts_monsterrat_ttf extends null { }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__flixel_images_ui_button_png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__flixel_images_logo_default_png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__flixel_images_transitions_diamond_png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__flixel_images_transitions_diagonal_gradient_png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__flixel_images_transitions_square_png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__flixel_images_transitions_circle_png extends flash.display.BitmapData { public function new () { super (0, 0, true, 0); } }
@:keep @:bind @:noCompletion #if display private #end class __ASSET__manifest_default_json extends null { }


#elseif (desktop || cpp)

@:keep @:file("assets/data/map_Barrels.csv") @:noCompletion #if display private #end class __ASSET__assets_data_map_barrels_csv extends haxe.io.Bytes {}
@:keep @:file("assets/data/map.json") @:noCompletion #if display private #end class __ASSET__assets_data_map_json extends haxe.io.Bytes {}
@:keep @:file("assets/data/TileSet.json") @:noCompletion #if display private #end class __ASSET__assets_data_tileset_json extends haxe.io.Bytes {}
@:keep @:file("assets/data/map.csv") @:noCompletion #if display private #end class __ASSET__assets_data_map_csv extends haxe.io.Bytes {}
@:keep @:file("assets/data/map.tmx") @:noCompletion #if display private #end class __ASSET__assets_data_map_tmx extends haxe.io.Bytes {}
@:keep @:file("assets/data/map_Blocks.csv") @:noCompletion #if display private #end class __ASSET__assets_data_map_blocks_csv extends haxe.io.Bytes {}
@:keep @:file("assets/data/StateMachine.svg") @:noCompletion #if display private #end class __ASSET__assets_data_statemachine_svg extends haxe.io.Bytes {}
@:keep @:file("assets/music/Farty-McSty.mp3") @:noCompletion #if display private #end class __ASSET__assets_music_farty_mcsty_mp3 extends haxe.io.Bytes {}
@:keep @:file("assets/music/Farty-McSty.ogg") @:noCompletion #if display private #end class __ASSET__assets_music_farty_mcsty_ogg extends haxe.io.Bytes {}
@:keep @:file("assets/music/music-goes-here.txt") @:noCompletion #if display private #end class __ASSET__assets_music_music_goes_here_txt extends haxe.io.Bytes {}
@:keep @:file("assets/music/Analog-Nostalgia.mp3") @:noCompletion #if display private #end class __ASSET__assets_music_analog_nostalgia_mp3 extends haxe.io.Bytes {}
@:keep @:file("assets/music/Analog-Nostalgia.ogg") @:noCompletion #if display private #end class __ASSET__assets_music_analog_nostalgia_ogg extends haxe.io.Bytes {}
@:keep @:file("assets/sounds/select") @:noCompletion #if display private #end class __ASSET__assets_sounds_select extends haxe.io.Bytes {}
@:keep @:file("assets/sounds/sounds-go-here.txt") @:noCompletion #if display private #end class __ASSET__assets_sounds_sounds_go_here_txt extends haxe.io.Bytes {}
@:keep @:file("assets/sounds/shoot") @:noCompletion #if display private #end class __ASSET__assets_sounds_shoot extends haxe.io.Bytes {}
@:keep @:file("assets/sounds/pickup") @:noCompletion #if display private #end class __ASSET__assets_sounds_pickup extends haxe.io.Bytes {}
@:keep @:image("assets/images/TileSheet.png") @:noCompletion #if display private #end class __ASSET__assets_images_tilesheet_png extends lime.graphics.Image {}
@:keep @:image("assets/images/tank_darkLarge.png") @:noCompletion #if display private #end class __ASSET__assets_images_tank_darklarge_png extends lime.graphics.Image {}
@:keep @:image("assets/images/explosionSmoke5.png") @:noCompletion #if display private #end class __ASSET__assets_images_explosionsmoke5_png extends lime.graphics.Image {}
@:keep @:image("assets/images/BarrelSheet.png") @:noCompletion #if display private #end class __ASSET__assets_images_barrelsheet_png extends lime.graphics.Image {}
@:keep @:image("assets/images/BlockSheet.png") @:noCompletion #if display private #end class __ASSET__assets_images_blocksheet_png extends lime.graphics.Image {}
@:keep @:image("assets/images/tank_green.png") @:noCompletion #if display private #end class __ASSET__assets_images_tank_green_png extends lime.graphics.Image {}
@:keep @:file("/home/user/haxelib/flixel/6,1,1/assets/sounds/beep.mp3") @:noCompletion #if display private #end class __ASSET__flixel_sounds_beep_mp3 extends haxe.io.Bytes {}
@:keep @:file("/home/user/haxelib/flixel/6,1,1/assets/sounds/flixel.mp3") @:noCompletion #if display private #end class __ASSET__flixel_sounds_flixel_mp3 extends haxe.io.Bytes {}
@:keep @:file("/home/user/haxelib/flixel/6,1,1/assets/sounds/flixel.ogg") @:noCompletion #if display private #end class __ASSET__flixel_sounds_flixel_ogg extends haxe.io.Bytes {}
@:keep @:file("/home/user/haxelib/flixel/6,1,1/assets/sounds/beep.ogg") @:noCompletion #if display private #end class __ASSET__flixel_sounds_beep_ogg extends haxe.io.Bytes {}
@:keep @:font("export/html5/obj/webfont/nokiafc22.ttf") @:noCompletion #if display private #end class __ASSET__flixel_fonts_nokiafc22_ttf extends lime.text.Font {}
@:keep @:font("export/html5/obj/webfont/monsterrat.ttf") @:noCompletion #if display private #end class __ASSET__flixel_fonts_monsterrat_ttf extends lime.text.Font {}
@:keep @:image("/home/user/haxelib/flixel/6,1,1/assets/images/ui/button.png") @:noCompletion #if display private #end class __ASSET__flixel_images_ui_button_png extends lime.graphics.Image {}
@:keep @:image("/home/user/haxelib/flixel/6,1,1/assets/images/logo/default.png") @:noCompletion #if display private #end class __ASSET__flixel_images_logo_default_png extends lime.graphics.Image {}
@:keep @:image("/home/user/haxelib/flixel-addons/3,3,2/assets/images/transitions/diamond.png") @:noCompletion #if display private #end class __ASSET__flixel_images_transitions_diamond_png extends lime.graphics.Image {}
@:keep @:image("/home/user/haxelib/flixel-addons/3,3,2/assets/images/transitions/diagonal_gradient.png") @:noCompletion #if display private #end class __ASSET__flixel_images_transitions_diagonal_gradient_png extends lime.graphics.Image {}
@:keep @:image("/home/user/haxelib/flixel-addons/3,3,2/assets/images/transitions/square.png") @:noCompletion #if display private #end class __ASSET__flixel_images_transitions_square_png extends lime.graphics.Image {}
@:keep @:image("/home/user/haxelib/flixel-addons/3,3,2/assets/images/transitions/circle.png") @:noCompletion #if display private #end class __ASSET__flixel_images_transitions_circle_png extends lime.graphics.Image {}
@:keep @:file("") @:noCompletion #if display private #end class __ASSET__manifest_default_json extends haxe.io.Bytes {}



#else

@:keep @:expose('__ASSET__flixel_fonts_nokiafc22_ttf') @:noCompletion #if display private #end class __ASSET__flixel_fonts_nokiafc22_ttf extends lime.text.Font { public function new () { #if !html5 __fontPath = "flixel/fonts/nokiafc22"; #else ascender = 2048; descender = -512; height = 2816; numGlyphs = 172; underlinePosition = -640; underlineThickness = 256; unitsPerEM = 2048; #end name = "Nokia Cellphone FC Small"; super (); }}
@:keep @:expose('__ASSET__flixel_fonts_monsterrat_ttf') @:noCompletion #if display private #end class __ASSET__flixel_fonts_monsterrat_ttf extends lime.text.Font { public function new () { #if !html5 __fontPath = "flixel/fonts/monsterrat"; #else ascender = 968; descender = -251; height = 1219; numGlyphs = 263; underlinePosition = -150; underlineThickness = 50; unitsPerEM = 1000; #end name = "Monsterrat"; super (); }}


#end

#if (openfl && !flash)

#if html5
@:keep @:expose('__ASSET__OPENFL__flixel_fonts_nokiafc22_ttf') @:noCompletion #if display private #end class __ASSET__OPENFL__flixel_fonts_nokiafc22_ttf extends openfl.text.Font { public function new () { __fromLimeFont (new __ASSET__flixel_fonts_nokiafc22_ttf ()); super (); }}
@:keep @:expose('__ASSET__OPENFL__flixel_fonts_monsterrat_ttf') @:noCompletion #if display private #end class __ASSET__OPENFL__flixel_fonts_monsterrat_ttf extends openfl.text.Font { public function new () { __fromLimeFont (new __ASSET__flixel_fonts_monsterrat_ttf ()); super (); }}

#else
@:keep @:expose('__ASSET__OPENFL__flixel_fonts_nokiafc22_ttf') @:noCompletion #if display private #end class __ASSET__OPENFL__flixel_fonts_nokiafc22_ttf extends openfl.text.Font { public function new () { __fromLimeFont (new __ASSET__flixel_fonts_nokiafc22_ttf ()); super (); }}
@:keep @:expose('__ASSET__OPENFL__flixel_fonts_monsterrat_ttf') @:noCompletion #if display private #end class __ASSET__OPENFL__flixel_fonts_monsterrat_ttf extends openfl.text.Font { public function new () { __fromLimeFont (new __ASSET__flixel_fonts_monsterrat_ttf ()); super (); }}

#end

#end
#end

#end