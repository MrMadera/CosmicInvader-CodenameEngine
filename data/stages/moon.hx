import openfl.display.BlendMode;
import flixel.util.FlxAxes;
import flixel.addons.display.FlxBackdrop;

importScript('data/scripts/dropshadow-effect');

function postCreate() {
    sprite_8.blend = BlendMode.MULTIPLY;
    sprite_9.blend = BlendMode.ADD;

	gameOverSong = "gameOver-pico";
    lossSFX = "pico/pico-death";
    retrySFX = "pico/gameOverEnd-pico";

    for (char in [dad, boyfriend, gf]) {
        var dropShadow = getDropShadow(char);

        dropShadow.setAdjustColor(
            -30,
            -30,
            0,
            -30
        );
    }

    var fog = new FlxBackdrop(Paths.image('stages/moon/fog'), FlxAxes.X);
    fog.blend = BlendMode.ADD;
    fog.y = 650;
    fog.scale.set(1.1, 1.1);
    fog.updateHitbox();
    fog.antialiasing = true;
    fog.velocity.set(-55, 0);
    fog.scrollFactor.set(1.01, 1.01);
    add(fog);
}