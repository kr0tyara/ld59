package avatars.objects;

import entities.objects.SignalObject;
import h2d.Graphics;
import entities.objects.Player;
import h2d.Anim;
import entities.objects.ObjectEntity;

class PlayerAvatar extends SignalAvatar
{
    private var anim:Anim;
    
    public function new(prototype:ObjectEntity)
    {
        super(prototype);
    }

    public override function SpawnSprite()
    {
        super.SpawnSprite();
        
        anim = new Anim(Main.sheet.McBig.frames);
        anim.scale(.75);
        anim.currentFrame = 0;
        anim.pause = true;
        anim.speed = 4;
        anim.x = -2 * 1.5;
        anim.y = -18 * 1.5;
        spriteContainer.addChild(anim);
    
        Update();
    }

    public override function Update()
    {
    }
}