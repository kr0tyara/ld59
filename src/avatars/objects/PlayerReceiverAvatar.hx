package avatars.objects;

import entities.objects.SignalObject;
import h2d.Graphics;
import entities.objects.Player;
import h2d.Anim;
import entities.objects.ObjectEntity;

class PlayerReceiverAvatar extends ObjectAvatar
{
    private var anim:Anim;
    private var signal:SignalObject;
    
    public function new(prototype:ObjectEntity)
    {
        signal = cast(prototype, SignalObject);
        super(prototype);
    }

    public override function SpawnSprite()
    {
        spriteContainer.removeChildren();

        anim = new Anim(Main.sheet.ChBig.frames);
        anim.scale(.75);
        anim.currentFrame = 0;
        anim.speed = 4;
        anim.pause = true;
        anim.x = -2 * 1.5;
        anim.y = -18 * 1.5;
        spriteContainer.addChild(anim);
    
        Update();
    }

    public override function Update()
    {
        anim.currentFrame = signal.hasSignal ? 1 : 0;
    }
}