package avatars.objects;

import h2d.Graphics;
import entities.objects.Transmitter;
import h2d.Anim;
import entities.objects.ObjectEntity;

class TransmitterAvatar extends ObjectAvatar
{
    private var anim:Anim;
    private var aura:Graphics;
    private var transmitter:Transmitter;
    
    public function new(prototype:ObjectEntity)
    {
        transmitter = cast(prototype, Transmitter);
        super(prototype);
    }

    public override function SpawnSprite()
    {
        spriteContainer.removeChildren();

        aura = new Graphics();
        aura.lineStyle(5, 0x3366FF, 1);
        aura.beginFill(0x3366FF, 0.15);
        aura.drawRect(-transmitter.radius * LevelAvatar.PixelsPerTile, -transmitter.radius * LevelAvatar.PixelsPerTile, (transmitter.radius * 2 + 1) * LevelAvatar.PixelsPerTile, (transmitter.radius * 2 + 1) * LevelAvatar.PixelsPerTile);
        aura.endFill();
        spriteContainer.addChild(aura);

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
        anim.play([Main.sheet.Transmitter.frames[transmitter.hasSignal ? 1 : 0]]);
        aura.visible = transmitter.hasSignal;
    }
}