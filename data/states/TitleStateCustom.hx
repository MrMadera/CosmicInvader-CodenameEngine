import funkin.options.OptionsMenu;
import openfl.display.BlendMode;
import funkin.backend.week.Week;
import funkin.editors.EditorPicker;
import funkin.savedata.FunkinSave;
import funkin.menus.ModSwitchMenu;
import flixel.addons.transition.FlxTransitionableState;
import hxvlc.flixel.FlxVideoSprite;

var wiggleShader:CustomShader = new CustomShader('boiling');
var boilingTime:Float = 0;

enum CurrentStatus
{
    ACTIVE;
    INACTIVE;
}

enum CurrentMenu
{
    VIDEO;
    TITLE;
    MAIN;
    SONGS;
    FREEPLAY;
    CREDITS;
}

var currentMenu:CurrentMenu;
var currentStatus:CurrentStatus;
var bgColor:FlxSprite;
var blackBackgroundTOP:FlxSprite;

var creditsArr:Array<Dynamic> = [
    ['gBv2209', 'Artist, Animator, Musician, Charter, Coder', [0, 0]],
    ['Heromax', 'Artist, Animator, Charter', [40, 0]],
    ['Mr. Madera', 'Coder, Charter, SFX', [0, 0]],
    ['CloudyWave', 'Musician, Charter', [5, 0]],
    ['E1000', 'Artist, Charter', [70, 0]]
];

function preCreate()
{
    FlxTransitionableState.skipTransIn = true;
    FlxTransitionableState.skipTransOut = true;
}

function create()
{
    switch(comeFrom)
    {
        case 'funkin.menus.TitleState':
            currentMenu = CurrentMenu.VIDEO;
        case 'funkin.menus.MainMenuState':
            currentMenu = CurrentMenu.MAIN;
            trace('Set target menu to MAIN');
        case 'funkin.menus.FreeplayState':
            currentMenu = CurrentMenu.FREEPLAY;
            trace('Set target menu to FREEPLAY');
        case 'funkin.menus.StoryMenuState':
            currentMenu = CurrentMenu.SONGS;
            trace('Set target menu to SONGS');
        default:
            trace('No target menu has been set! ' + comeFrom);
            currentMenu = CurrentMenu.MAIN;
    }
    currentStatus = CurrentStatus.ACTIVE;

    if(currentMenu != CurrentMenu.VIDEO)
    {
        FlxG.sound.playMusic(Paths.music('freakyMenu'), 0);
        FlxG.sound.music.fadeIn(2, 0, 0.55);
    }

    koolShader = new CustomShader('liquid');
    koolShader.iTime = 0;
    koolShader.amount = 0.5;

    bgColor = new FlxSprite();
    bgColor.makeGraphic(FlxG.width + 40, FlxG.height + 40, 0xFFDEDEDE);
    bgColor.screenCenter();
    bgColor.color = 0xFFFFFFFF;
    add(bgColor);

    var bg = new FlxSprite();
    bg.makeGraphic(FlxG.width + 40, FlxG.height + 40, FlxColor.TRANSPARENT);
    bg.screenCenter();
    bg.shader = koolShader;
    add(bg);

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

    initTitleState();
    initMainMenu();
    initSongsMenu();
    initFreeplayMenu();
    initCreditsMenu();

    poloUp = new FlxSprite();
    poloUp.loadGraphic(Paths.image('menus/main/polo'));
    poloUp.flipY = true;
    poloUp.scrollFactor.set(0, 0);
    add(poloUp);

    poloDown = new FlxSprite();
    poloDown.loadGraphic(Paths.image('menus/main/polo'));
    poloDown.y = FlxG.height - poloDown.height;
    poloDown.flipX = true;
    poloDown.scrollFactor.set(0, 0);
    add(poloDown);

    blackBackgroundTOP = new FlxSprite();
    blackBackgroundTOP.makeGraphic(1500, 1000, 0xFF000000);
    blackBackgroundTOP.antialiasing = true;
    blackBackgroundTOP.screenCenter();
    blackBackgroundTOP.alpha = currentMenu == CurrentMenu.VIDEO ? 1 : 0;
    add(blackBackgroundTOP);
    
    iconRight.y = poloUp.y + poloUp.height + 25;
    iconLeft.y = poloDown.y - iconLeft.height - 25;

    freeplayTextsAngle = curSelectedFreeplay * 120;
    freeplayTexts.angle = curSelectedFreeplay * 120;

    if(currentMenu == CurrentMenu.VIDEO)
    {
        currentStatus = CurrentStatus.INACTIVE;
        currentMenu = CurrentMenu.VIDEO;

        var video:FlxVideoSprite = new FlxVideoSprite(0, 0);
        video.antialiasing = true;
        video.scrollFactor.set(0, 0);
        video.bitmap.onFormatSetup.add(function():Void
        {
            if (video.bitmap != null && video.bitmap.bitmapData != null)
            {
                final scale:Float = Math.min(FlxG.width / video.bitmap.bitmapData.width, FlxG.height / video.bitmap.bitmapData.height);

                video.setGraphicSize(video.bitmap.bitmapData.width * scale, video.bitmap.bitmapData.height * scale);
                video.updateHitbox();
                video.screenCenter();
            }
        });
        video.bitmap.onEndReached.add(function()
        {
            startTitle();
            video.destroy();
        });
        add(video);

        if (video.load(Paths.video("intro")))
            new FlxTimer().start(0.001, (_) -> video.play());
    }
}

