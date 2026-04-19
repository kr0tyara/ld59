package avatars.objects;

import entities.objects.Noiser;
import h2d.Graphics;
import h2d.Anim;
import entities.objects.ObjectEntity;

class NoiserAvatar extends SignalAvatar
{
    private var anim:Anim;
    
    public function new(prototype:ObjectEntity)
    {
        super(prototype);
    }

    public override function SpawnSprite()
    {
        super.SpawnSprite();

        anim = new Anim();
        anim.currentFrame = 0;
        anim.speed = 4;
        anim.x = 20;
        anim.y = -8;
        spriteContainer.addChild(anim);

        anim.adjustColor({hue: .5});
    
        Update();
    }

    public override function Update()
    {
        super.Update();
        anim.play([Main.sheet.Transmitter.frames[signal.hasSignal ? 1 : 0]]);
    }
}