package avatars.floors;

import h2d.Graphics;

class GoalAvatar extends BasicAvatar
{
    public override function SpawnSprite()
    {
        super.SpawnSprite();

        var out = new Graphics(spriteContainer);
        out.lineStyle(8, 0xFFFFFF);
        out.beginFill(0xFFFFFF, .75);
        out.drawRect(4, 4, LevelAvatar.PixelsPerTile - 8, LevelAvatar.PixelsPerTile - 8);
        out.endFill();
    }
}