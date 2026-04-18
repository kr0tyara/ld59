package entities.objects;

import avatars.objects.PlayerAvatar;

@:build(macros.HistoryMaker.load())
class Player extends ObjectEntity
{
    public var sendsSignal:Bool;
    public var radius:Int = 3;

    @:history
    public var controllable:Bool;

    public function new(kind = Data.ObjectsKind.Player)
    {
        super(kind);
        avatarClass = PlayerAvatar;
        sendsSignal = true;
        controllable = true;
    }
}