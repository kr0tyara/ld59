package avatars.objects;
import h2d.Object;
import slide.Tween;
import h2d.Bitmap;
import h2d.Tile;
import h2d.Interactive;
import entities.objects.ObjectEntity;
import entities.objects.SignalObject;
import entities.objects.Noiser;

class SignalAvatar extends ObjectAvatar
{
    private var aura:Bitmap;
    private var aura2:Bitmap;

    private var signal:SignalObject;
    private var hasSignal:Bool;

    private var tween:Tween;
    private var tween2:Tween;
    public var animationTime:Float = .2;

    public function new(prototype:ObjectEntity)
    {
        signal = cast(prototype, SignalObject);
        super(prototype);
    }

    public override function SpawnSprite()
    {
        super.SpawnSprite();

        var tile = Tile.fromColor(signal is Noiser ? 0x000000 : 0xFFFFFF, (signal.radius * 2 + 1) * LevelAvatar.PixelsPerTile, (signal.radius * 2 + 1) * LevelAvatar.PixelsPerTile);

        aura = new Bitmap(tile);
        aura2 = new Bitmap(tile);

        Level.avatar.auraContainer.Add(aura, signal is Noiser);
        Level.avatar.auraContainer.Add(aura2, signal is Noiser, false);
    }

    public override function OnDestroy()
    {
        super.OnDestroy();
        aura.remove();
    }

    public override function update(dt:Float)
    {
        super.update(dt);

        aura.x = x - (signal.radius + .5) * LevelAvatar.PixelsPerTile * aura.scaleX + LevelAvatar.PixelsPerTile / 2;
        aura.y = y - (signal.radius + .5) * LevelAvatar.PixelsPerTile * aura.scaleY + LevelAvatar.PixelsPerTile / 2;

        aura2.x = x - (signal.radius + .5) * LevelAvatar.PixelsPerTile * aura2.scaleX + LevelAvatar.PixelsPerTile / 2;
        aura2.y = y - (signal.radius + .5) * LevelAvatar.PixelsPerTile * aura2.scaleY + LevelAvatar.PixelsPerTile / 2;
    }

    public override function Update(initial:Bool)
    {
        super.Update(initial);

        var had = hasSignal;
        hasSignal = signal.hasSignal;

        if(initial)
        {
            aura.visible = hasSignal;
            aura2.visible = hasSignal;
        }
        else if(hasSignal != had)
        {
            if(tween != null && !tween.isComplete)
            {
                tween.reset();
                tween.stop();
            }
            if(tween2 != null && !tween2.isComplete)
            {
                tween2.reset();
                tween2.stop();
            }

            if(hasSignal)
            {
                tween = AuraShow(aura);
                tween2 = AuraShow(aura2, true);
            }
            else
            {
                tween = AuraHide(aura);
                tween2 = AuraHide(aura2, true);
            }
        }
    }

    private function AuraShow(aura:Object, secondary:Bool = false)
    {
        aura.visible = true;
        aura.scaleX = 0;
        aura.scaleY = 0;

        var tm = Main.inst.tweenManager;
        var tween = tm.sequence([
            tm.animateTo(aura, {scaleX: 1, scaleY: 1}, animationTime, slide.easing.Quad.easeInOut),
        ]);

        tween.start();

        return tween;
    }

    private function AuraHide(aura:Object, secondary:Bool = false)
    {
        aura.scaleX = 1;
        aura.scaleY = 1;

        var tm = Main.inst.tweenManager;

        var tween = tm.sequence([
            tm.animateTo(aura, {scaleX: 0, scaleY: 0}, animationTime, slide.easing.Quad.easeInOut),
        ]).onComplete(() -> {aura.visible = false;});

        tween.start();

        return tween;
    }
}