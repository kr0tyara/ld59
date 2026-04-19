package avatars;

import h2d.filter.Outline;
import h2d.Object;

class Aura extends Object
{
    public function new()
    {
        super();

        var shaderA = new shaders.Bleach();
        shaderA.targetColor.set(0, 0, 0, 1);
        var shA = new h2d.filter.Shader(shaderA);

        var shaderB = new shaders.Bleach();
        shaderB.targetColor.set(1, 1, 1, 1);
        var shB = new h2d.filter.Shader(shaderB);

        this.filter = new h2d.filter.Group([
            shA,
            new Outline(4, 0x7033FF),
            shB
        ]);

    }
}