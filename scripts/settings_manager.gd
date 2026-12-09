## Autoload "Settings": guarda y carga volumen, pantalla completa, idioma y teclas.
## Autoload "Settings": saves/loads volume, fullscreen, language and key bindings.
extends Node

signal language_changed

const SAVE_PATH := "user://settings.cfg"

## Acciones reasignables y su tecla por defecto (código físico).
## Rebindable actions and their default (physical) key.
const DEFAULT_KEYS := {
	"move_left": KEY_A,
	"move_right": KEY_D,
	"move_up": KEY_W,
	"move_down": KEY_S,
}

var volume := 1.0       # 0.0 – 1.0
var fullscreen := false
var language := "es"
var keys := {}          # acción -> physical keycode (0 = sin asignar)


func _ready() -> void:
	KitTranslations.register()
	language = _default_language()
	keys = DEFAULT_KEYS.duplicate()
	_register_actions()
	load_settings()
	apply_all()


func _default_language() -> String:
	var sys := OS.get_locale_language()
	return sys if KitTranslations.LANGUAGES.has(sys) else "en"


func _register_actions() -> void:
	for action in DEFAULT_KEYS:
		if not InputMap.has_action(action):
			InputMap.add_action(action)


func apply_all() -> void:
	set_volume(volume)
	set_fullscreen(fullscreen)
	set_language(language)
	for action in keys:
		_apply_key(action)


func set_volume(value: float) -> void:
	volume = clampf(value, 0.0, 1.0)
	var bus := AudioServer.get_bus_index("Master")
	AudioServer.set_bus_volume_db(bus, linear_to_db(maxf(volume, 0.0001)))
	AudioServer.set_bus_mute(bus, volume <= 0.0)


func set_fullscreen(value: bool) -> void:
	fullscreen = value
	DisplayServer.window_set_mode(
		DisplayServer.WINDOW_MODE_FULLSCREEN if value else DisplayServer.WINDOW_MODE_WINDOWED)


func set_language(lang: String) -> void:
	if not KitTranslations.LANGUAGES.has(lang):
		return
	language = lang
	TranslationServer.set_locale(lang)
	language_changed.emit()


## Asigna una tecla a una acción. Si otra acción la usaba, la deja sin tecla y devuelve su nombre.
## Binds a key to an action. If another action used it, that one is unbound and its name returned.
func rebind(action: String, keycode: int) -> String:
	if not DEFAULT_KEYS.has(action):
		return ""
	var taken_by := ""
	for other in keys:
		if other != action and keys[other] == keycode:
			keys[other] = 0
			_apply_key(other)
			taken_by = other
	keys[action] = keycode
	_apply_key(action)
	save_settings()
	return taken_by


func reset_keys() -> void:
	keys = DEFAULT_KEYS.duplicate()
	for action in keys:
		_apply_key(action)
	save_settings()


func key_text(action: String) -> String:
	var code: int = keys.get(action, 0)
	if code == 0:
		return tr("UNBOUND")
	# El código guardado es físico: se traduce a la tecla según la distribución (AZERTY...).
	var label: Key = KEY_NONE
	if DisplayServer.get_name() != "headless":  # headless no soporta la consulta
		label = DisplayServer.keyboard_get_keycode_from_physical(code as Key)
	return OS.get_keycode_string(label if label != KEY_NONE else code)


func _apply_key(action: String) -> void:
	InputMap.action_erase_events(action)
	var code: int = keys.get(action, 0)
	if code != 0:
		var ev := InputEventKey.new()
		ev.physical_keycode = code as Key
		InputMap.action_add_event(action, ev)


func save_settings() -> void:
	var cfg := ConfigFile.new()
	cfg.set_value("general", "volume", volume)
	cfg.set_value("general", "fullscreen", fullscreen)
	cfg.set_value("general", "language", language)
	for action in keys:
		cfg.set_value("keys", action, keys[action])
	var err := cfg.save(SAVE_PATH)
	if err != OK:
		push_warning("Settings: no se pudo guardar (%s)" % error_string(err))


## Valida todo lo leído: un fichero manipulado no puede romper el juego.
## Validates everything read: a tampered file cannot break the game.
func load_settings() -> void:
	var cfg := ConfigFile.new()
	if cfg.load(SAVE_PATH) != OK:
		return
	var v = cfg.get_value("general", "volume", volume)
	if v is float or v is int:
		volume = clampf(float(v), 0.0, 1.0)
	var f = cfg.get_value("general", "fullscreen", fullscreen)
	if f is bool:
		fullscreen = f
	var l = cfg.get_value("general", "language", language)
	if l is String and KitTranslations.LANGUAGES.has(l):
		language = l
	var used := {}
	for action in DEFAULT_KEYS:
		var k = cfg.get_value("keys", action, keys[action])
		if k is int and k >= 0:
			if k != 0 and used.has(k):
				k = 0  # tecla repetida en un fichero editado: la segunda acción queda sin asignar
			if k != 0:
				used[k] = true
			keys[action] = k
