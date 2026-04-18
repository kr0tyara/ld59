package entities.objects;

import avatars.objects.PlayerAvatar;

class Player extends ObjectEntity
{
    public var sendsSignal:Bool;
    public var radius:Int = 3;

    public function new(kind = Data.ObjectsKind.Player)
    {
        super(kind);
        avatarClass = PlayerAvatar;
        sendsSignal = true;
    }
}