# An EditableImage once Luau has collected every reference to it

`studio.luau`, for the command bar of an empty place, makes three red `EditableImage`s that only a `Content`, an `ImageLabel` and a `Decal` hold, runs until Luau has collected the script's own references to them, and reads each one's first pixel through what holds it.

| | references left | content | label | decal |
| --- | --- | --- | --- | --- |
| Studio 0.751.0.7511605, unmodified, Edit mode of a new empty place | false | 255 0 0 255 | 255 0 0 255 | 255 0 0 255 |
| r-engine main at 75df4382 | false | 0 0 0 0 | error: `ImageContent.Object` is nil | not reached |
| r-engine with the change | false | 255 0 0 255 | 255 0 0 255 | 255 0 0 255 |

r-engine ran it wrapped as a harness (`return function(Context)` ... `end`): `r-engine run --harness harness.luau --seconds 6`.
