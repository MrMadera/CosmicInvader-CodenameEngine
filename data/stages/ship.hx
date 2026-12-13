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
    sprite_13.angle += 15 * elapsed;
    sprite_14.angle += 15 * elapsed;
    sprite_15.angle += 15 * elapsed;
    sprite_16.angle += 15 * elapsed;
}

var hasAppeared:Bool = false;
var hasAppeared2:Bool = false;
var hasAppeared3:Bool = false;
var hasAppeared4:Bool = false;
var hasAppeared5:Bool = false;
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

        if(FlxG.random.bool(1) && !hasAppeared4 && curSong.toLowerCase() == 'canopus')
        {
            hasAppeared4 = true;
            FlxTween.tween(sprite_15, {x: 2000}, FlxG.random.float(30, 45));
        }

        if(FlxG.random.bool(0.5) && !hasAppeared5 && curSong.toLowerCase() == 'canopus')
        {
            hasAppeared5 = true;
            FlxTween.tween(sprite_16, {x: 2000}, FlxG.random.float(30, 45));
        }
    }
}

function stepHit(curStep) {
    
    if (curStep == 256 && curSong.toLowerCase() == 'canopus') {
        FlxTween.tween(sprite_18, {x: 2600}, 20, {ease: FlxEase.quadOut});
    }

}