package avatars.objects;

import h2d.Graphics;
import entities.objects.Transmitter;
import h2d.Anim;
import entities.objects.ObjectEntity;

class TransmitterAvatar extends SignalAvatar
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
        anim.x = -2;
        anim.y = -84;
        spriteContainer.addChild(anim);
    
        Update();
    }

    public override function Update()
    {
        anim.play([Main.sheet.Transmitter.frames[signal.hasSignal ? 1 : 0]]);
    }
}