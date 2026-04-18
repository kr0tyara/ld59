package entities.objects;

import avatars.objects.PlayerReceiverAvatar;

class PlayerReceiver extends SignalObject
{
    public function new()
    {
        super(Data.ObjectsKind.PlayerReceiver);
        
        avatarClass = PlayerReceiverAvatar;
        sendsSignal = false;
        hasSignal = false;
    }
}