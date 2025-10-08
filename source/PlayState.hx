package;

import flixel.FlxState;
import flixel.FlxG;
import flixel.tile.FlxTilemap;
import entities.Player;
import objects.Drop;
import objects.Barrel;
import entities.Player2;
import flixel.group.FlxGroup;
import flixel.FlxObject;
import flixel.math.FlxPoint;

class PlayState extends FlxState{
    var map:FlxTilemap;
    var blockMap:FlxTilemap;
    var player:Player;
    var barrels:FlxTypedGroup<Barrel>;
    var itemMap:FlxTilemap;
    var player2:Player2;
    var dropOff:Drop;
    var camFollow:FlxObject;

    override public function create():Void{
        camFollow = new FlxObject(0,0);
        initializeMusic();
        initializeMap();
        initializePlayers();
        initializeEntities();
        FlxG.camera.follow(player,TOPDOWN,1);
        super.create();
    }

    function initializeMusic(){
        if (FlxG.sound.music.playing == false){ // don't restart the music if it's already playing
            FlxG.sound.playMusic("assets/music/Farty-McSty.ogg", 1, true);
        }
    }

    function initializeMap(){
        //Create the Dropoff
        dropOff = new Drop(50,50);
        dropOff.screenCenter();
        //Create the Map
        map = new FlxTilemap();
        //Block Map
        blockMap = new FlxTilemap();

        //create the Item Map
        itemMap = new FlxTilemap();
        itemMap.loadMapFromCSV("assets/data/map_Barrels.csv","assets/images/BlockSheet.png");
        itemMap.screenCenter();
      //get an array of the tiles coordinates so that I can use them to place Barrels
        barrels = new FlxTypedGroup<Barrel>();
        var barrelLocations:Array<FlxPoint>;
        for(i in 1...5){
            barrelLocations = itemMap.getTileCoords(i);
            for(bar in barrelLocations){
                addBarrel(bar,i);
            }
        }

        //Add one to all CSV numbers and add a blank initial tile
        map.loadMapFromCSV("assets/data/map.csv","assets/images/TileSheet.png");
        blockMap.loadMapFromCSV("assets/data/map_Blocks.csv","assets/images/BlockSheet.png");
        map.screenCenter();

        blockMap.screenCenter();
        //Set the bounds of the world to the size of the map..... SUPER IMPORTANT
        FlxG.worldBounds.set(map.x, map.y, map.width, map.height);
    }

    function initializePlayers(){
        player2 = new Player2(50,70);
        player = new Player(90,70);
        player.screenCenter();
        player2.screenCenter();
        player2.y += 500;
    }

    function initializeEntities(){
        add(map);
        add(blockMap);
        add(barrels);
        add(dropOff);
        add(player);
        add(player2);
        add(camFollow);
    }

    function hitDrop(drop:Drop,barrel:Barrel):Void{
        barrels.remove(barrel,true);
        checkWin();
    }

    function checkWin():Void{
        if(barrels.length <= 0 && player.barrelStack.length <= 0){
            FlxG.sound.pause();
            FlxG.switchState(new WinState());
        }
    }

    function addBarrel(location:FlxPoint,num:Int){
        barrels.add(new Barrel(location.x,location.y,num));
    }

     function collectBarrel(player:Player,barrel:Barrel){
        player.addBarrel(player, barrel);
        barrels.remove(barrel,true);
    }

    override public function update(elapsed:Float):Void{
        updateCamera();
        player2.ai(player.getMidpoint());
        handleCollisions();
        shoot();
        super.update(elapsed);
    }

    function updateCamera(){
        camFollow.x = (player.x+player2.x)/2;
        camFollow.y = (player.y+player2.y)/2;
    }

    function handleCollisions(){
        FlxG.collide(blockMap,barrels);
        FlxG.collide(player,barrels,collectBarrel);
        FlxG.collide(dropOff,barrels,hitDrop);
        FlxG.collide(player,blockMap);
        FlxG.collide(player2,blockMap);
        if(FlxG.collide(player2,player)){
            FlxG.sound.pause();
            FlxG.switchState(new LoseState());
        };
    }

    function shoot(){
      if(FlxG.keys.justPressed.SPACE&&player.barrelStack.length > 0){
        var bColor:Int = player.barrelStack.pop();
        var newBarrel = new Barrel(player.x,player.y,bColor);
        newBarrel.velocity.set(Math.max(300.0,(Math.abs(player.velocity.x)+Math.abs(player.velocity.y)*1.5)),0);
        //newBarrel.velocity.rotate(FlxPoint.weak(0, 0), player.angle + 90); // degrees from and rotate by degrees?

        barrels.add(newBarrel);
      }
    }
}