var logo:FlxSprite;
function initTitleState()
{
    logo = new FlxSprite();
    logo.loadGraphic(Paths.image('menus/title/logo'));
    logo.antialiasing = true;
    logo.alpha = 0;
    logo.scale.set(0.75, 0.75);
    logo.updateHitbox();
    logo.screenCenter();
    logo.shader = wiggleShader;
    add(logo);

    if(currentMenu != CurrentMenu.TITLE)
    {
        logo.alpha = 0;
    }
}

function startTitle()
{
    currentStatus = CurrentStatus.ACTIVE;
    currentMenu = CurrentMenu.TITLE;

    new FlxTimer().start(0.001, (_) -> {
        FlxG.sound.playMusic(Paths.music('freakyMenu'), 0);
        FlxG.sound.music.fadeIn(2, 0, 0.55);
    });

    FlxTween.tween(blackBackgroundTOP, {alpha: 0}, 0.55);

    logo.y += 30;
    FlxTween.tween(logo, {alpha: 1, y: logo.y - 30}, 0.65, {ease: FlxEase.quartOut, onComplete: function(twn:FlxTween)
    {
        FlxTween.tween(logo, {y: logo.y - 4}, 2, {ease: FlxEase.smoothStepInOut, type: 4});
        FlxTween.tween(logo, {angle: 1}, 3, {ease: FlxEase.smootherStepInOut, type: 4});
    }});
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
    add(iconRight);
    
    iconLeft = new FlxSprite();
    iconLeft.loadGraphic(Paths.image('menus/main/songsIcon'));
    iconLeft.antialiasing = true;
    iconLeft.x = 25;
    add(iconLeft);

    if(currentMenu != CurrentMenu.MAIN)
    {
        selectedObj.alpha = 0;
        for(item in mainMenuItemsGrp)
        {
            item.alpha = 0;
        }
        iconRight.x = FlxG.width + 20;
        iconLeft.x = -iconLeft.width - 20;
    }
}

var storyItem:FlxSprite;
var freeplayItem:FlxSprite;
function initSongsMenu()
{
    storyItem = new FlxSprite();
    storyItem.loadGraphic(Paths.image('menus/songs/story'));
    storyItem.screenCenter();
    storyItem.y += 100;
    storyItem.x += -140;
    storyItem.antialiasing = true;
    add(storyItem);

    freeplayItem = new FlxSprite();
    freeplayItem.loadGraphic(Paths.image('menus/songs/freeplay'));
    freeplayItem.screenCenter();
    freeplayItem.y += 100;
    freeplayItem.x += 140;
    freeplayItem.antialiasing = true;
    add(freeplayItem);

    if(currentMenu != CurrentMenu.SONGS)
    {
        storyItem.alpha = 0;
        freeplayItem.alpha = 0;
    }
    else
    {
        var songsItem = mainMenuItemsGrp.members[0];
        if(songsItem != null)
        {
            songsItem.x = FlxG.width / 2 - songsItem.width / 2;
            songsItem.alpha = 1;
        }
    }
}

var whiteBackground:FlxSprite;
var blackBackground:FlxSprite;
var pressCToChange:FlxText;
var infoTabFreeplay:FlxSprite;
var infoTxt:FlxText;
var characterRender:FlxSprite;
var lights:FlxSprite;
var centerDisc:FlxSprite;
var bluThing:FlxSprite;
var wheel:FlxSprite;
var freeplayTexts:FlxSprite;
var characterIcon:FlxSprite;

