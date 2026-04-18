package avatars.objects;

import h2d.Graphics;
import entities.objects.Player;
import h2d.Anim;
import entities.objects.ObjectEntity;

class PlayerAvatar extends ObjectAvatar
{
    private var anim:Anim;
    private var aura:Graphics;
    private var player:Player;
    
    public function new(prototype:ObjectEntity)
    {
        player = cast(prototype, Player);
        super(prototype);
    }

    public override function SpawnSprite()
    {
        spriteContainer.removeChildren();

        aura = new Graphics();
        aura.lineStyle(5, 0x3366FF, 1);
        aura.beginFill(0x3366FF, 0.15);
        aura.drawRect(-player.radius * LevelAvatar.PixelsPerTile, -player.radius * LevelAvatar.PixelsPerTile, (player.radius * 2 + 1) * LevelAvatar.PixelsPerTile, (player.radius * 2 + 1) * LevelAvatar.PixelsPerTile);
        aura.endFill();
        spriteContainer.addChild(aura);
        aura.visible = player.sendsSignal;

        var sheet = (player.controllable ? Main.sheet.Guy : Main.sheet.GuyCopy);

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
        anim.play((player.sendsSignal ? Main.sheet.GuySender : player.controllable ? Main.sheet.Guy : Main.sheet.GuyCopy).frames);
    }
}