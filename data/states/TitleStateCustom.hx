enum CurrentMenu
{
    TITLE;
    MAIN_MENU;
}

function create()
{
    initTitleState();
    initMainMenu();
}

function initTitleState()
{

}

var mainMenuItems:Array<String> = [
    'songs',
    'credits',
    'options'
];
var mainMenuItemsGrp:FlxTypedGroup<FlxSprite>;

var poloUp:FlxSprite;
var poloDown:FlxSprite;
function initMainMenu()
{
    poloUp = new FlxSprite();
    poloUp.loadGraphic(Paths.image('menus/main/polo'));
    poloUp.flipY = true;
    add(poloUp);

    poloDown = new FlxSprite();
    poloDown.loadGraphic(Paths.image('menus/main/polo'));
    poloDown.y = FlxG.height - poloDown.height;
    add(poloDown);

    mainMenuItemsGrp = new FlxTypedGroup<FlxSprite>();
    add(mainMenuItemsGrp);

    for(num => item in mainMenuItems)
    {
        var obj = new FlxSprite(40 + (320 * num), 130 + (170 * num));
        obj.frames = Paths.getSparrowAtlas('menus/main/' + item);
        obj.animation.addByPrefix('idle', item + '_normal', 24, false);
        obj.animation.addByPrefix('select', item + '_select', 24, false);
        obj.animation.play('idle', true);
        obj.antialiasing = true;
        add(obj);
    }
}