import flixel.tweens.FlxEase;
import flixel.tweens.FlxTween;

function postCreate() {

    blackScreen = new FlxSprite(-1000, -1000);
    blackScreen.makeGraphic(4000, 4000, 0xFF000000);
    blackScreen.cameras = [camHUD]; 
    insert(1000, blackScreen);
}

function stepHit(curStep) {
    
    if (curStep == 1) {
        FlxTween.tween(blackScreen, {alpha: 0}, 1.5, {ease: FlxEase.quadOut});
    }

}