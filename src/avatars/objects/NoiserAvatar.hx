package avatars.objects;

import entities.objects.Noiser;
import h2d.Graphics;
import h2d.Anim;
import entities.objects.ObjectEntity;

class NoiserAvatar extends ObjectAvatar
{
    private var anim:Anim;
    private var aura:Graphics;
    private var noiser:Noiser;
    
    public function new(prototype:ObjectEntity)
    {
        noiser = cast(prototype, Noiser);
        super(prototype);
    }

    public override function SpawnSprite()
    {
        spriteContainer.removeChildren();

        aura = new Graphics();
        aura.lineStyle(5, 0xFF3333, 1);
        aura.beginFill(0xFF3333, 0.15);
        aura.drawRect(-noiser.radius * LevelAvatar.PixelsPerTile, -noiser.radius * LevelAvatar.PixelsPerTile, (noiser.radius * 2 + 1) * LevelAvatar.PixelsPerTile, (noiser.radius * 2 + 1) * LevelAvatar.PixelsPerTile);
        aura.endFill();
        spriteContainer.addChild(aura);

        anim = new Anim();
        anim.currentFrame = 0;
        anim.speed = 4;
        anim.x = -2;
        anim.y = -84;
        spriteContainer.addChild(anim);

        anim.adjustColor({hue: .5});
    
        Update();
    }

    public override function Update()
    {
        anim.play([Main.sheet.Transmitter.frames[noiser.hasSignal ? 1 : 0]]);
        aura.visible = noiser.hasSignal;
    }
}