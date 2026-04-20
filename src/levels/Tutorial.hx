package levels;

import h2d.Tile;
import h2d.Bitmap;
import h2d.Graphics;
import h2d.filter.Outline;
import h2d.Text;
import h2d.Object;
import hxd.Event;
import entities.objects.PlayerReceiver;
import avatars.LevelAvatar;
import h2d.Anim;
import avatars.objects.PlayerAvatar;
import avatars.objects.SignalAvatar;
import entities.objects.Player;

// You can implement custom logic for different levels.
// Specify className of the level in the spreadsheet, and a class for it will be generated automatically.

class Tutorial extends Level
{
    private var started:Bool = false;
    private var revealed:Bool = false;
    private var revealed2:Bool = false;

    private var tutorial:Anim;
    private var tutorial2:Anim;

    private var overlay:Object;

    public function new()
    {
        super(Data.LevelsKind.level00);

        hxd.Window.getInstance().addEventTarget(onEvent);
    }

    public override function Init()
    {
        super.Init();
        
        var player = Level.grid.signals.filter(a -> a is Player)[0];
        player.hasSignal = false;
        player.avatar.visible = false;
        player.UpdateAvatar(true);
        
        tutorial = new Anim(Main.sheet.TutorialBig.frames.slice(0, 3));
        tutorial.scale(.75);
        tutorial.speed = 0;
        tutorial.x = player.avatar.x + LevelAvatar.PixelsPerTile / 2;
        tutorial.y = player.avatar.y + 30;
        tutorial.alpha = 0;
        Level.avatar.etcContainer.addChild(tutorial);

        var goal = Level.grid.goals[0];

        tutorial2 = new Anim([Main.sheet.TutorialBig.frames[3]]);
        tutorial2.scale(.75);
        tutorial2.x = goal.avatar.x + LevelAvatar.PixelsPerTile * 1.5;
        tutorial2.y = goal.avatar.y + LevelAvatar.PixelsPerTile * 2.5;
        tutorial2.alpha = 0;
        Level.avatar.etcContainer.addChild(tutorial2);

        overlay = new Object();
        overlay.x = player.avatar.x + LevelAvatar.PixelsPerTile / 2;
        overlay.y = player.avatar.y + LevelAvatar.PixelsPerTile * 1.5;
        Level.avatar.etcContainer.addChild(overlay);

        var dark = new Bitmap(Tile.fromColor(0x000000, .3));
        dark.x = -Main.inst.s2d.width / 2;
        dark.y = -Main.inst.s2d.height / 2;
        dark.width = Main.inst.s2d.width;
        dark.height = Main.inst.s2d.height;
        overlay.addChild(dark);

        var logo = new Anim(Main.sheet.LogoBig.frames);
        logo.scale(.7);
        overlay.addChild(logo);

        var label = new Text(Main.font);
        label.text = 'click to start!';
        label.textAlign = Align.Center;
        label.y = 3;
        overlay.addChild(label);
        label.filter = new Outline(2);

        Game.ui.visible = false;

        OnResize();
    }


    public function onEvent(e:Event)
    {
        if(started)
            return;

        if(e.kind == ERelease || e.kind == EKeyUp)
        {
            started = true;
            Game.ui.visible = true;
            Start();
        }
    }

    public function Start()
    {
        var tm = Main.inst.tweenManager;
        
        var player = Level.grid.signals.filter(a -> a is Player)[0];

        tm.sequence([
            tm.animateTo(overlay, {alpha: 0}, .2).onComplete(() -> {
                overlay.visible = false;
                Game.ui.visible = true;
            }),

            tm.delay(.75, () -> {
                cast(player.avatar, PlayerAvatar).Grow();
            }),

            tm.delay(1, () -> {
                player.hasSignal = true;
                player.UpdateAvatar(false);
            }),

            tm.delay(1),

            tm.animateTo(tutorial, {alpha: 1}, .2).onComplete(() -> tutorial.speed = 1)
        ]).start();
    }

    public override function MovementEnd()
    {
        super.MovementEnd();

        var player = Level.grid.signals.filter(a -> a is Player)[0];

        var tm = Main.inst.tweenManager;

        if(player.y == 3 && !revealed)
        {
            revealed = true;

            tm.animateTo(tutorial, {alpha: 0}, .2).onComplete(() -> tutorial.visible = false).start();
            Level.avatar.PanCamera();
        }

        var target = Level.grid.signals.filter(a -> a is PlayerReceiver)[0];
        if(target.hasSignal && !revealed2)
        {
            tm.animateTo(tutorial2, {alpha: 1}, .2).start();
            revealed2 = true;
        }
    }

    public override function OnResize()
    {
        if(revealed)
            Level.avatar.OnResize();
        else
            Level.avatar.OnResize({x: 0, y: 0, w: 5, h: 3});
    }
}