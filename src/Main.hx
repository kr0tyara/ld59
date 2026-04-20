import slide.TweenManager;
import gfx.SpriteSheet;
import macros.ResTools;
import h2d.Font;
import hxd.Res;

#if js
import js.Browser;
import js.html.ProgressElement;
#end

class Main extends hxd.App 
{
    public static var inst:Main;

    public var tweenManager:TweenManager;
    
    private var saveManager:SaveManager;
    private var audioManager:AudioManager;
    private var inputManager:InputManager;

    private var game:Game;

    public static var sheet:SpriteSheet;
    public static var font:Font;

    private override function loadAssets(onLoaded:Void->Void)
    {
        macros.ResTools.initPakAuto(onLoaded, OnProgress);
    }

    private function OnProgress(p:Float)
    {
        #if js
        var percentage = cast(Browser.document.querySelector('#percentage'), ProgressElement);
        percentage.value = Math.floor(p * 100);
        #end

        trace('loading ${Math.floor(p * 100)}%');
    }

    private override function init() 
    {
        super.init();
        
        #if js
        var preloader = Browser.document.querySelector('#preloader');
        preloader.style.display = 'none';
        #end
    
        Data.load(Res.data.entry.getText());
        
        sheet = new SpriteSheet();
        for(frame in Main.sheet.MycBig.frames)
            frame.setCenterRatio(.5, .5);
        for(frame in Main.sheet.GraBig.frames)
            frame.setCenterRatio(.5, .5);
        for(frame in Main.sheet.WatBig.frames)
            frame.setCenterRatio(.5, .5);

        font = hxd.Res.fonts.font.toFont();
        font.resizeTo(32);

        s2d.defaultSmooth = true;

        tweenManager = new TweenManager();
        saveManager = new SaveManager();
        inputManager = new InputManager();
        audioManager = new AudioManager();

        engine.backgroundColor = 0x3b706a;
        
        game = new Game();
        s2d.addChild(game);
    }

    private override function onResize()
    {
        super.onResize();
        
        game.OnResize();
    }

    private override function update(dt:Float) 
    {
        super.update(dt);

        tweenManager.update(dt);

        inputManager.update(dt);
        game.update(dt);
    }

    public static function main()
    {
        inst = new Main();
    }
}
