package entities.objects;

import avatars.objects.NoiserAvatar;

class Noiser extends SignalObject
{
    public function new()
    {
        super(Data.ObjectsKind.Noiser);
        radius = 1;
        avatarClass = NoiserAvatar;
        sendsSignal = true;
        hasSignal = true;
    }
    
    public override function CheckSignal(initial:Bool)
    {
    }
}