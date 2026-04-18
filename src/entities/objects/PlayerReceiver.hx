package entities.objects;

import avatars.objects.PlayerAvatar;

class PlayerReceiver extends SignalObject
{
    public function new()
    {
        super(Data.ObjectsKind.PlayerReceiver);
        
        avatarClass = PlayerAvatar;
        sendsSignal = false;
        hasSignal = false;
    }
}