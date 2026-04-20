package avatars.objects;

import slide.Tween;
import slide.easing.*;
import entities.objects.SignalObject;
import h2d.Graphics;
import entities.objects.Player;
import h2d.Anim;
import entities.objects.ObjectEntity;

class PlayerAvatar extends SignalAvatar
{
    private var anim:Anim;

    private var idleTween:Tween;
    private var moveTween:Tween;
    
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
        anim.x = 2 * 1.5;
        anim.y = -6 * 1.5;
        spriteContainer.addChild(anim);

        var tm = Main.inst.tweenManager;
        idleTween = tm.sequence([
            tm.animateTo(spriteContainer, {scaleX: .98, scaleY: 1.02}, 1, Quad.easeIn),
            tm.animateTo(spriteContainer, {scaleX: 1, scaleY: 1}, .5, Quad.easeOut),
        ]);
        idleTween.repeat().start();
    }
    
    public override function SetPosition(x:Int, y:Int, z:Int)
    {
        super.SetPosition(x, y, z);

        var tm = Main.inst.tweenManager;

        if(moveTween != null && !moveTween.isComplete)
        {
            moveTween.reset();
            moveTween.stop();
        }

        moveTween = tm.sequence([
            tm.animateTo(spriteContainer, {scaleX: 1.1, scaleY: .9}, .08, Quad.easeOut),
            tm.animateTo(spriteContainer, {scaleX: .98, scaleY: 1.02}, .12, Quad.easeIn),
            tm.animateTo(spriteContainer, {scaleX: 1, scaleY: 1}, .08, Quad.easeIn)
        ]);
        moveTween.start();
    }

    public function Grow()
    {
        visible = true;
        animationTime = .6;

        AudioManager.inst.Ha();
        
        spriteContainer.scaleY = 0;

        var tm = Main.inst.tweenManager;
        var tween = tm.sequence([
            tm.animateTo(spriteContainer, {scaleX: .9, scaleY: 1.1}, .08, Quad.easeOut),
            tm.animateTo(spriteContainer, {scaleX: 1.02, scaleY: .98}, .12, Quad.easeIn),
            tm.animateTo(spriteContainer, {scaleX: 1, scaleY: 1}, .08, Quad.easeIn)
        ]);
        tween.start();
    }
}