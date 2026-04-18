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

        var senders = Level.grid.players.filter(a -> {
            if(!a.sendsSignal)
                return false;
            
            var inRadius = Math.abs(x - a.x) <= a.radius && Math.abs(y - a.y) <= a.radius;
            if(!inRadius)
                return false;

            /*

            var reachable = true;
            var dx = a.x - x;
            var dy = a.y - y;
            var ddx = Utils.Sign(dx);
            var ddy = Utils.Sign(dy);

            var tx = 0;
            var ty = 0;

            while(tx != dx)
            {
                if(Level.grid.GetObject(x + tx, y, z) is entities.objects.Wall)
                    return false;

                tx += ddx;
            }

            while(ty != dy)
            {
                if(Level.grid.GetObject(x, y + ty, z) is entities.objects.Wall)
                    return false;

                ty += ddy;
            }*/

            return true;
        });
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