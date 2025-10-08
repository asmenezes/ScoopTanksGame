package entities;

import flixel.FlxSprite;
import flixel.FlxG;
import flixel.FlxObject;
import flixel.math.FlxPoint;
import flixel.math.FlxVelocity;
import flixel.math.FlxAngle;
class Player2 extends FlxSprite{
var SPEED:Int = 0;

    public function new(x:Float = 0,y:Float = 0){
        //Have to call super first
        super(x,y);
        //Load the sprite sheet
        loadRotatedGraphic("assets/images/tank_darkLarge.png",8);
        //set max velocities
        maxVelocity.x = maxVelocity.y = 300;
        // Set drag
        drag.x = drag.y = Main.DRAG;
        //elasticity == bounciness, 1 is full bounce
        elasticity = .1;
      }

    public function ai(thePoint:FlxPoint){
        angle=FlxAngle.angleBetweenPoint(this,thePoint,true) + 270;
        FlxVelocity.moveTowardsPoint(this, thePoint, SPEED);
    }

    override public function update(elapsed:Float):Void{
        super.update(elapsed);
    }
}
