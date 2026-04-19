package avatars.floors;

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
    public var myc:Anim;

    public var isMyc:Bool;

    public override function SpawnSprite()
    {
        gfx = new GraphicsExtender(spriteContainer);
        Redraw();

        myc = new Anim([Utils.RandomArray(Main.sheet.MycBig.frames)]);
        myc.scale(.75);
        addChild(myc);

        myc.visible = false;
    }

    public function GetColors()
    {
        var colors = [0x81CC36, 0x74AD00];
        if(floor.isMyc)
            colors = [0xC5ACBD, 0xB699AD];

        return colors;
    }

    public function Redraw()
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

        var radius = 25;
        var colors = GetColors();

        gfx.clear();
        gfx.beginFill(colors[(prototype.x + prototype.y) % colors.length]);
        gfx.drawRoundedRectCorners(0, 0, LevelAvatar.PixelsPerTile, LevelAvatar.PixelsPerTile, 25, dirs);
        gfx.endFill();
    }

    public override function Update()
    {
        var wasMyc = isMyc;
        isMyc = floor.isMyc;

        if(isMyc != wasMyc)
            Redraw();
    }
}