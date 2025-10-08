package;

import flixel.FlxState;
import flixel.FlxG;
import flixel.ui.FlxButton;
import flixel.text.FlxText;
import flixel.util.FlxColor;
class LoseState extends FlxState{
   var playButton:FlxButton;

    override public function create():Void{
        initializeMusic();
        var winText:FlxText = createLoseText();
        playButton = createPlayButton();
        add(winText);
        add(playButton);
        super.create();
    }

    function initializeMusic(){
        if (FlxG.sound.music.playing == false){ // don't restart the music if it's already playing
            FlxG.sound.playMusic("assets/music/Analog-Nostalgia.ogg", 1, true);
        }
    }

    function createLoseText():FlxText{
        var disp = new FlxText();
        disp.text = "You Lose!";
        disp.color = FlxColor.RED;
        disp.size = 28;
        disp.screenCenter();
        disp.y -= 100;
        return disp;
    }

    function createPlayButton():FlxButton{
        var button:FlxButton = new FlxButton(0, 0, "Play Again", clickPlay);
        button.screenCenter();
        return button;
    }

    override public function update(elapsed:Float):Void{
        super.update(elapsed);
    }

    function clickPlay(){
        FlxG.sound.pause();
        FlxG.switchState(new PlayState());
    }
}
