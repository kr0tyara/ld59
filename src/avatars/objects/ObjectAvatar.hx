package avatars.objects;

import slide.Tween;
import h2d.Anim;
import h3d.Vector;
import h2d.Graphics;
import entities.objects.ObjectEntity;

class ObjectAvatar extends BaseAvatar
{
    public static inline var animationSpeed:Float = 35;

    private var object:ObjectEntity;
    private var targetPosition:Vector;

    private var shadow:Anim;
    
    private var bounceTween:Tween;

    public function new(prototype:ObjectEntity)
    {
        object = cast(prototype, ObjectEntity);
        super(prototype);
    }

    public override function SpawnSprite()
    {
        spriteContainer.removeChildren();

        shadow = new Anim(Main.sheet.Shadow.frames);
        shadow.x = LevelAvatar.PixelsPerTile / 2;
        shadow.y = LevelAvatar.PixelsPerTile;
        shadow.scaleY = .3;
        addChildAt(shadow, 0);
    }

    private function SnapPosition()
    {
        this.x = targetPosition.x;
        this.y = targetPosition.y;
    }

    public override function SetInitialPosition(x:Int, y:Int, z:Int)
    {
        super.SetInitialPosition(x, y, z);
        targetPosition = new Vector(x * LevelAvatar.PixelsPerTile,  y * LevelAvatar.PixelsPerTile - z * LevelAvatar.PixelsPerTile / 2);
    }

    public override function SetPosition(x:Int, y:Int, z:Int)
    {
        SnapPosition();
        targetPosition = new Vector(x * LevelAvatar.PixelsPerTile,  y * LevelAvatar.PixelsPerTile - z * LevelAvatar.PixelsPerTile / 2);
    }

    public override function update(dt:Float)
    {
        var speed = dt * animationSpeed;
        
        var movement = new Vector();
        movement.lerp(new Vector(this.x, this.y), targetPosition, speed);

        this.x = movement.x;
        this.y = movement.y;
    }
    
    public function Bounce()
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