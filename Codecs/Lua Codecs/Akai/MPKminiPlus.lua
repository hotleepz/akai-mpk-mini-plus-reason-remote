function remote_init()
	local items = {
		{name="Keyboard", input="keyboard"},
		{name="Pitch Bend", input="value", min=0, max=16383},
		{name="Mod Wheel", input="value", min=0, max=127},
		{name="Knob 1", input="delta"},
		{name="Knob 2", input="delta"},
		{name="Knob 3", input="delta"},
		{name="Knob 4", input="delta"},
		{name="Knob 5", input="delta"},
		{name="Knob 6", input="delta"},
		{name="Knob 7", input="delta"},
		{name="Knob 8", input="delta"},
		{name="Rewind", input="button"},
		{name="Fast Forward", input="button"},
		{name="Stop", input="button"},
		{name="Play", input="button"},
		{name="Record", input="button"},
	}
	remote.define_items(items)

	local inputs = {
		{pattern="e? xx yy", name="Pitch Bend", value="y*128 + x"},
		{pattern="b? 01 xx", name="Mod Wheel"},
		{pattern="b? 10 <00xx><yyyy>", name="Knob 1", value="x*16 + y"},
		{pattern="b? 10 <01xx><yyyy>", name="Knob 1", value="x*16 + y - 64"},
		{pattern="b? 11 <00xx><yyyy>", name="Knob 2", value="x*16 + y"},
		{pattern="b? 11 <01xx><yyyy>", name="Knob 2", value="x*16 + y - 64"},
		{pattern="b? 12 <00xx><yyyy>", name="Knob 3", value="x*16 + y"},
		{pattern="b? 12 <01xx><yyyy>", name="Knob 3", value="x*16 + y - 64"},
		{pattern="b? 13 <00xx><yyyy>", name="Knob 4", value="x*16 + y"},
		{pattern="b? 13 <01xx><yyyy>", name="Knob 4", value="x*16 + y - 64"},
		{pattern="b? 14 <00xx><yyyy>", name="Knob 5", value="x*16 + y"},
		{pattern="b? 14 <01xx><yyyy>", name="Knob 5", value="x*16 + y - 64"},
		{pattern="b? 15 <00xx><yyyy>", name="Knob 6", value="x*16 + y"},
		{pattern="b? 15 <01xx><yyyy>", name="Knob 6", value="x*16 + y - 64"},
		{pattern="b? 16 <00xx><yyyy>", name="Knob 7", value="x*16 + y"},
		{pattern="b? 16 <01xx><yyyy>", name="Knob 7", value="x*16 + y - 64"},
		{pattern="b? 17 <00xx><yyyy>", name="Knob 8", value="x*16 + y"},
		{pattern="b? 17 <01xx><yyyy>", name="Knob 8", value="x*16 + y - 64"},
		{pattern="b? 73 7f", name="Rewind", value="1"},
		{pattern="b? 73 00", name="Rewind", value="0"},
		{pattern="b? 74 7f", name="Fast Forward", value="1"},
		{pattern="b? 74 00", name="Fast Forward", value="0"},
		{pattern="b? 75 7f", name="Stop", value="1"},
		{pattern="b? 75 00", name="Stop", value="0"},
		{pattern="b? 76 7f", name="Play", value="1"},
		{pattern="b? 76 00", name="Play", value="0"},
		{pattern="b? 77 7f", name="Record", value="1"},
		{pattern="b? 77 00", name="Record", value="0"},
		{pattern="9? xx 00", name="Keyboard", value="0", note="x", velocity="64"},
		{pattern="9? xx yy", name="Keyboard", value="1", note="x", velocity="y"},
		{pattern="8? xx yy", name="Keyboard", value="0", note="x", velocity="y"},
	}
	remote.define_auto_inputs(inputs)
end

function remote_probe()
	return {
		request="f0 7e 7f 06 01 f7",
		response="f0 7e 7f 06 02 47 54 00 19 00 ?? ?? ?? ?? f7"
	}
end
