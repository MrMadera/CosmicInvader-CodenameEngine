import funkin.options.OptionsMenu;
import openfl.display.BlendMode;

enum CurrentStatus
{
    ACTIVE;
    INACTIVE;
}

enum CurrentMenu
{
    TITLE;
    MAIN;
    FREEPLAY;
}

var currentMenu:CurrentMenu;
var currentStatus:CurrentStatus;
var blackBackgroundTOP:FlxSprite;
function create()
{
    switch(comeFrom)
    {
        case 'funkin.menus.TitleState':
            currentMenu = CurrentMenu.MAIN;
        case 'funkin.menus.MainMenuState':
            currentMenu = CurrentMenu.MAIN;
            trace('Set target menu to MAIN');
        case 'funkin.menus.FreeplayState':
            currentMenu = CurrentMenu.FREEPLAY;
            trace('Set target menu to FREEPLAY');
        default:
            trace('No target menu has been set! ' + comeFrom);
            currentMenu = CurrentMenu.MAIN;
    }
    currentStatus = CurrentStatus.ACTIVE;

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

    initTitleState();
    initMainMenu();
    initFreeplayMenu();

    blackBackgroundTOP = new FlxSprite();
    blackBackgroundTOP.makeGraphic(1500, 1000, 0xFF000000);
    blackBackgroundTOP.antialiasing = true;
    blackBackgroundTOP.screenCenter();
    blackBackgroundTOP.alpha = 0;
    add(blackBackgroundTOP);

    freeplayTextsAngle = curSelectedFreeplay * 120;
    freeplayTexts.angle = curSelectedFreeplay * 120;
}

function initTitleState()
{

}

var mainMenuItems:Array<String> = [
    'songs',
    'credits',
    'options'
];
var mainMenuItemsGrp:FlxTypedGroup<MainMenuObj>;

var poloUp:FlxSprite;
var poloDown:FlxSprite;

var selectedObj:FlxSprite;
var selectedObjOffset:Array<Float> = [-6, -6];

var iconRight:FlxSprite;
var iconLeft:FlxSprite;

var koolShader:CustomShader;
function initMainMenu()
{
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

    mainMenuItemsGrp = new FlxTypedGroup<MainMenuObj>();
    add(mainMenuItemsGrp);

    for(num => item in mainMenuItems)
    {
        var obj = new MainMenuObj(40 + (320 * num), 130 + (170 * num));
        obj.frames = Paths.getSparrowAtlas('menus/main/' + item);
        obj.animation.addByPrefix('idle', item + '_normal', 24, false);
        obj.animation.addByPrefix('select', item + '_select', 24, false);
        obj.animation.play('idle', true);
        obj.ID = num;
        obj.oY = obj.y;
        obj.antialiasing = true;
        mainMenuItemsGrp.add(obj);
    }

    prevItem = mainMenuItemsGrp.members[0];

    iconRight = new FlxSprite();
    iconRight.loadGraphic(Paths.image('menus/main/songsIcon'));
    iconRight.antialiasing = true;
    iconRight.x = FlxG.width - iconRight.width - 25;
    iconRight.y = poloUp.y + poloUp.height + 25;
    add(iconRight);
    
    iconLeft = new FlxSprite();
    iconLeft.loadGraphic(Paths.image('menus/main/songsIcon'));
    iconLeft.antialiasing = true;
    iconLeft.x = 25;
    iconLeft.y = poloDown.y - iconLeft.height - 25;
    add(iconLeft);

    if(currentMenu != CurrentMenu.MAIN)
    {
        selectedObj.alpha = 0;
        for(item in mainMenuItemsGrp)
        {
            item.alpha = 0;
        }
        iconRight.alpha = 0;
        iconLeft.alpha = 0;
    }
}

