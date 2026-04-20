package avatars;

import h2d.Object;
import h2d.Anim;
import hxd.Res;
import h2d.Bitmap;
import h2d.Tile;

class Water extends Object
{
    public function new()
    {
        super();
    }

    public function Initialize()
    {
        var screenW = Math.round(Main.inst.s2d.width / parent.scaleX / LevelAvatar.PixelsPerTile) + 1;
        var screenH = Math.round(Main.inst.s2d.height / parent.scaleY / LevelAvatar.PixelsPerTile) + 2;

        /*
        var t = Tile.fromColor(0x5a9393, LevelAvatar.PixelsPerTile, LevelAvatar.PixelsPerTile);

        for(i in 0...(screenW * screenH))
        {
            if((i % screenW + Math.floor(i / screenW)) % 2 == 0)
            {
                var w = new Bitmap(t);
                w.x = i % screenW * LevelAvatar.PixelsPerTile;
                w.y = Math.floor(i / screenW) * LevelAvatar.PixelsPerTile;
                addChild(w);
            }
        }
        */

        for(i in 0...(screenW * screenH))
        {
            if(Utils.Random(0, 20) >= 18)
            {
                var wat = new Anim(Main.sheet.WatBig.frames);
                wat.currentFrame = Utils.Random(0, wat.frames.length - 1);
                wat.speed = 1;

                wat.scale(.75);
                if(Utils.Random(0, 10) >= 5)
                    wat.scaleX = -wat.scaleX;

                wat.x = i % screenW * LevelAvatar.PixelsPerTile;
                wat.y = Math.floor(i / screenW) * LevelAvatar.PixelsPerTile;

                wat.x += LevelAvatar.PixelsPerTile / 2 + Utils.RandomFloat(-LevelAvatar.PixelsPerTile / 4, LevelAvatar.PixelsPerTile / 4);
                wat.y += LevelAvatar.PixelsPerTile / 2 + Utils.RandomFloat(-LevelAvatar.PixelsPerTile / 4, LevelAvatar.PixelsPerTile / 4);

                addChild(wat);
            }
        }
    }
}