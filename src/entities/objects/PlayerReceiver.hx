package entities.objects;

import avatars.objects.PlayerAvatar;

class PlayerReceiver extends Player
{
    public function new()
    {
        super(Data.ObjectsKind.PlayerReceiver);
        sendsSignal = false;
    }
}