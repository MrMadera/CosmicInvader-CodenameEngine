var redirectStates:Map<FlxState, String> = [
    TitleState => "TitleStateCustom",
    MainMenuState => "TitleStateCustom",
    FreeplayState => "TitleStateCustom",
    StoryMenuState => "TitleStateCustom"
];

public static var comeFrom:String = '';

function preStateSwitch() {
    for (redirectState in redirectStates.keys())
    {
        if (Std.isOfType(FlxG.game._requestedState, redirectState))
        {
            comeFrom = redirectState;

            FlxG.game._requestedState = new ModState(redirectStates.get(redirectState));
        }
    }
}