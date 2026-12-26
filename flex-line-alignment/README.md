# UIListLayout: a cross direction's flex and ItemLineAlignment

Studio 0.751.0.7511605, unmodified, a new empty place, driven through a Studio MCP server that calls documented scripting APIs only, and the documented screen capture. Graphics quality level 21, device scale 1.25.

**Sizes and places:** `lines-client-1.txt`, `lines-client-2.txt`, `lines-server-1.txt`, `lines-server-2.txt` are what the probe `gui_flex_line_alignment` prints on a play test's client and server, in two separate sessions. All four are the same 120 lines.

**Pictures:** `flex-line-alignment.luau` shows 200 lists: both directions, each cross flex, each `ItemLineAlignment`, three alignments and a list that wraps.

- `*-studio-edit.png`: Edit mode
- `*-studio-client.png`: a play test's client. Every pixel is the same as in Edit mode.
- `*-main.png`: r-interface main (b3142c0), with the r-engine it pins (daa12283)
- `*-this-change.png`: the same with only this change added to that r-engine

Pixels with a channel more than 2 of 255 off Studio's Edit take:

| scene | main | this change |
| --- | --- | --- |
| `flex-line-alignment` | 25,121 | 0 |
| r-interface's `fixtures/layout-flex.luau` | 5,272 | 0 |

`compare.png` shows a part of Studio, main and this change side by side: the lists with `ItemLineAlignment` `Automatic` and a cross flex of `Fill`, `SpaceAround`, `SpaceBetween` and `SpaceEvenly`, for `FillDirection` `Horizontal` (top) and `Vertical`. The scene builds everything it shows itself and uses no one else's assets.
