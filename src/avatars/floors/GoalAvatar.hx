package avatars.floors;

import h2d.Graphics;
import h2d.Tile;
import h2d.Bitmap;

class GoalAvatar extends BasicAvatar
{
    public override function SpawnSprite()
    {
        super.SpawnSprite();

        var out = new Graphics(spriteContainer);
        out.lineStyle(8, 0xFFFFFF);
        out.beginFill(0xFFFFFF, .5);
        out.drawRect(4, 4, LevelAvatar.PixelsPerTile - 8, LevelAvatar.PixelsPerTile - 8);
        out.endFill();
    }
}