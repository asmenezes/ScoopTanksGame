package;

import flixel.FlxState;
import flixel.FlxG;
import flixel.ui.FlxButton;
import flixel.text.FlxText;
import flixel.util.FlxColor;
class CreditsState extends FlxState{
   var playButton:FlxButton;

    override public function create():Void{
        initializeMusic();

        var disp = new FlxText();
        disp.text = "You Lose!";
        disp.color = FlxColor.RED;
        disp.size = 28;
        disp.screenCenter();
        disp.y -= 100;

        playButton = new FlxButton(0, 0, "Play Again", clickPlay);
        playButton.screenCenter();
        add(disp);
        add(playButton);
        super.create();
    }

    function initializeMusic(){
        if (FlxG.sound.music.playing == false){ // don't restart the music if it's already playing
            FlxG.sound.playMusic("assets/music/Analog-Nostalgia.ogg", 1, true);
        }
    }

    override public function update(elapsed:Float):Void{
        super.update(elapsed);
    }

    function clickPlay(){
        FlxG.sound.pause();
        FlxG.switchState(new PlayState());
    }
}
