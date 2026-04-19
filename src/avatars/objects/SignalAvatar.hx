package avatars.objects;
import h2d.Interactive;
import entities.objects.ObjectEntity;
import entities.objects.SignalObject;
import entities.objects.Noiser;
import h2d.Graphics;
import hxd.Event;

class SignalAvatar extends ObjectAvatar
{
    private var interactive:Interactive;
    private var aura:Graphics;
    private var signal:SignalObject;

    public function new(prototype:ObjectEntity)
    {
        signal = cast(prototype, SignalObject);
        super(prototype);

        interactive = new Interactive(LevelAvatar.PixelsPerTile, LevelAvatar.PixelsPerTile, this);
        interactive.onOver = ShowAura;
        interactive.onOut = HideAura;
    }

    public override function SpawnSprite()
    {
        spriteContainer.removeChildren();

        aura = new Graphics();
        aura.lineStyle(5, signal is Noiser ? 0xFF3333 : 0x3366FF, 1);
        aura.drawRect(-signal.radius * LevelAvatar.PixelsPerTile, -signal.radius * LevelAvatar.PixelsPerTile, (signal.radius * 2 + 1) * LevelAvatar.PixelsPerTile, (signal.radius * 2 + 1) * LevelAvatar.PixelsPerTile);
        spriteContainer.addChild(aura);
        aura.visible = false;
    }

    private function ShowAura(e:Event)
    {
        aura.visible = true;
    }

    private function HideAura(e:Event)
    {
        aura.visible = false;
    }
}