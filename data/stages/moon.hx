import openfl.display.BlendMode;
importScript('data/scripts/dropshadow-effect');

function postCreate() {
    sprite_8.blend = BlendMode.MULTIPLY;
    sprite_9.blend = BlendMode.ADD;

    for (char in [dad, boyfriend, gf]) {
        var dropShadow = getDropShadow(char);

        dropShadow.setAdjustColor(
            -30,
            -30,
            0,
            -30
        );
    }
}