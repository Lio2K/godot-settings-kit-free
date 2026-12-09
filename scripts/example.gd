## Escena de ejemplo: un cuadrado que se mueve con las acciones reasignables.
## Example scene: a square moved with the rebindable actions.
extends Control

const SPEED := 220.0

@onready var _player: ColorRect = $Player
@onready var _title: Label = $Title
@onready var _hint: Label = $Hint
@onready var _open: Button = $OpenSettings


func _ready() -> void:
	_open.pressed.connect(_open_settings)
	Settings.language_changed.connect(_refresh_texts)
	_refresh_texts()


func _refresh_texts() -> void:
	_title.text = tr("EXAMPLE_TITLE")
	_hint.text = tr("EXAMPLE_HINT")
	_open.text = tr("EXAMPLE_OPEN")


func _process(delta: float) -> void:
	var dir := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	_player.position += dir * SPEED * delta
	_player.position = _player.position.clamp(Vector2.ZERO, size - _player.size)


func _open_settings() -> void:
	_open.disabled = true  # evita apilar varios menús con Enter/Espacio
	var menu = Control.new()
	menu.set_script(load("res://scripts/settings_menu.gd"))
	menu.connect("closed", func(): _open.disabled = false)
	add_child(menu)
