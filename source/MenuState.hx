package;

import flixel.FlxState;
import flixel.FlxG;
import flixel.ui.FlxButton;

class MenuState extends FlxState{
    var playButton:FlxButton;

    override public function create():Void{
        initializeMusic();
        playButton = createPlayButton();
        add(playButton);
        super.create();
    }

    function initializeMusic(){
        trace(FlxG.sound.music);
        if (FlxG.sound.music == null || FlxG.sound.music.playing == false){ // don't restart the music if it's already playing
            FlxG.sound.playMusic("assets/music/Analog-Nostalgia.ogg", 1, true);
        }
    }

    function createPlayButton():FlxButton{
        var button:FlxButton = new FlxButton(0, 0, "Play", clickPlay);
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
