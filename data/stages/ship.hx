import openfl.display.BlendMode;

function postCreate() {
    sprite_5.blend = BlendMode.ADD;
    sprite_4.blend = BlendMode.ADD;
    sprite_10.blend = BlendMode.ADD;
}

function postUpdate(elapsed) {
    sprite_12.angle += 15 * elapsed;
}

var hasAppeared:Bool = false;
function beatHit(beat) {
    if(FlxG.random.bool(10) && !hasAppeared && curSong.toLowerCase() == 'ansky')
    {
        hasAppeared = true;
        FlxTween.tween(sprite_12, {x: 2000}, FlxG.random.float(30, 45));
    }
}