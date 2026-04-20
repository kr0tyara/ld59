package avatars.objects;

import slide.Tween;
import slide.easing.*;
import h2d.Graphics;
import entities.objects.Transmitter;
import h2d.Anim;
import entities.objects.ObjectEntity;

class TransmitterAvatar extends SignalAvatar
{
    private var anim:Anim;
    
    private var idleTween:Tween;

    public function new(prototype:ObjectEntity)
    {
        super(prototype);
    }

    public override function SpawnSprite()
    {
        super.SpawnSprite();

        anim = new Anim(Main.sheet.TowerBig.frames);
        anim.scale(.75);
        anim.currentFrame = 1;
        anim.speed = 4;
        anim.pause = true;
        anim.x = 4;
        anim.y = -8;
        spriteContainer.addChild(anim);

        var tm = Main.inst.tweenManager;
        idleTween = tm.sequence([
            tm.animateTo(spriteContainer, {scaleX: 1.03, scaleY: .97}, 1, Quad.easeIn),
            tm.animateTo(spriteContainer, {scaleX: 1, scaleY: 1}, 1, Quad.easeOut),
        ]);
        idleTween.repeat().start();
    }

    public override function Update(initial:Bool)
    {
        super.Update(initial);

        var oldFrame = anim.currentFrame;
        anim.currentFrame = signal.hasSignal ? 0 : 1;

        if(!initial && anim.currentFrame != oldFrame)
        {
            Bounce();
        }
    }
}