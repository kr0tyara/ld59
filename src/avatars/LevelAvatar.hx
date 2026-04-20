package avatars;

import h2d.col.Point;
import entities.BaseEntity;
import entities.objects.*;
import avatars.objects.*;

import entities.floors.*;
import avatars.floors.*;

import h2d.Object;

class LevelAvatar extends Object
{
    public static inline var PixelsPerTile:Int = 100;

    private var avatars:Array<BaseAvatar>;
    
    private var objectsContainer:Object;
    private var floorContainer:Object;
    private var altFloorContainer:Object;
    
    public var waterContainer:Water;
    public var auraContainer:Aura;

    private var id:Int;
    private var grid:Grid;

    public function new(id:Int, grid:Grid)
    {
        super();
        
        this.id = id;
        this.grid = grid;

        avatars = new Array<BaseAvatar>();

        waterContainer = new Water();
        addChild(waterContainer);

        floorContainer = new Object();
        addChild(floorContainer);

        altFloorContainer = new Object();
        
        auraContainer = new Aura();
        
        addChild(auraContainer.unshaded);
        addChild(altFloorContainer);
        addChild(auraContainer);

        altFloorContainer.filter = new shaders.EvilMask(auraContainer.unshaded);

        objectsContainer = new Object();
        addChild(objectsContainer);

        for(entity in grid.allEntities)
            AddAvatar(entity.avatarClass, entity);

        OnResize();
    }

    public function Initialize()
    {
        for(avatar in avatars)
            avatar.Initialize();

        auraContainer.Initialize();
        waterContainer.Initialize();
    }

    public function OnResize(focus:{x:Int, y:Int, w:Int, h:Int} = null)
    {
        var x = (focus == null ? 0 : focus.x) * PixelsPerTile;
        var y = (focus == null ? 0 : focus.y) * PixelsPerTile;
        var w = (focus == null ? grid.width : focus.w) * PixelsPerTile;
        var h = (focus == null ? grid.length : focus.h) * PixelsPerTile;
        
        var scaleX = Main.inst.s2d.width / (w + PixelsPerTile * 2);
        var scaleY = Main.inst.s2d.height / (h + PixelsPerTile * 2);
        
        var scale = Math.min(scaleX, scaleY);
        
        this.scaleX = scale;
        this.scaleY = scale;

        this.x = (Main.inst.s2d.width - w * scale) / 2 - (x * scale);
        this.y = (Main.inst.s2d.height - h * scale) / 2 - (y * scale);

        waterContainer.x = -this.x / scale;
        waterContainer.y = -this.y / scale;
    }

    public function PanCamera()
    {
        var tm = Main.inst.tweenManager;

        var w = grid.width * PixelsPerTile;
        var h = grid.length * PixelsPerTile;
        
        var scaleX = Main.inst.s2d.width / (w + PixelsPerTile * 2);
        var scaleY = Main.inst.s2d.height / (h + PixelsPerTile * 2);
        
        var scale = Math.min(scaleX, scaleY);
        
        var x = (Main.inst.s2d.width - w * scale) / 2;
        var y = (Main.inst.s2d.height - h * scale) / 2;

        var tween = tm.animateTo(this, {scaleX: scale, scaleY: scale, x: x, y: y}, 1, slide.easing.Quad.easeInOut);
        tween.onUpdate(() -> {
            waterContainer.x = -this.x / this.scaleX;
            waterContainer.y = -this.y / this.scaleY;
        });
        tween.start();
    }

    public function AddAvatar(avatarClass:Class<BaseAvatar>, entity:BaseEntity)
    {
        var avatar = Type.createInstance(avatarClass, [entity]);

        if(avatar != null)
        {
            avatars.push(avatar);

            if(entity is ObjectEntity)
                objectsContainer.addChild(avatar);
            else if(entity is FloorEntity)
                floorContainer.addChild(avatar);

            if(avatar is BasicAvatar)
            {
                var aa = Type.createInstance(avatarClass, [entity, true, cast(avatar, BasicAvatar).addDecoration]);
                altFloorContainer.addChild(aa);
                avatars.push(aa);
            }
        }

        return avatar;
    }

    public function RemoveAvatar(avatar:BaseAvatar)
    {
        avatars.remove(avatar);
        avatar.remove();
    }
    
    public function update(dt:Float)
    {
        for(avatar in avatars)
            avatar.update(dt);

        objectsContainer.children.sort((a, b) -> (Math.round(a.y - b.y) == 0 ? a is PlayerAvatar ? 1 : b is PlayerAvatar ? -1 : 0 : Math.round(a.y - b.y)));
    }
}