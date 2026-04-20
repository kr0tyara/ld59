package avatars.objects;

import h2d.Anim;
import entities.objects.ObjectEntity;

class BlockAvatar extends ObjectAvatar
{
    private var anim:Anim;
    
    public function new(prototype:ObjectEntity)
    {
        super(prototype);
    }

    public override function SpawnSprite()
    {
        super.SpawnSprite();

        anim = new Anim(Main.sheet.StumpBig.frames);
        anim.scale(.75);
        anim.currentFrame = 0;
        anim.x = -2;
        spriteContainer.addChild(anim);
    }
}