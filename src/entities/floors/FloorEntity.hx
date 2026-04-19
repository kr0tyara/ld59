package entities.floors;

import avatars.floors.FloorAvatar;
import entities.objects.ObjectEntity;

@:build(macros.HistoryMaker.load())
class FloorEntity extends BaseEntity
{
    public var kind:Data.FloorKind;
    
    private var steppedOn:ObjectEntity;
    private var steppedOff:ObjectEntity;

    @:history
    public var isMyc:Bool = false;

    public function new(kind:Data.FloorKind)
    {
        super();

        this.kind = kind;

        // By default all you will see is a colored square.
        // That's why you need to implement custom avatar classes! It's not that hard, just override the FloorAvatar class and set the variable avatarClass of the entity.
        // Use avatars.floors.FragileAvatar as an example.
        avatarClass = FloorAvatar;
    }

    public function CanStepOn(by:ObjectEntity):Bool
    {
        return true;
    }
    
    public function OnStepOn(by:ObjectEntity)
    {
    }
    public function OnStepOff(by:ObjectEntity)
    {
    }

    public function StashStepOn(by:ObjectEntity)
    {
        steppedOn = by;
    }
    public function StashStepOff(by:ObjectEntity)
    {
        steppedOff = by;
    }
    public override function OnTick(initial:Bool)
    {
        if(steppedOn != null)
        {
            OnStepOn(steppedOn);
            steppedOn = null;
            steppedOff = null; // ignore stepped off as something else took its place
        }
        else if(steppedOff != null)
        {
            OnStepOff(steppedOff);
            steppedOff = null;
        }



        var senders = Level.grid.signals.filter(a -> {
            if(!a.sendsSignal || !a.hasSignal)
                return false;
            
            var inRadius = Math.abs(x - a.x) <= a.radius && Math.abs(y - a.y) <= a.radius;
            if(!inRadius)
                return false;

            return true;
        });

        var wasMyc = isMyc;

        if(senders.filter(a -> a is entities.objects.Noiser).length > 0)
            isMyc = false;
        else if(senders.length > 0)
            isMyc = true;
        else
            isMyc = false;

        if(isMyc != wasMyc)
        {
            dirty = true;
            UpdateAvatar(initial);
        }
    }
}