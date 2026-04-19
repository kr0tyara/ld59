package avatars;

import h3d.mat.Texture;
import h2d.filter.Outline;
import h2d.Object;

class Aura extends Object
{
    public var shaded:Object;
    public var unshaded:Object;

    public function new()
    {
        super();

        shaded = new Object(this);
        unshaded = new Object(this);

        var shaderA = new shaders.Bleach();
        shaderA.targetColor.set(0, 0, 0, 1);
        var shA = new h2d.filter.Shader(shaderA);

        var shaderB = new shaders.Bleach();
        shaderB.targetColor.set(1, 1, 1, 1);
        var shB = new h2d.filter.Shader(shaderB);

        shaded.filter = new h2d.filter.Group([
            shA,
            new Outline(4, 0x7033FF),
            shB
        ]);
    }

    public function Initialize()
    {
    }

    public function Add(child:Object, front:Bool, shade:Bool = true)
    {
        var container = shade ? shaded : unshaded;
        container.addChildAt(child, front ? container.numChildren : 0);
    }
}