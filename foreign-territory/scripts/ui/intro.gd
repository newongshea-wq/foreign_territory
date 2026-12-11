extends CanvasLayer
class_name IntroCutscene

# emitted when the last line is done; the title screen should be built at this moment
signal finished

#const YELLOW := Color(1.0, 0.95, 0.50)
const GREEN := Color(0.22, 1.0, 0.42)
const WHITE := Color(1.0, 1.0, 1.0)
const FONT_SIZE := 60
const SIDE_MARGIN := 160.0
const CHAR_DELAY := 0.045
const PUNCT_DELAY := 0.25
const LINE_HOLD := 1.2
const BLIP_SOUND := "text_blip"

# one entry per beat; text lines or the crash flash
const LINES := [
	{"text": "*IN A GALAXY... NOT SO FAR AWAY*", "color": WHITE},
	{"text": "ENGINE MALFUNCTION... ENGINE MALFUNCTION... ENGINE MALFUNCTION...", "color": GREEN},
	{"text": "358 DO YOU READ, 358. ANYONE?", "color": WHITE},
	{"text": "ALTITUDE: 50 JUMPS..", "color": GREEN},
	{"text": "ALTITUDE: 30 JUMPS..", "color": GREEN},
	{"text": "ALTITU-", "color": GREEN},
	{"flash": true},
	{"text": "UGH", "color": WHITE, "speed": 3.0, "hold": 1.0},
	{"text": "WHERE... AM I?", "color": WHITE},
	{"text": "COORDINATES [82757195573781290594839253258371094857263519048572619384756102938475610293847561029384756", "color": GREEN, "overflow": true, "speed": 0.6},
	{"text": "THE SIXTH PLANET FROM THE EDGE OF THE UNIVERSE", "color": GREEN},
	{"text": "ALSO KNOWN AS.. EARTH", "color": GREEN, "hold": 2.0},
]

var _background: ColorRect
var _label: Label
var _hint: Label
var _advance: bool = false
var _skipped: bool = false
var _done: bool = false


# black screen
func _ready() -> void:
	layer = 100
	process_mode = Node.PROCESS_MODE_ALWAYS
	_background = ColorRect.new()
	_background.color = Color.BLACK
	_background.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	add_child(_background)
	_label = Label.new()
	_label.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	_label.visible_characters_behavior = TextServer.VC_CHARS_AFTER_SHAPING
	_label.add_theme_font_size_override("font_size", FONT_SIZE)
	_label.add_theme_constant_override("outline_size", 0)
	_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_label.visible_characters = 0
	_set_overflow(false)
	add_child(_label)
	_hint = Label.new()
	_hint.text = "ESC TO SKIP"
	_hint.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_RIGHT)
	_hint.grow_horizontal = Control.GROW_DIRECTION_BEGIN
	_hint.grow_vertical = Control.GROW_DIRECTION_BEGIN
	_hint.position -= Vector2(40.0, 30.0)
	_hint.add_theme_font_size_override("font_size", 28)
	_hint.add_theme_color_override("font_color", Color(1.0, 1.0, 1.0, 0.35))
	_hint.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(_hint)
	_play()


# every beat in order then hands off to title screen
func _play() -> void:
	await _wait(0.8)
	for step: Dictionary in LINES:
		if _skipped:
			break
		if step.get("flash", false):
			await _flash()
		else:
			await _type_line(step)
	_finish()


# types one line letter by letter, holds it, then clears it
func _type_line(step: Dictionary) -> void:
	_set_overflow(step.get("overflow", false))
	_label.text = str(step["text"])
	_label.add_theme_color_override("font_color", step.get("color", WHITE))
	_label.visible_characters = 0
	_advance = false
	var delay := CHAR_DELAY * float(step.get("speed", 1.0))
	var count := _label.get_total_character_count()
	while _label.visible_characters < count and not _skipped:
		if _advance:
			_advance = false
			_label.visible_characters = count
			break
		_label.visible_characters += 1
		var letter := _label.text[_label.visible_characters - 1]
		if letter != " ":
			AudioManager.play_sfx(BLIP_SOUND, -14.0, true)
		await _wait(delay + (PUNCT_DELAY if letter in ".,?!" else 0.0))
	await _wait_or_advance(float(step.get("hold", LINE_HOLD)))
	_label.visible_characters = 0
	await _wait(0.3)


# crash landing. white, hold, then fade to black
func _flash() -> void:
	_label.visible_characters = 0
	await _wait(0.4)
	if _skipped:
		return
	AudioManager.play_sfx("crash")
	_background.color = Color.WHITE
	await _wait(0.6)
	var tween := create_tween()
	tween.tween_property(_background, "color", Color.BLACK, 2.0).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN)
	while tween.is_running() and not _skipped:
		await get_tree().process_frame
	tween.kill()
	_background.color = Color.BLACK
	await _wait(1.0)


# switches between centered wrapping text and the run-off-screen line
func _set_overflow(on: bool) -> void:
	if on:
		_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_LEFT
		_label.autowrap_mode = TextServer.AUTOWRAP_OFF
		_label.clip_text = true
		_label.offset_left = SIDE_MARGIN
		_label.offset_right = 0.0
	else:
		_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		_label.clip_text = false
		_label.offset_left = SIDE_MARGIN
		_label.offset_right = -SIDE_MARGIN


# build title then fade away to reveal
func _finish() -> void:
	if _done:
		return
	_done = true
	_label.visible = false
	_hint.visible = false
	_background.color = Color.BLACK
	_background.mouse_filter = Control.MOUSE_FILTER_IGNORE
	finished.emit()
	var tween := create_tween()
	tween.tween_property(_background, "modulate:a", 0.0, 1.5)
	await tween.finished
	queue_free()


# couple second delay unless cutscene was skipped
func _wait(seconds: float) -> void:
	var elapsed := 0.0
	while elapsed < seconds and not _skipped:
		await get_tree().process_frame
		elapsed += get_process_delta_time()


# _wait but any key advances
func _wait_or_advance(seconds: float) -> void:
	_advance = false
	var elapsed := 0.0
	while elapsed < seconds and not _skipped and not _advance:
		await get_tree().process_frame
		elapsed += get_process_delta_time()
	_advance = false


# any key click advances, Esc skips everything
func _input(event: InputEvent) -> void:
	if _done or not event.is_pressed() or event.is_echo():
		return
	if not (event is InputEventKey or event is InputEventMouseButton or event is InputEventJoypadButton):
		return
	if event is InputEventKey and event.physical_keycode == KEY_ESCAPE:
		_skipped = true
	else:
		_advance = true
	get_viewport().set_input_as_handled()