var characterIconTimer:FlxTimer;
function initFreeplayMenu()
{
    pressCToChange = new FlxText(70, 0, FlxG.width, 'Press C to change character');
    pressCToChange.setFormat(Paths.font('GAU_pop_magic.ttf'), 24, 0xFFFFFFFF, "center");
    pressCToChange.antialiasing = true;
    pressCToChange.screenCenter();
    pressCToChange.y = FlxG.height - pressCToChange.height - 90;
    add(pressCToChange);

    FlxTween.tween(pressCToChange, {y: pressCToChange.y - 15}, 1.8, {ease: FlxEase.smoothStepInOut, type: 4});
    
    infoTabFreeplay = new FlxSprite();
    infoTabFreeplay.loadGraphic(Paths.image('menus/freeplay/infoTab'));
    infoTabFreeplay.screenCenter();
    infoTabFreeplay.antialiasing = true;
    infoTabFreeplay.x = 65;
    infoTabFreeplay.shader = wiggleShader;
    add(infoTabFreeplay);

    infoTxt = new FlxText(70, infoTabFreeplay.y + 10, infoTabFreeplay.width - 10, 'Song');
    infoTxt.setFormat(Paths.font('GAU_pop_magic.ttf'), 20, 0xFFFFFFFF, "center");
    infoTxt.antialiasing = true;
    add(infoTxt);

    boilingTime = FlxG.random.float(-100, 100);
    wiggleShader.uInterval = 0.3;
    wiggleShader.uStrength = 0.004;
    wiggleShader.iTime = boilingTime;

    characterRender = new FlxSprite();
    characterRender.loadGraphic(Paths.image('menus/freeplay/bf'));
    characterRender.screenCenter();
    characterRender.antialiasing = true;
    characterRender.x = FlxG.width - characterRender.width + 150;
    characterRender.shader = wiggleShader;
    add(characterRender);

    lights = new FlxSprite();
    lights.loadGraphic(Paths.image('menus/freeplay/lights'));
    lights.antialiasing = true;
    lights.screenCenter();
    lights.color = characterName == 'bf' ? 0xFF00FFFF : 0xFF1CFF00;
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
    characterIcon.animation.addByPrefix('idle', 'idle', 3, false);
    characterIcon.animation.addByPrefix('confirm', 'confirm', 3, false);
    characterIcon.animation.play('idle', true);
    characterIcon.scale.set(4, 4);
    characterIcon.updateHitbox();
    characterIcon.antialiasing = false;
    characterIcon.screenCenter();
    add(characterIcon);

    characterIconTimer = new FlxTimer().start(1, function(tmr:FlxTimer)
    {
        if(characterIcon != null) characterIcon.angle = characterIcon.angle == -1 ? 1 : -1;
    }, 0);

    if(currentMenu != CurrentMenu.FREEPLAY)
    {
        lights.alpha = 0;
        infoTabFreeplay.alpha = 0;
        infoTxt.alpha = 0;
        pressCToChange.alpha = 0;
        characterRender.alpha = 0;
        centerDisc.alpha = 0;
        wheel.alpha = 0;
        bluThing.alpha = 0;
        freeplayTexts.alpha = 0;
        characterIcon.alpha = 0;
    }
    else 
    {
        changeCharacter(characterName, true);
    }
}

var infoTabCredits:FlxSprite;
var infoTxtCredits:FlxText;
var creditsCharacter:CreditsCharacter;
function initCreditsMenu()
{
    infoTabCredits = new FlxSprite();
    infoTabCredits.loadGraphic(Paths.image('menus/freeplay/infoTab'));
    infoTabCredits.screenCenter();
    infoTabCredits.antialiasing = true;
    infoTabCredits.x += 265;
    infoTabCredits.y += 60;
    infoTabCredits.shader = wiggleShader;
    add(infoTabCredits);

    infoTxtCredits = new FlxText(infoTabCredits.x + 5, infoTabCredits.y + 5, infoTabCredits.width - 10, '', 12);
    infoTxtCredits.setFormat(Paths.font('GAU_pop_magic.ttf'), 20, 0xFFFFFFFF, "center");
    infoTxtCredits.antialiasing = true;
    add(infoTxtCredits);

    creditsCharacter = new CreditsCharacter();
    creditsCharacter.loadGraphic(Paths.image('menus/credits/gbv2209'));
    creditsCharacter.antialiasing = true;
    creditsCharacter.screenCenter();
    creditsCharacter.x += -130;
    creditsCharacter.y += 45;
    creditsCharacter.shader = wiggleShader;
    add(creditsCharacter);

    creditsCharacter.oY = creditsCharacter.y;

    if(currentMenu != CurrentMenu.CREDITS)
    {
        infoTabCredits.alpha = 0;
        infoTxtCredits.alpha = 0;
        creditsCharacter.alpha = 0;
    }
}