var whiteBackground:FlxSprite;
var blackBackground:FlxSprite;
var lights:FlxSprite;
var centerDisc:FlxSprite;
var bluThing:FlxSprite;
var wheel:FlxSprite;
var freeplayTexts:FlxSprite;
var characterIcon:FlxSprite;
function initFreeplayMenu()
{
    blackBackground = new FlxSprite();
    blackBackground.makeGraphic(1500, 1000, 0xFF000000);
    blackBackground.antialiasing = true;
    blackBackground.screenCenter();
    blackBackground.alpha = 0;
    add(blackBackground);

    whiteBackground = new FlxSprite();
    whiteBackground.makeGraphic(1500, 1000, 0xFFFFFFFF);
    whiteBackground.antialiasing = true;
    whiteBackground.screenCenter();
    whiteBackground.alpha = 0;
    add(whiteBackground);

    lights = new FlxSprite();
    lights.loadGraphic(Paths.image('menus/freeplay/lights'));
    lights.antialiasing = true;
    lights.screenCenter();
    add(lights);

    centerDisc = new FlxSprite();
    centerDisc.loadGraphic(Paths.image('menus/freeplay/disk'));
    centerDisc.antialiasing = true;
    centerDisc.screenCenter();
    add(centerDisc);

    wheel = new FlxSprite();
    wheel.loadGraphic(Paths.image('menus/freeplay/wheel'));
    wheel.antialiasing = true;
    wheel.screenCenter();
    add(wheel);

    bluThing = new FlxSprite();
    bluThing.loadGraphic(Paths.image('menus/freeplay/bluthing'));
    bluThing.antialiasing = true;
    bluThing.screenCenter();
    add(bluThing);

    freeplayTexts = new FlxSprite();
    freeplayTexts.loadGraphic(Paths.image('menus/freeplay/texts'));
    freeplayTexts.antialiasing = true;
    freeplayTexts.screenCenter();
    freeplayTexts.blend = BlendMode.MULTIPLY;
    freeplayTexts.alpha = 0.8;
    add(freeplayTexts);

    characterIcon = new FlxSprite();
    characterIcon.frames = Paths.getSparrowAtlas('menus/freeplay/icons/bf');
    characterIcon.animation.addByPrefix('idle', 'idle', 24, false);
    characterIcon.animation.addByPrefix('confirm', 'confirm', 24, false);
    characterIcon.animation.play('idle', true);
    characterIcon.scale.set(4, 4);
    characterIcon.updateHitbox();
    characterIcon.antialiasing = false;
    characterIcon.screenCenter();
    add(characterIcon);

    if(currentMenu != CurrentMenu.FREEPLAY)
    {
        lights.alpha = 0;
        centerDisc.alpha = 0;
        wheel.alpha = 0;
        bluThing.alpha = 0;
        freeplayTexts.alpha = 0;
        characterIcon.alpha = 0;
    }
}

var prevItem:MainMenuObj;
var justOverlapped:Bool = true;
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
    iconsAngle(elapsed);

    var targetItem:FlxSprite = getOverlappedItem();
    if(targetItem != null)
    {
        if(justOverlapped)
        {
            FlxG.sound.play(Paths.sound('menu-scroll'));
            justOverlapped = false;
        }

        if(prevItem.ID != targetItem.ID)
        {
            prevItem = targetItem;
            iconTargetAngle += 360;
            iconRight.loadGraphic(Paths.image('menus/main/' + mainMenuItems[targetItem.ID] + 'Icon'));
            iconLeft.loadGraphic(Paths.image('menus/main/' + mainMenuItems[targetItem.ID] + 'Icon'));
        }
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
        justOverlapped = true;
        selectedObj.alpha = FlxMath.lerp(selectedObj.alpha, 0, elapsed * 15);

        var mult:Float = FlxMath.lerp(selectedObj.scale.x, 0.8, elapsed * 14.5);
        selectedObj.scale.set(mult, mult);
    }

    handleFreeplayBehaviour(elapsed);

    if(controls.BACK)
    {
        switch(currentMenu)
        {
            case CurrentMenu.FREEPLAY:
                currentMenu = CurrentMenu.MAIN;

                hideFreeplayItems();
                showMainItems();
        }
    }
}

var freeplayTextsAngle:Float = 0;
function handleFreeplayBehaviour(elapsed:Float)
{
    if(currentMenu != CurrentMenu.FREEPLAY) return;

    if(controls.RIGHT_P)
    {
        changeSelection(1);
    }

    if(controls.LEFT_P)
    {
        changeSelection(-1);
    }

    if(controls.ACCEPT)
    {
        enterSongFreeplay();
    }

    freeplayTexts.angle = FlxMath.lerp(freeplayTexts.angle, freeplayTextsAngle, elapsed * 10);
}

public static var curSelectedFreeplay:Int = 0;
function changeSelection(change:Int = 0)
{
    if(change != 0) FlxG.sound.play(Paths.sound('menu-scroll'));

    trace('Changing selection... ' + change);
    switch(currentMenu)
    {
        case CurrentMenu.FREEPLAY:
            curSelectedFreeplay = FlxMath.wrap(curSelectedFreeplay + change, 0, 2);
            if(change > 0) freeplayTextsAngle += 120;
            else if(change < 0) freeplayTextsAngle -= 120;

        default:
    }
}

