package avatars.objects;
import h2d.Bitmap;
import h2d.Tile;
import h2d.Interactive;
import entities.objects.ObjectEntity;
import entities.objects.SignalObject;
import entities.objects.Noiser;

class SignalAvatar extends ObjectAvatar
{
    private var aura:Bitmap;
    private var signal:SignalObject;

    public function new(prototype:ObjectEntity)
    {
        signal = cast(prototype, SignalObject);
        super(prototype);
    }

    public override function SpawnSprite()
    {
        super.SpawnSprite();

        aura = new Bitmap(Tile.fromColor(signal is Noiser ? 0x000000 : 0xFFFFFF, (signal.radius * 2 + 1) * LevelAvatar.PixelsPerTile, (signal.radius * 2 + 1) * LevelAvatar.PixelsPerTile));
        Level.avatar.auraContainer.addChild(aura);
    }

    public override function OnDestroy()
    {
        super.OnDestroy();
        aura.remove();
    }

    public override function update(dt:Float)
    {
        super.update(dt);

        aura.x = x - signal.radius * LevelAvatar.PixelsPerTile;
        aura.y = y - signal.radius * LevelAvatar.PixelsPerTile;
    }

    public override function Update()
    {
        super.Update();

        aura.visible = signal.hasSignal;
    }
}