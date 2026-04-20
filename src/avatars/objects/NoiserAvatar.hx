package avatars.objects;

import slide.Tween;
import slide.easing.*;
import h2d.Graphics;
import entities.objects.Transmitter;
import h2d.Anim;
import entities.objects.ObjectEntity;

class NoiserAvatar extends SignalAvatar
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

        anim = new Anim(Main.sheet.NoiseBig.frames);
        anim.scale(.75);
        anim.currentFrame = 1;
        anim.speed = 4;
        anim.pause = true;
        anim.x = 4;
        anim.y = 18;
        spriteContainer.addChild(anim);

        var tm = Main.inst.tweenManager;
        idleTween = tm.sequence([
            tm.animateTo(spriteContainer, {scaleX: 1.03, scaleY: .97}, 1, Quad.easeIn),
            tm.animateTo(spriteContainer, {scaleX: 1, scaleY: 1}, 1, Quad.easeOut),
        ]);
        idleTween.repeat().start();
    }
}