package entities.objects;

import avatars.objects.PlayerAvatar;

@:build(macros.HistoryMaker.load())
class Player extends SignalObject
{
    public function new(kind = Data.ObjectsKind.Player)
    {
        super(kind);

        avatarClass = PlayerAvatar;
        sendsSignal = true;
        hasSignal = true;
    }

    public override function CheckSignal(initial:Bool)
    {
    }
}