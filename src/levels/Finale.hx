package levels;

import entities.objects.Player;

// You can implement custom logic for different levels.
// Specify className of the level in the spreadsheet, and a class for it will be generated automatically.

class Finale extends Level
{
    private var revealed:Bool = false;

    public function new()
    {
        super(Data.LevelsKind.finale);
    }
        
    public override function Init()
    {
        super.Init();

        trace('This is Level 0.');
        OnResize();
    }

    public override function MovementEnd()
    {
        super.MovementEnd();

        var player = Level.grid.signals.filter(a -> a is Player)[0];

        if(player.x == 5 && !revealed)
        {
            revealed = true;
            
            Level.avatar.PanCamera();
        }
    }

    public override function OnResize()
    {
        if(revealed)
            Level.avatar.OnResize();
        else
            Level.avatar.OnResize({x: 0, y: 13, w: 9, h: 7});
    }
}