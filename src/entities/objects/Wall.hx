package entities.objects;

import avatars.objects.BlockAvatar;

class Wall extends ObjectEntity
{
    public function new()
    {
        super(Data.ObjectsKind.Wall);
        avatarClass = BlockAvatar;
    }
    
    public override function CanPush(dirX:Int, dirY:Int, dirZ:Int):Bool
    {
        return false;
    }
}