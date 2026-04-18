package avatars.objects;

import entities.objects.SignalObject;
import h2d.Graphics;
import entities.objects.Player;
import h2d.Anim;
import entities.objects.ObjectEntity;

class PlayerAvatar extends ObjectAvatar
{
    private var anim:Anim;
    private var aura:Graphics;
    private var signal:SignalObject;
    
    public function new(prototype:ObjectEntity)
    {
        signal = cast(prototype, SignalObject);
        super(prototype);
    }

    public override function SpawnSprite()
    {
        spriteContainer.removeChildren();

        aura = new Graphics();
        aura.lineStyle(5, 0x3366FF, 1);
        aura.beginFill(0x3366FF, 0.15);
        aura.drawRect(-signal.radius * LevelAvatar.PixelsPerTile, -signal.radius * LevelAvatar.PixelsPerTile, (signal.radius * 2 + 1) * LevelAvatar.PixelsPerTile, (signal.radius * 2 + 1) * LevelAvatar.PixelsPerTile);
        aura.endFill();
        spriteContainer.addChild(aura);
        aura.visible = signal.sendsSignal;

        anim = new Anim(Main.sheet.McBig.frames);
        anim.scale(.75);
        anim.currentFrame = 0;
        anim.pause = true;
        anim.speed = 4;
        anim.x = -2 * 1.5;
        anim.y = -18 * 1.5;
        spriteContainer.addChild(anim);
    
        Update();
    }

    public override function Update()
    {
    }
}