var songNames:Array<String> = [
    'ansky',
    'canopus',
    'planet-collapse'
];
function enterSongFreeplay()
{
    if(currentStatus != CurrentStatus.ACTIVE) return;
    
    currentStatus = CurrentStatus.INACTIVE;
    FlxG.sound.play(Paths.sound('menu-accept'));
    
    blackBackground.alpha = 0.45;
    whiteBackground.alpha = 1;

    FlxTween.tween(whiteBackground, {alpha: 0}, 1.3);

    new FlxTimer().start(0.9, function(tmr:FlxTimer)
    {
        FlxTween.tween(blackBackgroundTOP, {alpha: 1}, 0.8, {ease: FlxEase.quartIn});
        FlxTween.tween(FlxG.camera, {zoom: 1.25}, 0.8, {ease: FlxEase.quartIn, onComplete: function(twn:FlxTween)
        {
		    PlayState.loadSong(songNames[curSelectedFreeplay], 'hard', '', false, false);
            FlxG.switchState(new PlayState());
        }});
    });
}

var iconTargetAngle:Float = 0;
function iconsAngle(elapsed:Float)
{
    iconTargetAngle += elapsed * 9;

    iconLeft.angle = FlxMath.lerp(iconLeft.angle, iconTargetAngle, elapsed * 6);
    iconRight.angle = FlxMath.lerp(iconRight.angle, -iconTargetAngle, elapsed * 6);
    centerDisc.angle = FlxMath.lerp(centerDisc.angle, iconTargetAngle * 1.2, elapsed * 6);
}

function itemInteract(name:String)
{
    FlxG.sound.play(Paths.sound('menu-accept'));
    iconTargetAngle += 360;

    switch(name)
    {
        case 'songs': 
            //FlxG.switchState(new FreeplayState());
            currentMenu = CurrentMenu.FREEPLAY;

            FlxTween.tween(iconLeft, {x: -iconLeft.width}, 0.6, {ease: FlxEase.quartOut});
            FlxTween.tween(iconRight, {x: FlxG.width}, 0.6, {ease: FlxEase.quartOut});

            hideMainItems();
            showFreeplayItems();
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
    if(currentMenu != CurrentMenu.MAIN) return null;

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

function showMainItems()
{
    for(item in mainMenuItemsGrp)
    {
        FlxTween.tween(item, {alpha: 1, y: item.oY}, 0.65, {ease: FlxEase.quartOut});
    }
}

function hideMainItems()
{
    for(item in mainMenuItemsGrp)
    {
        FlxTween.tween(item, {alpha: 0, y: item.oY - 10}, 0.65, {ease: FlxEase.quartOut});
    }
}

function hideFreeplayItems()
{
    FlxTween.tween(lights, {alpha: 0}, 0.65, {ease: FlxEase.quartOut});
    FlxTween.tween(centerDisc, {alpha: 0}, 0.65, {ease: FlxEase.quartOut});
    FlxTween.tween(wheel, {alpha: 0}, 0.65, {ease: FlxEase.quartOut});
    FlxTween.tween(bluThing, {alpha: 0}, 0.65, {ease: FlxEase.quartOut});
    FlxTween.tween(freeplayTexts, {alpha: 0}, 0.65, {ease: FlxEase.quartOut});
    FlxTween.tween(characterIcon, {alpha: 0}, 0.65, {ease: FlxEase.quartOut});
}

function showFreeplayItems()
{
    FlxTween.tween(lights, {alpha: 1}, 0.65, {ease: FlxEase.quartOut});
    FlxTween.tween(centerDisc, {alpha: 1}, 0.65, {ease: FlxEase.quartOut});
    FlxTween.tween(wheel, {alpha: 1}, 0.65, {ease: FlxEase.quartOut});
    FlxTween.tween(bluThing, {alpha: 1}, 0.65, {ease: FlxEase.quartOut});
    FlxTween.tween(freeplayTexts, {alpha: 0.8}, 0.65, {ease: FlxEase.quartOut});
    FlxTween.tween(characterIcon, {alpha: 1}, 0.65, {ease: FlxEase.quartOut});
}

class MainMenuObj extends FlxSprite
{
    public var oY:Float = 0;
    public function new(x:Float = 0, y:Float = 0)
    {
        super(x, y);
    }
}