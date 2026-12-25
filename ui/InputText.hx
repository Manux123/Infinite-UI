package ui;

import flixel.FlxCamera;
import flixel.FlxSprite;
import flixel.group.FlxSpriteGroup;
import flixel.text.FlxInputText;
import flixel.util.FlxColor;

class InputText extends FlxSpriteGroup {
	public var bg:FlxSprite;
	public var input(default, null):FlxInputText;

	public var text(get, set):String;
	public var hasFocus(get, never):Bool;
	public var onTextChange(get, never):Dynamic;
	public var onEnter(get, never):Dynamic;

	public function new(x:Float, y:Float, ?bgScale:Float = 0.6, ?fontSize:Int = 10, ?textColor:FlxColor = FlxColor.BLACK,
			?initialText:String = '', ?onChange:(String, String) -> Void) {
		super(x, y);

		bg = new FlxSprite(0, 0);
		bg.loadGraphic('${Utils.ASSETS}/inputText.png');
		bg.scale.set(bgScale, bgScale);
		bg.updateHitbox();
		add(bg);

		input = new FlxInputText(4, 1, Std.int(bg.width - 8), initialText, fontSize, textColor, FlxColor.TRANSPARENT);
		if (onChange != null)
			input.onTextChange.add(onChange);
		add(input);
	}

	override function set_cameras(value:Array<FlxCamera>):Array<FlxCamera> {
		var res = super.set_cameras(value);
		if (bg != null)
			bg.cameras = value;
		if (input != null)
			input.cameras = value;
		return res;
	}

	inline function get_text():String
		return input.text;

	inline function set_text(value:String):String
		return input.text = value;

	inline function get_hasFocus():Bool
		return input.hasFocus;

	inline function get_onTextChange()
		return input.onTextChange;

	inline function get_onEnter()
		return input.onEnter;
}