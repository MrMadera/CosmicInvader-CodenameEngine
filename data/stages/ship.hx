import openfl.display.BlendMode;
importScript('data/scripts/dropshadow-effect');

function postCreate() {
    sprite_5.blend = BlendMode.ADD;
    sprite_4.blend = BlendMode.ADD;
    sprite_10.blend = BlendMode.ADD;

    for (char in [dad, boyfriend, gf]) {
        var dropShadow = getDropShadow(char);

        dropShadow.setAdjustColor(
            0,
            -10,
            0,
            0
        );
    }
}

function postUpdate(elapsed) {
    sprite_12.angle += 15 * elapsed;
}

var hasAppeared:Bool = false;
var hasAppeared2:Bool = false;
var hasAppeared3:Bool = false;
function measureHit(measure) {
    if(measure > 5)
    {
        if(FlxG.random.bool(10) && !hasAppeared && curSong.toLowerCase() == 'canopus')
        {
            hasAppeared = true;
            FlxTween.tween(sprite_12, {x: 2000}, FlxG.random.float(30, 45));
        }

        if(FlxG.random.bool(5) && !hasAppeared2 && curSong.toLowerCase() == 'canopus')
        {
            hasAppeared2 = true;
            FlxTween.tween(sprite_13, {x: 2000}, FlxG.random.float(30, 45));
        }

        if(FlxG.random.bool(2) && !hasAppeared3 && curSong.toLowerCase() == 'canopus')
        {
            hasAppeared3 = true;
            FlxTween.tween(sprite_14, {x: 2000}, FlxG.random.float(30, 45));
        }
    }
}