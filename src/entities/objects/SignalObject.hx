package entities.objects;

@:build(macros.HistoryMaker.load())
class SignalObject extends ObjectEntity
{
    public var sendsSignal:Bool;
    public var radius:Int = 2;

    @:history
    public var hasSignal:Bool;

    public function new(kind)
    {
        super(kind);
        hasSignal = false;
    }

    public override function OnTick(initial:Bool)
    {
        var hadSignal = hasSignal;

        var senders = Level.grid.signals.filter(a -> {
            if(a == this)
                return false;

            if(!a.sendsSignal || !a.hasSignal)
                return false;
            
            var inRadius = Math.abs(x - a.x) <= a.radius && Math.abs(y - a.y) <= a.radius;
            if(!inRadius)
                return false;

            return true;
        });

        if(senders.filter(a -> a is Noiser).length > 0)
            hasSignal = false;
        else if(senders.length > 0)
            hasSignal = true;
        else
            hasSignal = false;

        if(hasSignal != hadSignal)
        {
            dirty = true;
            UpdateAvatar(initial);
        }

        // lmao
        if(sendsSignal)
        {
            for(signal in Level.grid.signals)
            {
                if(signal != this)
                    signal.OnTick(initial);
            }
        }
    }
}