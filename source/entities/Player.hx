package entities;

import flixel.FlxSprite;
import flixel.FlxG;
import flixel.FlxObject;
import objects.Barrel;

class Player extends FlxSprite
{
var speed:Int = 300;
final speedDecrement: Int = 25; //make constant
final minimumSpeed: Int = 50;
final maximumSpeed: Int = 300;
public var barrelStack:Array<Int> = [];
var up:Bool = false;
var down:Bool = false;
var left:Bool = false;
var right:Bool = false;
//angles move later
final upAngle: Int = 180;
final downAngle: Int = 0;
final rightAngle: Int = 270;
final leftAngle: Int = 90;

    public function new(x:Float = 0,y:Float = 0){
        //Have to call super first
        super(x,y);
        //Load the sprite sheet
        loadRotatedGraphic("assets/images/tank_green.png",8);

        //name of anim, frames to play, loops?, flip x?, flip y?
        //set max velocities
        maxVelocity.x = maxVelocity.y = maximumSpeed;
        // Set drag
        drag.x = drag.y = Main.DRAG;
        //elasticity == bounciness, 1 is full bounce
        elasticity = .1;
    }

    function move(elapsed:Float){
        getPressedButtons(); //probably needs to be elsewhere
        cancelConflictingButtonPresses(); //probably needs to be in maybe input handler?

        //determine direction?
        //determine speed?
        //move
        if(up){
            moveUp();
        }
        if(down){
            moveDown();
        }
        if(right){
            moveRight();
        }else if(left){
            moveLeft();
        }else{
            doNotMove();
        }
    }

    function getPressedButtons(){
        up = FlxG.keys.anyPressed([UP,W]);
        down = FlxG.keys.anyPressed([DOWN,S]);
        left = FlxG.keys.anyPressed([LEFT,A]);
        right = FlxG.keys.anyPressed([RIGHT,D]);
    }

    function cancelConflictingButtonPresses(){
        if (up && down){
          up = down = false;
        }
        if (left && right){
          left = right = false;
        }
    }

    function moveUp(){
        velocity.y = -speed;
        angle=upAngle;
    }

    function moveDown(){
        velocity.y = speed;
        angle=downAngle;
    }

    function moveRight(){
        velocity.x = speed;
        angle=rightAngle;
        if(up){
            angle-=45;
            velocity.x/=1.5;
            velocity.y/=1.5;
        }else if(down){
            angle += 45;
            velocity.x/=1.5;
            velocity.y/=1.5;
        }
    }

    function moveLeft(){
        velocity.x = -speed;
        angle=leftAngle;
        if(up){
            angle+=45;
            velocity.x/=1.5;
            velocity.y/=1.5;
        }else if( down ){
            angle-=45;
            velocity.x/=1.5;
            velocity.y/=1.5;
        }
    }

    function doNotMove(){
        velocity.x = 0;
    }

    public function addBarrel(player : Player, barrel : Barrel){
        barrelStack.push(barrel.barrelColor);
    }

    function removeBarrel(){
        //can this functionality be moved here?
    }

    function updateSpeed():Void{
        speed = Math.ceil(Math.max(minimumSpeed, maximumSpeed - barrelStack.length * speedDecrement));
    }

    override public function update(elapsed:Float):Void{
        move(elapsed);
        updateSpeed();
        super.update(elapsed);
    }
}
