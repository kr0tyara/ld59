package avatars.floors;

import h2d.Object;
import slide.Tween;
import h2d.Graphics;
import h2d.Anim;
import Utils.Dir;
import h2d.Tile;
import h2d.Bitmap;
import entities.floors.FloorEntity;
import entities.floors.Hole;

class BasicAvatar extends FloorAvatar
{
    public var gfx:GraphicsExtender;
    public var decoration:Anim;

    public var isMyc:Bool;
    public var addDecoration:Bool;
    private var mycTween:Tween;

    public function new(prototype:FloorEntity, isMyc:Bool = false, addDecoration:Bool = false)
    {
        super(prototype);
        this.isMyc = isMyc;

        if(isMyc)
            this.addDecoration = addDecoration;
        else
            this.addDecoration = Utils.Random(0, 20) >= 14;
    }

    public override function SpawnSprite()
    {
        gfx = new GraphicsExtender(spriteContainer);
        Redraw();

        if(addDecoration)
        {
            decoration = new Anim([Utils.RandomArray((isMyc ? Main.sheet.MycBig.frames : Main.sheet.GraBig.frames))], spriteContainer);
            decoration.scale(.75);

            decoration.x = LevelAvatar.PixelsPerTile / 2;
            decoration.y = LevelAvatar.PixelsPerTile / 2;

            if(Utils.Random(0, 10) >= 7)
                decoration.scaleX = -decoration.scaleX;
        }
    }

    public function GetColors(bottom:Bool = false)
    {
        if(bottom)
            return [0x666610, 0x79791E];

        if(isMyc)
            return [0xC5ACBD, 0xB699AD];

        return [0x81CC36, 0x74AD00];
    }

    public function Neigh()
    {
        var grid = Level.grid;

        var neighbours = new Map<Dir, FloorEntity>();
        neighbours[Dir.Right] = grid.GetFloor(prototype.x + 1, prototype.y, prototype.z);
        neighbours[Dir.Left] = grid.GetFloor(prototype.x - 1, prototype.y, prototype.z);
        neighbours[Dir.Down] = grid.GetFloor(prototype.x, prototype.y + 1, prototype.z);
        neighbours[Dir.Up] = grid.GetFloor(prototype.x, prototype.y - 1, prototype.z);

        var dirs = new Map<Dir, Bool>();
        for(i => neigh in neighbours)
            dirs[i] = neigh != null && !(neigh is Hole);

        return dirs;
    }

    public function Redraw()
    {
        var dirs = Neigh();

        var radius = 25;
        var colors = GetColors();

        gfx.clear();

        if(!dirs[Dir.Down])
        {
            var dirs = dirs.copy();
            dirs[Dir.Up] = true;

            var colors = GetColors(true);

            // water
            gfx.beginFill(0x395C5C);
            gfx.drawRoundedRectCorners(0, LevelAvatar.PixelsPerTile - radius, LevelAvatar.PixelsPerTile, LevelAvatar.PixelsPerTile * 5 / 8 + radius + 5, radius, dirs);
            gfx.endFill();

            gfx.beginFill(0x70B7B7);
            gfx.drawRoundedRectCorners(0, LevelAvatar.PixelsPerTile - radius, LevelAvatar.PixelsPerTile, LevelAvatar.PixelsPerTile / 2 + radius + 5, radius - 2, dirs);
            gfx.endFill();

            // ground
            gfx.beginFill(colors[(prototype.x + prototype.y) % colors.length]);
            gfx.drawRoundedRectCorners(0, LevelAvatar.PixelsPerTile - radius, LevelAvatar.PixelsPerTile, LevelAvatar.PixelsPerTile / 2 + radius, radius, dirs);
            gfx.endFill();
        }

        gfx.beginFill(colors[(prototype.x + prototype.y) % colors.length]);
        gfx.drawRoundedRectCorners(0, 0, LevelAvatar.PixelsPerTile, LevelAvatar.PixelsPerTile, 25, dirs);
        gfx.endFill();
    }

    /*
    public override function Update()
    {
        var wasMyc = isMyc;
        isMyc = floor.isMyc;

        if(isMyc != wasMyc)
        {
            Redraw();

            if(grass != null)
            {
                grass.visible = !isMyc;

                if(!isMyc)
                    AnimateGrowth(grass);
            }

            if(myc != null)
            {
                myc.visible = isMyc;

                if(isMyc)
                    AnimateGrowth(myc);
            }
        }
    }

    public function AnimateGrowth(target:Object)
    {
        return;

        if(mycTween != null && !mycTween.isComplete)
        {
            mycTween.reset();
            mycTween.stop();
        }

        var tm = Main.inst.tweenManager;
        target.scaleY = 0;
        mycTween = tm.sequence([
            tm.animateTo(target, {scaleY: .75}, Utils.RandomFloat(.05, .2))
        ]);
        mycTween.start();
    }
    */
}