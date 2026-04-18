package entities.objects;

import avatars.objects.PlayerAvatar;

class PlayerReceiver extends Player
{
    public function new()
    {
        super(Data.ObjectsKind.PlayerReceiver);
        sendsSignal = false;
        controllable = false;
    }

    public override function OnTick()
    {
        var wasControllable = controllable;

        var senders = Level.grid.players.filter(a -> a.sendsSignal && Math.abs(x - a.x) <= a.radius && Math.abs(y - a.y) <= a.radius);
        if(senders.length > 0)
            controllable = true;
        else
            controllable = false;

        if(controllable != wasControllable)
        {
            dirty = true;
            UpdateAvatar();
        }
    }
}