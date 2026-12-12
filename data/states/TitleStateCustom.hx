import funkin.options.OptionsMenu;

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

var selectedObj:FlxSprite;
var selectedObjOffset:Array<Float> = [-6, -6];

var koolShader:CustomShader;
function initMainMenu()
{
    koolShader = new CustomShader('liquid');
    koolShader.iTime = 0;
    koolShader.amount = 0.5;

    var bgColor = new FlxSprite();
    bgColor.makeGraphic(FlxG.width + 40, FlxG.height + 40, 0xFFDEDEDE);
    bgColor.screenCenter();
    add(bgColor);

    var bg = new FlxSprite();
    bg.makeGraphic(FlxG.width + 40, FlxG.height + 40, FlxColor.TRANSPARENT);
    bg.screenCenter();
    bg.shader = koolShader;
    add(bg);

    poloUp = new FlxSprite();
    poloUp.loadGraphic(Paths.image('menus/main/polo'));
    poloUp.flipY = true;
    poloUp.scrollFactor.set(0, 0);
    add(poloUp);

    poloDown = new FlxSprite();
    poloDown.loadGraphic(Paths.image('menus/main/polo'));
    poloDown.y = FlxG.height - poloDown.height;
    poloDown.scrollFactor.set(0, 0);
    add(poloDown);

    selectedObj = new FlxSprite();
    selectedObj.loadGraphic(Paths.image('menus/main/selectCapsule'));
    selectedObj.antialiasing = true;
    selectedObj.color = 0xFF00FFFF;
    add(selectedObj);

    mainMenuItemsGrp = new FlxTypedGroup<FlxSprite>();
    add(mainMenuItemsGrp);

    for(num => item in mainMenuItems)
    {
        var obj = new FlxSprite(40 + (320 * num), 130 + (170 * num));
        obj.frames = Paths.getSparrowAtlas('menus/main/' + item);
        obj.animation.addByPrefix('idle', item + '_normal', 24, false);
        obj.animation.addByPrefix('select', item + '_select', 24, false);
        obj.animation.play('idle', true);
        obj.ID = num;
        obj.antialiasing = true;
        mainMenuItemsGrp.add(obj);
    }
}

function postUpdate(elapsed)
{
    koolShader?.iTime += elapsed / 5;

    /*
    for(item in mainMenuItemsGrp)
    {
        var hudMousePos = FlxG.mouse.getScreenPosition();
        if(FlxG.mouse.overlaps(item))
        {
            item.animation.play('select');
            
            selectedObj.setPosition(item.x, item.y);
            selectedObj.alpha = FlxMath.lerp(selectedObj.alpha, 1, elapsed * 11);
            break;
        }
        else
        {
            item.animation.play('idle');
            selectedObj.alpha = FlxMath.lerp(selectedObj.alpha, 0, elapsed * 11);
        }
    }
    */

    scrollBehaviour(elapsed);

    var targetItem:FlxSprite = getOverlappedItem();
    if(targetItem != null)
    {
        targetItem.animation.play('select');
        
        selectedObj.setPosition(targetItem.x + selectedObjOffset[0], targetItem.y + selectedObjOffset[1]);
        selectedObj.alpha = FlxMath.lerp(selectedObj.alpha, 1, elapsed * 15);

        var mult:Float = FlxMath.lerp(selectedObj.scale.x, 1, elapsed * 14.5);
        selectedObj.scale.set(mult, mult);

        if(FlxG.mouse.justPressed)
        {
            itemInteract(mainMenuItems[targetItem.ID]);
        }
    }
    else
    {
        selectedObj.alpha = FlxMath.lerp(selectedObj.alpha, 0, elapsed * 15);

        var mult:Float = FlxMath.lerp(selectedObj.scale.x, 0.8, elapsed * 14.5);
        selectedObj.scale.set(mult, mult);
    }
}

function itemInteract(name:String)
{
    switch(name)
    {
        case 'songs': FlxG.switchState(new FreeplayState());
        case 'options': FlxG.switchState(new OptionsMenu());
        default: 
    }
}

var scrollMultiplier:Float = 3;
function scrollBehaviour(elapsed:Float)
{
    final hudMousePos = FlxG.mouse.getScreenPosition(FlxG.cameras.list[FlxG.cameras.list.length - 1]);

    var multX = (hudMousePos.x - (FlxG.width / 2)) / (FlxG.width / 2);
    var multY = (hudMousePos.y - (FlxG.height / 2)) / (FlxG.height / 2);

    FlxG.camera.scroll.x = FlxMath.lerp(FlxG.camera.scroll.x, (multX * scrollMultiplier), elapsed * 10);
    FlxG.camera.scroll.y = FlxMath.lerp(FlxG.camera.scroll.y, (multY * scrollMultiplier), elapsed * 10);
}

function getOverlappedItem():FlxSprite
{
    for(item in mainMenuItemsGrp)
    {
        // i will also update the anims here cuz im lazy
        if(FlxG.mouse.overlaps(item)) 
        {
            item.animation.play('select');
            return item;
        }
        else
        {
            item.animation.play('idle');
        }
    }
    return null;
}