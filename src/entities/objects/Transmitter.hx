package entities.objects;

import avatars.objects.TransmitterAvatar;

class Transmitter extends SignalObject
{
    public function new()
    {
        super(Data.ObjectsKind.Transmitter);
        radius = 3;
        sendsSignal = true;
        avatarClass = TransmitterAvatar;
    }
}