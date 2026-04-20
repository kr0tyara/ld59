package entities.objects;

import avatars.objects.FinalTransmitterAvatar;

class FinaleTransmitter extends SignalObject
{
    public function new()
    {
        super(Data.ObjectsKind.Transmitter);
        radius = 30;
        sendsSignal = true;
        avatarClass = FinalTransmitterAvatar;
        disablable = false;
    }
}