package ui;

import openfl.Assets;
import haxe.macro.Compiler;
import flixel.graphics.frames.FlxAtlasFrames;

typedef AtlasLoader = String->FlxAtlasFrames;

class Utils {
	public static final ASSETS:String = Compiler.getDefine('INFINITE_UI_ASSETS') ?? 'assets/infinite-ui';

	public static var font:String = null;
	public static var antialiasing:Bool = true;

	public static function loadAtlas(path:String) {
		return FlxAtlasFrames.fromSparrow(Assets.getBitmapData('$ASSETS/$path.png'), Assets.getText('$ASSETS/$path.xml'));
	}

	public static function roundGraphic(width:Float, height:Float, ?bound:Float = 12, ?color:flixel.util.FlxColor = 0xC80338):flixel.graphics.FlxGraphic {
		final w:Int = Math.ceil(width);
		final h:Int = Math.ceil(height);

		final shape:openfl.display.Shape = new openfl.display.Shape();

		shape.graphics.beginFill(color, 1.0);
		shape.graphics.drawRoundRect(0, 0, w, h, bound * 2, bound * 2);
		shape.graphics.endFill();

		final bitmap:openfl.display.BitmapData = new openfl.display.BitmapData(w, h, true, 0x00000000);
		bitmap.draw(shape);

		return flixel.graphics.FlxGraphic.fromBitmapData(bitmap);
	}
}
