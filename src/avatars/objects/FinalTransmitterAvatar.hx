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
    private var bounceTween:Tween;

    public function new(prototype:ObjectEntity)
    {
        super(prototype);
        animationTime = 1.2;
    }
    
    private override function AuraShow(aura:Object, secondary:Bool = false)
    {
        var aura = super.AuraShow(aura, secondary);

        if(secondary)
            animationTime = 0.2;

        return aura;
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
            if(bounceTween != null && !bounceTween.isComplete)
            {
                bounceTween.reset();
                bounceTween.stop();
            }

            var tm = Main.inst.tweenManager;
            bounceTween = tm.sequence([
                tm.animateTo(spriteContainer, {scaleX: 1.1, scaleY: .9}, .1),
                tm.animateTo(spriteContainer, {scaleX: .95, scaleY: 1.05}, .15),
                tm.animateTo(spriteContainer, {scaleX: 1.025, scaleY: .975}, .1),
                tm.animateTo(spriteContainer, {scaleX: 1, scaleY: 1}, .1)
            ]);
            bounceTween.start();
        }
    }
}