var prevItem:MainMenuObj;
var justOverlapped:Bool = true;
function postUpdate(elapsed)
{
    koolShader?.iTime += elapsed / 5;

    boilingTime += elapsed;
    wiggleShader.iTime = boilingTime;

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
        if(currentStatus != CurrentStatus.ACTIVE) return;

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

    handleTitleBehaviour(elapsed);
    handleSongsBehaviour(elapsed);
    handleFreeplayBehaviour(elapsed);
    handleCreditsBehaviour(elapsed);

    if(controls.BACK)
    {
        if(currentStatus == CurrentStatus.INACTIVE) return;

        switch(currentMenu)
        {
            case CurrentMenu.FREEPLAY:

                FlxG.sound.play(Paths.sound('menu-cancel'));
                currentMenu = CurrentMenu.SONGS;

                var songsItem = mainMenuItemsGrp.members[0];
                if(songsItem != null)
                {
                    songsItem.x = FlxG.width / 2 - songsItem.width / 2;
                }

                hideFreeplayItems();
                showSongsItems();
                showMainItems([1, 2]);

                FlxTween.color(bgColor, 0.4, bgColor.color, 0xFFFFFFFF);
            case CurrentMenu.SONGS:
                FlxG.sound.play(Paths.sound('menu-cancel'));
                currentMenu = CurrentMenu.MAIN;
                    
                hideSongsItems();
                showMainItems();

                var songsItem = mainMenuItemsGrp.members[0];
                if(songsItem != null)
                {
                    FlxTween.tween(songsItem, {x: 40}, 0.4, {ease: FlxEase.quartOut});
                }

                FlxTween.cancelTweensOf(iconLeft);
                FlxTween.cancelTweensOf(iconRight);

                FlxTween.tween(iconLeft, {x: 25}, 0.6, {ease: FlxEase.quartOut});
                FlxTween.tween(iconRight, {x: FlxG.width - iconRight.width - 25}, 0.6, {ease: FlxEase.quartOut});
            case CurrentMenu.CREDITS:
                FlxG.sound.play(Paths.sound('menu-cancel'));
                currentMenu = CurrentMenu.MAIN;
                    
                hideCreditsItems();
                showMainItems();

                var creditsItem = mainMenuItemsGrp.members[1];
                if(creditsItem != null)
                {
                    FlxTween.tween(creditsItem, {x: 360, y: 300}, 0.4, {ease: FlxEase.quartOut});
                }

                FlxTween.cancelTweensOf(iconLeft);
                FlxTween.cancelTweensOf(iconRight);

                FlxTween.tween(iconLeft, {x: 25}, 0.6, {ease: FlxEase.quartOut});
                FlxTween.tween(iconRight, {x: FlxG.width - iconRight.width - 25}, 0.6, {ease: FlxEase.quartOut});
        }
    }

    if (controls.SWITCHMOD || FlxG.keys.justPressed.SEVEN && currentStatus == CurrentStatus.ACTIVE)
    {
        persistentUpdate = false;
        persistentDraw = true;
        openSubState(controls.SWITCHMOD ? new ModSwitchMenu() : new EditorPicker());
    }

}

function handleTitleBehaviour(elapsed:Float)
{
    if(currentMenu != CurrentMenu.TITLE) return;

    if(controls.ACCEPT)
    {
        currentStatus = CurrentStatus.INACTIVE;
        FlxG.sound.play(Paths.sound('menu-accept-special'));

        whiteBackground.alpha = 1;
        FlxTween.tween(whiteBackground, {alpha: 0}, 0.65);
        
        FlxTween.cancelTweensOf(logo);
        FlxTween.tween(logo, {alpha: 0, y: logo.y - 45}, 0.8, {ease: FlxEase.quartOut});

        currentMenu = CurrentMenu.MAIN;

        new FlxTimer().start(0.5, function(tmr:FlxTimer)
        {
            FlxTween.tween(iconLeft, {x: 25}, 0.67, {ease: FlxEase.quartOut});
            FlxTween.tween(iconRight, {x: FlxG.width - iconRight.width - 25}, 0.67, {ease: FlxEase.quartOut});

            showMainItems();
            currentStatus = CurrentStatus.ACTIVE;
        });
    }
}

