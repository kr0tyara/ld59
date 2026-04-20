package levels;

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
    private var revealed:Bool = false;
    private var revealed2:Bool = false;

    private var tutorial:Anim;
    private var tutorial2:Anim;

    public function new()
    {
        super(Data.LevelsKind.level00);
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
        tutorial.y = player.avatar.y - 20;
        tutorial.alpha = 0;
        Level.avatar.etcContainer.addChild(tutorial);

        var goal = Level.grid.goals[0];

        tutorial2 = new Anim([Main.sheet.TutorialBig.frames[3]]);
        tutorial2.scale(.75);
        tutorial2.x = goal.avatar.x + LevelAvatar.PixelsPerTile * 1.5;
        tutorial2.y = goal.avatar.y + LevelAvatar.PixelsPerTile * 2.5;
        tutorial2.alpha = 0;
        Level.avatar.etcContainer.addChild(tutorial2);

        var tm = Main.inst.tweenManager;
        
        tm.sequence([
            tm.delay(1, () -> {
                cast(player.avatar, PlayerAvatar).Grow();
            }),

            tm.delay(1, () -> {
                player.hasSignal = true;
                player.UpdateAvatar(false);
            }),

            tm.delay(2),

            tm.animateTo(tutorial, {alpha: 1}, .2).onComplete(() -> tutorial.speed = 1)
        ]).start();

        OnResize();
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