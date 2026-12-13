import flixel.tweens.FlxEase;
import flixel.tweens.FlxTween;

function stepHit(curStep) {
    
    if (curStep == 256) {
        FlxTween.tween(stage.getSprite("sprite_18"), {x: 2600}, 20, {ease: FlxEase.quadOut});
    }

}