var justOverlapedSongsStory:Bool = true;
var justOverlapedSongsFreeplay:Bool = true;
var storyItemScale:Float = 1;
var freeplayItemScale:Float = 1;
function handleSongsBehaviour(elapsed:Float)
{
    if(currentStatus != CurrentStatus.ACTIVE) return;
    if(currentMenu != CurrentMenu.SONGS) return;

    if(FlxG.mouse.overlaps(storyItem))
    {
        if(justOverlapedSongsStory)
        {
            justOverlapedSongsStory = false;
            FlxG.sound.play(Paths.sound('menu-scroll'));
        }

        storyItemScale = 1.05;
        if(FlxG.mouse.justPressed)
        {
            enterSongStory();
        }
    }
    else
    {
        justOverlapedSongsStory = true;
        storyItemScale = 1;
    }

    if(FlxG.mouse.overlaps(freeplayItem))
    {
        if(justOverlapedSongsFreeplay)
        {
            justOverlapedSongsFreeplay = false;
            FlxG.sound.play(Paths.sound('menu-scroll'));
        }

        freeplayItemScale = 1.05;
        if(FlxG.mouse.justPressed)
        {
            itemInteract('freeplay');
        }
    }
    else
    {
        justOverlapedSongsFreeplay = true;
        freeplayItemScale = 1;
    }

    var storyMult = FlxMath.lerp(storyItem.scale.x, storyItemScale, elapsed * 10);
    storyItem.scale.set(storyMult, storyMult);

    var freeplayMult = FlxMath.lerp(freeplayItem.scale.x, freeplayItemScale, elapsed * 10);
    freeplayItem.scale.set(freeplayMult, freeplayMult);
}

var freeplayTextsAngle:Float = 0;
public static var characterName:String = 'bf';
function handleFreeplayBehaviour(elapsed:Float)
{
    freeplayTexts.angle = FlxMath.lerp(freeplayTexts.angle, freeplayTextsAngle, elapsed * 10);

    if(currentStatus != CurrentStatus.ACTIVE) return;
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

    if(FlxG.keys.justPressed.C)
    {
        changeCharacter(characterName == 'bf' ? 'pico' : 'bf');
    }
}

function handleCreditsBehaviour(elapsed:Float)
{
    if(currentMenu != CurrentMenu.CREDITS) return;

    if(controls.UP_P)
    {
        changeSelection(-1);
    }

    if(controls.DOWN_P)
    {
        changeSelection(1);
    }
}

public static var curSelectedCredits:Int = 0;
public static var curSelectedFreeplay:Int = 0;
function changeSelection(change:Int = 0)
{
    if(currentStatus != CurrentStatus.ACTIVE) return;

    if(change != 0) FlxG.sound.play(Paths.sound('menu-scroll'));

    trace('Changing selection... ' + change);
    switch(currentMenu)
    {
        case CurrentMenu.FREEPLAY:
            curSelectedFreeplay = FlxMath.wrap(curSelectedFreeplay + change, 0, 2);
            if(change > 0) freeplayTextsAngle += 120;
            else if(change < 0) freeplayTextsAngle -= 120;
        case CurrentMenu.CREDITS:
            curSelectedCredits = FlxMath.wrap(curSelectedCredits + change, 0, creditsArr.length - 1);
            infoTxtCredits.text = creditsArr[curSelectedCredits][0] + '\n' + creditsArr[curSelectedCredits][1];

            FlxTween.cancelTweensOf(creditsCharacter);

            creditsCharacter.loadGraphic(Paths.image('menus/credits/' + creditsArr[curSelectedCredits][0].toLowerCase()));
            creditsCharacter.alpha = 0;

            creditsCharacter.y += change > 0 ? 30 : -30;
            creditsCharacter.offset.set(creditsArr[curSelectedCredits][2][0], creditsArr[curSelectedCredits][2][1]);

            FlxTween.tween(creditsCharacter, {alpha: 1, y: creditsCharacter.oY}, 0.4, {ease: FlxEase.quartOut});
        default:
    }

    var saveData = FunkinSave.getSongHighscore(songNames[curSelectedFreeplay], 'hard', characterName == 'pico' ? 'pico' : '', []);
    var score = saveData.score;

    infoTxt.text = '- ' + songNames[curSelectedFreeplay].toUpperCase() + ' -\n\nCloudyWave\n\nScore: ' + score;
}

