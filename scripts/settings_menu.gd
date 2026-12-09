## Pantalla de ajustes construida por código (sin dependencias de escenas).
## Settings screen built in code (no scene dependencies).
extends Control

signal closed

var _waiting_action := ""
var _buttons := {}      # acción -> Button
var _labels := {}       # nombre -> Label/CheckBox/Button para retraducir
var _message: Label
var _lang_option: OptionButton
var _volume_slider: HSlider
var _fullscreen_check: CheckBox


func _ready() -> void:
	set_anchors_preset(Control.PRESET_FULL_RECT)
	var bg := ColorRect.new()
	bg.color = Color(0, 0, 0, 0.75)
	bg.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(bg)

	var center := CenterContainer.new()
	center.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(center)
	var box := VBoxContainer.new()
	box.custom_minimum_size = Vector2(420, 0)
	box.add_theme_constant_override("separation", 10)
	center.add_child(box)

	_labels["title"] = _add_label(box)
	_labels["volume"] = _add_label(box)
	_volume_slider = HSlider.new()
	_volume_slider.min_value = 0.0
	_volume_slider.max_value = 1.0
	_volume_slider.step = 0.05
	_volume_slider.value = Settings.volume
	_volume_slider.value_changed.connect(_on_volume)
	_volume_slider.drag_ended.connect(func(_c): Settings.save_settings())
	box.add_child(_volume_slider)

	_fullscreen_check = CheckBox.new()
	_fullscreen_check.button_pressed = Settings.fullscreen
	_fullscreen_check.toggled.connect(_on_fullscreen)
	box.add_child(_fullscreen_check)

	_labels["language"] = _add_label(box)
	_lang_option = OptionButton.new()
	var index := 0
	for code in KitTranslations.LANGUAGES:
		_lang_option.add_item(KitTranslations.LANGUAGES[code], index)
		_lang_option.set_item_metadata(index, code)
		if code == Settings.language:
			_lang_option.select(index)
		index += 1
	_lang_option.item_selected.connect(_on_language)
	box.add_child(_lang_option)

	_labels["controls"] = _add_label(box)
	for action in Settings.DEFAULT_KEYS:
		var row := HBoxContainer.new()
		var name_label := Label.new()
		name_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		name_label.set_meta("action", action)
		row.add_child(name_label)
		var btn := Button.new()
		btn.custom_minimum_size = Vector2(160, 0)
		btn.pressed.connect(_start_rebind.bind(action))
		row.add_child(btn)
		box.add_child(row)
		_buttons[action] = btn
		_labels["row_" + action] = name_label

	_message = Label.new()
	_message.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	box.add_child(_message)

	var reset := Button.new()
	reset.pressed.connect(_on_reset)
	box.add_child(reset)
	_labels["reset"] = reset
	var close := Button.new()
	close.pressed.connect(_close)
	box.add_child(close)
	_labels["close"] = close

	Settings.language_changed.connect(_refresh_texts)
	_refresh_texts()


func _add_label(parent: Node) -> Label:
	var l := Label.new()
	parent.add_child(l)
	return l


func _refresh_texts() -> void:
	_labels["title"].text = tr("SETTINGS_TITLE")
	_labels["volume"].text = tr("SETTINGS_VOLUME")
	_fullscreen_check.text = tr("SETTINGS_FULLSCREEN")
	_labels["language"].text = tr("SETTINGS_LANGUAGE")
	_labels["controls"].text = tr("SETTINGS_CONTROLS")
	_labels["reset"].text = tr("SETTINGS_RESET")
	_labels["close"].text = tr("SETTINGS_CLOSE")
	for action in _buttons:
		_labels["row_" + action].text = tr("ACTION_" + action)
		_buttons[action].text = tr("PRESS_KEY") if action == _waiting_action else Settings.key_text(action)


func _on_volume(value: float) -> void:
	Settings.set_volume(value)


func _on_fullscreen(on: bool) -> void:
	Settings.set_fullscreen(on)
	Settings.save_settings()


func _on_language(index: int) -> void:
	Settings.set_language(_lang_option.get_item_metadata(index))
	Settings.save_settings()


func _on_reset() -> void:
	_waiting_action = ""
	_message.text = ""
	Settings.reset_keys()
	_refresh_texts()


func _start_rebind(action: String) -> void:
	_waiting_action = action
	_message.text = ""
	_refresh_texts()


func _input(event: InputEvent) -> void:
	if _waiting_action == "":
		return
	if event is InputEventKey and event.pressed and not event.echo:
		get_viewport().set_input_as_handled()
		if event.physical_keycode != KEY_ESCAPE and event.physical_keycode != KEY_NONE:
			var taken := Settings.rebind(_waiting_action, event.physical_keycode)
			if taken != "":
				_message.text = tr("KEY_TAKEN") % tr("ACTION_" + taken)
		_waiting_action = ""
		_refresh_texts()


func _close() -> void:
	Settings.save_settings()
	closed.emit()
	queue_free()
