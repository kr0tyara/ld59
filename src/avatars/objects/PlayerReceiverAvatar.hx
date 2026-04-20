package avatars.objects;

import slide.easing.*;
import slide.Tween;
import entities.objects.SignalObject;
import h2d.Anim;
import entities.objects.ObjectEntity;

class PlayerReceiverAvatar extends ObjectAvatar
{
    private var anim:Anim;
    private var signal:SignalObject;

    private var idleTween:Tween;
    private var moveTween:Tween;
    
    public function new(prototype:ObjectEntity)
    {
        signal = cast(prototype, SignalObject);
        super(prototype);
    }

    public override function SpawnSprite()
    {
        super.SpawnSprite();

        anim = new Anim(Main.sheet.ChBig.frames);
        anim.scale(.75);
        anim.currentFrame = 0;
        anim.speed = 4;
        anim.pause = true;
        anim.x = -4 * 1.5;
        anim.y = -5 * 1.5;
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
        var oldFrame = anim.currentFrame;
        anim.currentFrame = signal.hasSignal ? 1 : 0;

        if(!initial && anim.currentFrame != oldFrame)
        {
            Bounce();
        }
    }

    public override function SetPosition(x:Int, y:Int, z:Int)
    {
        super.SetPosition(x, y, z);

        if(!signal.hasSignal)
            return;

        var tm = Main.inst.tweenManager;

        if(moveTween != null && !moveTween.isComplete)
        {
            moveTween.reset();
            moveTween.stop();
        }

        moveTween = tm.sequence([
            tm.animateTo(spriteContainer, {scaleX: 1.1, scaleY: .9}, .12, Sine.easeOut),
            tm.animateTo(spriteContainer, {scaleX: .98, scaleY: 1.02}, .12, Sine.easeIn),
            tm.animateTo(spriteContainer, {scaleX: 1, scaleY: 1}, .12, Sine.easeIn)
        ]);
        moveTween.start();
    }
}