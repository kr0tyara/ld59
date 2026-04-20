package avatars.objects;

import slide.Tween;
import slide.easing.*;
import h2d.Object;
import entities.objects.Transmitter;
import h2d.Anim;
import entities.objects.ObjectEntity;

class FinalTransmitterAvatar extends SignalAvatar
{
    private var anim:Anim;
    
    private var idleTween:Tween;

    public function new(prototype:ObjectEntity)
    {
        super(prototype);
        animationTime = 1.2;
    }
    
    private override function AuraShow(aura:Object, secondary:Bool = false)
    {
        aura.visible = true;
        aura.scaleX = 0;
        aura.scaleY = 0;

        var tm = Main.inst.tweenManager;
        var tween = tm.sequence([
            tm.animateTo(aura, {scaleX: 1, scaleY: 1}, animationTime, slide.easing.Quad.easeInOut),
        ]);

        tween.onComplete(() -> {
            Level.avatar.auraContainer.visible = false;
        });

        tween.start();
        return tween;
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