var songNames:Array<String> = [
    'ansky',
    'canopus',
    'planet collapse'
];
function enterSongFreeplay()
{
    if(currentStatus != CurrentStatus.ACTIVE) return;
    
    currentStatus = CurrentStatus.INACTIVE;
    FlxG.sound.play(Paths.sound('menu-accept-special'));
    FlxG.sound.music.fadeOut(0.35);
    
    blackBackground.alpha = 0.45;
    whiteBackground.alpha = 1;

    characterIcon.animation.play('confirm', true);

    FlxTween.tween(whiteBackground, {alpha: 0}, 0.67);

    new FlxTimer().start(0.3, function(tmr:FlxTimer)
    {
        FlxTween.tween(blackBackgroundTOP, {alpha: 1}, 0.67, {ease: FlxEase.quartIn});
        FlxTween.tween(FlxG.camera, {zoom: 1.25}, 0.67, {ease: FlxEase.quartIn, onComplete: function(twn:FlxTween)
        {
            if(characterIconTimer != null) characterIconTimer?.cancel();
		    PlayState.loadSong(songNames[curSelectedFreeplay], 'hard', characterName == 'pico' ? 'pico' : '', false, false);
            FlxG.switchState(new PlayState());
        }});
    });
}

function enterSongStory()
{
    if(currentStatus != CurrentStatus.ACTIVE) return;
    
    currentStatus = CurrentStatus.INACTIVE;
    FlxG.sound.play(Paths.sound('menu-accept'));
    FlxG.sound.music.fadeOut(0.55);
    
    blackBackground.alpha = 0.45;
    whiteBackground.alpha = 1;

    FlxTween.tween(whiteBackground, {alpha: 0}, 0.67);

    new FlxTimer().start(0.54, function(tmr:FlxTimer)
    {
        FlxTween.tween(blackBackgroundTOP, {alpha: 1}, 0.73, {ease: FlxEase.quartIn});
        FlxTween.tween(FlxG.camera, {zoom: 1.25}, 0.8, {ease: FlxEase.quartIn, onComplete: function(twn:FlxTween)
        {
            characterIconTimer?.cancel();
            PlayState.loadWeek(Week.loadWeek('taikoWeek', false), 'hard');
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
            currentMenu = CurrentMenu.SONGS;

            FlxTween.cancelTweensOf(iconLeft);
            FlxTween.cancelTweensOf(iconRight);

            FlxTween.tween(iconLeft, {x: -iconLeft.width - 20}, 0.6, {ease: FlxEase.quartOut});
            FlxTween.tween(iconRight, {x: FlxG.width + 20}, 0.6, {ease: FlxEase.quartOut});

            hideMainItems([0]);
            showSongsItems();

            var songsItem = mainMenuItemsGrp.members[0];
            if(songsItem != null)
            {
                FlxTween.tween(songsItem, {x: FlxG.width / 2 - songsItem.width / 2}, 0.4, {ease: FlxEase.quartOut});
                songsItem.animation.play('idle', true);
            }
        case 'freeplay':
            currentMenu = CurrentMenu.FREEPLAY;

            hideMainItems();
            hideSongsItems();
            showFreeplayItems();

            changeCharacter(characterName, true);
        case 'credits':
            currentMenu = CurrentMenu.CREDITS;

            FlxTween.tween(iconLeft, {x: -iconLeft.width - 20}, 0.6, {ease: FlxEase.quartOut});
            FlxTween.tween(iconRight, {x: FlxG.width + 20}, 0.6, {ease: FlxEase.quartOut});

            hideMainItems([1]);
            showCreditsItems();

            var creditsItem = mainMenuItemsGrp.members[1];
            if(creditsItem != null)
            {
                FlxTween.tween(creditsItem, {x: FlxG.width / 2 - creditsItem.width / 2, y: 80}, 0.4, {ease: FlxEase.quartOut});
                creditsItem.animation.play('idle', true);
            }

            changeSelection();
        case 'options':
            characterIconTimer?.cancel();
            FlxG.switchState(new OptionsMenu());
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

function showMainItems(excludeItemWithID:Array<Int> = [])
{
    for(item in mainMenuItemsGrp)
    {
        FlxTween.cancelTweensOf(item);
        if(excludeItemWithID != null)
        {
            var exclude:Bool = false;
            for(id in excludeItemWithID)
            {
                if(item.ID == id) exclude = true;
            }
            if(exclude) continue;
        }
        FlxTween.tween(item, {alpha: 1, y: item.oY}, 0.65, {ease: FlxEase.quartOut});
    }
}

function hideMainItems(excludeItemWithID:Array<Int> = [])
{
    for(item in mainMenuItemsGrp)
    {
        FlxTween.cancelTweensOf(item);
        if(excludeItemWithID != null)
        {
            var exclude:Bool = false;
            for(id in excludeItemWithID)
            {
                if(item.ID == id) exclude = true;
            }
            if(exclude) continue;
        }
        FlxTween.tween(item, {alpha: 0, y: item.oY - 30}, 0.45, {ease: FlxEase.quartOut});
    }
}

function showSongsItems()
{
    FlxTween.cancelTweensOf(storyItem);
    FlxTween.cancelTweensOf(freeplayItem);

    FlxTween.tween(storyItem, {alpha: 1}, 0.65, {ease: FlxEase.quartOut});
    FlxTween.tween(freeplayItem, {alpha: 1}, 0.65, {ease: FlxEase.quartOut});
}

function hideSongsItems()
{
    FlxTween.cancelTweensOf(storyItem);
    FlxTween.cancelTweensOf(freeplayItem);

    FlxTween.tween(storyItem, {alpha: 0}, 0.65, {ease: FlxEase.quartOut});
    FlxTween.tween(freeplayItem, {alpha: 0}, 0.65, {ease: FlxEase.quartOut});
}

function hideFreeplayItems()
{
    FlxTween.cancelTweensOf(lights);
    FlxTween.cancelTweensOf(centerDisc);
    FlxTween.cancelTweensOf(wheel);
    FlxTween.cancelTweensOf(bluThing);
    FlxTween.cancelTweensOf(freeplayTexts);
    FlxTween.cancelTweensOf(characterIcon);
    FlxTween.cancelTweensOf(characterRender);
    FlxTween.cancelTweensOf(infoTabFreeplay);
    FlxTween.cancelTweensOf(infoTxt);
    FlxTween.cancelTweensOf(pressCToChange);

    FlxTween.tween(lights, {alpha: 0}, 0.65, {ease: FlxEase.quartOut});
    FlxTween.tween(centerDisc, {alpha: 0}, 0.65, {ease: FlxEase.quartOut});
    FlxTween.tween(wheel, {alpha: 0}, 0.65, {ease: FlxEase.quartOut});
    FlxTween.tween(bluThing, {alpha: 0}, 0.65, {ease: FlxEase.quartOut});
    FlxTween.tween(freeplayTexts, {alpha: 0}, 0.65, {ease: FlxEase.quartOut});
    FlxTween.tween(characterIcon, {alpha: 0}, 0.65, {ease: FlxEase.quartOut});
    FlxTween.tween(characterRender, {alpha: 0}, 0.65, {ease: FlxEase.quartOut});
    FlxTween.tween(infoTabFreeplay, {alpha: 0}, 0.65, {ease: FlxEase.quartOut});
    FlxTween.tween(infoTxt, {alpha: 0}, 0.65, {ease: FlxEase.quartOut});
    FlxTween.tween(pressCToChange, {alpha: 0}, 0.65, {ease: FlxEase.quartOut});
}

function showFreeplayItems()
{
    FlxTween.cancelTweensOf(lights);
    FlxTween.cancelTweensOf(centerDisc);
    FlxTween.cancelTweensOf(wheel);
    FlxTween.cancelTweensOf(bluThing);
    FlxTween.cancelTweensOf(freeplayTexts);
    FlxTween.cancelTweensOf(characterIcon);
    FlxTween.cancelTweensOf(characterRender);
    FlxTween.cancelTweensOf(infoTabFreeplay);
    FlxTween.cancelTweensOf(infoTxt);
    FlxTween.cancelTweensOf(pressCToChange);

    FlxTween.tween(lights, {alpha: 1}, 0.65, {ease: FlxEase.quartOut});
    FlxTween.tween(centerDisc, {alpha: 1}, 0.65, {ease: FlxEase.quartOut});
    FlxTween.tween(wheel, {alpha: 1}, 0.65, {ease: FlxEase.quartOut});
    FlxTween.tween(bluThing, {alpha: 1}, 0.65, {ease: FlxEase.quartOut});
    FlxTween.tween(freeplayTexts, {alpha: 0.8}, 0.65, {ease: FlxEase.quartOut});
    FlxTween.tween(characterIcon, {alpha: 1}, 0.65, {ease: FlxEase.quartOut});
    FlxTween.tween(characterRender, {alpha: 1}, 0.65, {ease: FlxEase.quartOut});
    FlxTween.tween(infoTabFreeplay, {alpha: 1}, 0.65, {ease: FlxEase.quartOut});
    FlxTween.tween(infoTxt, {alpha: 1}, 0.65, {ease: FlxEase.quartOut});
    FlxTween.tween(pressCToChange, {alpha: 1}, 0.65, {ease: FlxEase.quartOut});
}

function hideCreditsItems()
{
    FlxTween.cancelTweensOf(infoTabCredits);
    FlxTween.cancelTweensOf(creditsCharacter);
    FlxTween.cancelTweensOf(infoTxtCredits);
    FlxTween.cancelTweensOf(blackBackground);

    FlxTween.tween(infoTabCredits, {alpha: 0}, 0.65, {ease: FlxEase.quartOut});
    FlxTween.tween(creditsCharacter, {alpha: 0}, 0.65, {ease: FlxEase.quartOut});
    FlxTween.tween(infoTxtCredits, {alpha: 0}, 0.65, {ease: FlxEase.quartOut});
    FlxTween.tween(blackBackground, {alpha: 0}, 0.65, {ease: FlxEase.quartOut});
}

function showCreditsItems()
{
    FlxTween.cancelTweensOf(infoTabCredits);
    FlxTween.cancelTweensOf(creditsCharacter);
    FlxTween.cancelTweensOf(infoTxtCredits);
    FlxTween.cancelTweensOf(blackBackground);

    FlxTween.tween(infoTabCredits, {alpha: 1}, 0.65, {ease: FlxEase.quartOut});
    FlxTween.tween(infoTxtCredits, {alpha: 1}, 0.65, {ease: FlxEase.quartOut});
    FlxTween.tween(creditsCharacter, {alpha: 1}, 0.65, {ease: FlxEase.quartOut});
    FlxTween.tween(blackBackground, {alpha: 0.25}, 0.65, {ease: FlxEase.quartOut});
}

function changeCharacter(charName:String, ignoreSound:Bool = false)
{
    if(!ignoreSound) FlxG.sound.play(Paths.sound('menu-scroll'));

    characterName = charName;

    FlxTween.cancelTweensOf(characterIcon);
    characterIcon.frames = Paths.getSparrowAtlas('menus/freeplay/icons/' + charName);
    characterIcon.animation.addByPrefix('idle', 'idle', 8, false);
    characterIcon.animation.addByPrefix('confirm', 'confirm0', 8, false);
    characterIcon.animation.play('idle', true);

    characterIcon.screenCenter();
    characterIcon.scale.set(4.5, 4.5);
    FlxTween.tween(characterIcon, {"scale.x": 4, "scale.y": 4, alpha: 1}, 0.45, {ease: FlxEase.quartOut});

    switch(characterName)
    {
        case 'bf': characterIcon.offset.set(0, 5);
        case 'pico': characterIcon.offset.set(0, 0);
    }

    FlxTween.cancelTweensOf(characterRender);

    characterRender.loadGraphic(Paths.image('menus/freeplay/' + charName));
    characterRender.screenCenter();
    characterRender.x = FlxG.width - characterRender.width + 110;
    
    characterRender.alpha = 0;
    characterRender.y += 30;
    FlxTween.tween(characterRender, {alpha: 1, y: characterRender.y - 30}, 0.35, {ease: FlxEase.quartOut, onComplete: function(twn:FlxTween)
    {
        FlxTween.tween(characterRender, {y: characterRender.y - 4}, 2, {ease: FlxEase.smoothStepInOut, type: 4});
        FlxTween.tween(characterRender, {angle: 1}, 3, {ease: FlxEase.smootherStepInOut, type: 4});
    }});

    switch(characterName)
    {
        case 'bf': characterRender.offset.set(0, 0);
        case 'pico': characterRender.offset.set(45, 0);
    }

    var saveData = FunkinSave.getSongHighscore(songNames[curSelectedFreeplay], 'hard', characterName == 'pico' ? 'pico' : '', []);
    var score = saveData.score;

    infoTxt.text = '- ' + songNames[curSelectedFreeplay].toUpperCase() + ' -\n\nCloudyWave\n\nScore: ' + score;

    if(currentMenu == CurrentMenu.FREEPLAY)
    {
        FlxTween.cancelTweensOf(bgColor);
        FlxTween.color(bgColor, 0.25, bgColor.color, characterName == 'bf' ? 0xFF70B6C1 : 0xFF80C170);
        FlxTween.color(lights, 0.25, lights.color, characterName == 'bf' ? 0xFF00FFFF : 0xFF1CFF00);
    }
}

class MainMenuObj extends FlxSprite
{
    public var oY:Float = 0;
    public function new(x:Float = 0, y:Float = 0)
    {
        super(x, y);
    }
}

class CreditsCharacter extends FlxSprite
{
    public var oY:Float = 0;
    public function new(x:Float = 0, y:Float = 0)
    {
        super(x, y);
    }
}