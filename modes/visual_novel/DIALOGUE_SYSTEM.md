# Virtual Novel System

## Specifications

### Scene

Characters
- Characters should be able to change what sprite is displayed
- The position of the characters is capable to be set
- The characters can have the following programmed actions
	- translate across the screen
	- jump in place
	- shake

Background
- Background sprite must be capable of being changed
- Background sprite must have it's brightness changeable (literally just put a rectangle)

Foreground effects
- Foreground image may be changed
- it may be flashed on screen (set background then fade out)
- alternatively it can fade the foreground to black or from black

Sound
- music
    - Music must be able to start stop or change in a controlled way
- effects
    - Sound effects must be able to be played programmatically

### Text Typing

- Bold Italic
- Regular text typing
    - speed may be determined
    - applies to the current displayed dialogue
- Custom pauses
    - pause time may be determined
    - inline
- Shake
    - Intensity may be determined

#### Tags
{tag=value} modifier for when the typing reaches its position
Highest precedence
tag: p(pause, wait time before next letter)=Float

Just hardcode the bbcode im ngl

sample:

    "This is an example of dialogue formatting...{p=1.5} in <b>godot</b>!"

it should type one letter every 0.5 seconds until it waits 1.5 seconds after 
the ellipses then shows "godot" in bold

### Choices

DDLC style choices because I cannot be bothered
not text typing here
returns integer

## Layers

back
Background
Characters
Foreground
TextBox/Choices
front

## Layout

### TextBox

Name
Text
History Skip Auto Save Load Settings (shameless ripped off from renpy)

## Representation

Literally nothing fancy
Do NOT do advanced VN tricks please
I wish gdscript had type unions

Scene: Array<Event>
Event: Array<DisplayText            // at most one DisplayText per event
            | CharacterAction       
            | CharacterEvent
            | BackgroundAction
            | ForegroundAction
            | AudioAction> 
// dictates what should happen the second the player press next
// 0 happens first then so on

DisplayText: Dialogue | Choice

Dialogue: {
    character: String,
    text: FormattedString,
}

Choice: Array<ChoiceEntry>
ChoiceEntry: {
    text: String,
    ret: Integer, // integer is an id to the choice so the dev knows what they play chose
}

CharacterEvent: CharacterUpsert | CharacterDelete
CharacterUpsert: {
    type: "upsert",
    character: String,
    sprite: String,
    position: 0...1.0,
}
CharacterDelete: {
    type: "delete",
    character: String,
}

CharacterAction: {
    character: String,
    action: "translate", "shake", "jump",
    payload: 0...1.0, // jump: parabolic arc where initial v is scaled by payload
                      // translate: percent of the whole length starting from the left
                      // shake: initial scaled velocity of dampened spring motion
}

BackgroundAction: BackgroundSet | BackgroundBrightness
BackgroundSet: {
    type: "set",
    sprite: String,
}
BackgroundBrightness: {
    type: "brightness",
    intensity: 0...1.0,
}

ForegroundAction: ForegroundSet | ForegroundFade
ForegroundSet: {
    type: "set",
    sprite: String | "none",
}
ForegroundFade: {
    type: "fade_in" | "fade_out",
    fade_time: Float,
}

AudioAction: MusicUpsert | MusicStop | SoundPlay
MusicUpsert: {
    type: "set" | "crossfade", 
    name: String,
}
MusicStop: {
    type: "stop",
}
SoundPlay: {
    type: "play",
    name: String,
}

PersistentState: CharacterEvent 
                | BackgroundAction 
                | ForegroundSet 
                | MusicUpsert
                | MusicStop
TransientEffect: CharacterAction
                | ForegroundFade
                | SoundPlay

## Other Notes
fade_in is transparent to opaque and opposite for fade_out
player skips bypasses {p=...}
Choice returns a value to caller
the ability to save is disabled during active dialogue/ animation and only enables once everything is done and awaiting player input
