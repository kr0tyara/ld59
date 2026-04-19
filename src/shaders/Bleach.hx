package shaders;
import h3d.shader.ScreenShader;

class Bleach extends h3d.shader.ScreenShader
{
    static var SRC = {
        @param var texture:Sampler2D;
        @param var targetColor:Vec4;
        @param var replacementColor:Vec4 = vec4(0, 0, 0, 0);

        function fragment()
        {
            var uv = input.uv;
            var color = texture.get(uv);

            var diff = distance(color.rgb, targetColor.rgb);
            if(diff < 0.01)
                color = replacementColor;

            pixelColor = color;
        }
    }
}