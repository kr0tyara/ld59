package entities.objects;

import avatars.objects.TransmitterAvatar;

class Transmitter extends ObjectEntity
{
    public var radius:Int = 2;

    public function new(kind = Data.ObjectsKind.Player)
    {
        super(kind);
        avatarClass = TransmitterAvatar;
    }
}