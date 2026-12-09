## Textos es/en. Para añadir un idioma, añade otra entrada en LANGUAGES y una columna en MESSAGES.
## Spanish/English strings. To add a language, add an entry in LANGUAGES and a key in each message.
class_name KitTranslations
extends RefCounted

const LANGUAGES := {"es": "Español", "en": "English"}

const MESSAGES := {
	"SETTINGS_TITLE": {"es": "Ajustes", "en": "Settings"},
	"SETTINGS_VOLUME": {"es": "Volumen general", "en": "Master volume"},
	"SETTINGS_FULLSCREEN": {"es": "Pantalla completa", "en": "Fullscreen"},
	"SETTINGS_LANGUAGE": {"es": "Idioma", "en": "Language"},
	"SETTINGS_CONTROLS": {"es": "Controles", "en": "Controls"},
	"SETTINGS_RESET": {"es": "Restaurar teclas", "en": "Reset keys"},
	"SETTINGS_CLOSE": {"es": "Cerrar", "en": "Close"},
	"PRESS_KEY": {"es": "Pulsa una tecla… (Esc cancela)", "en": "Press a key… (Esc cancels)"},
	"KEY_TAKEN": {"es": "Esa tecla estaba en «%s»; se ha quedado sin tecla.", "en": "That key was used by \"%s\"; it is now unbound."},
	"UNBOUND": {"es": "(sin asignar)", "en": "(unbound)"},
	"ACTION_move_left": {"es": "Mover a la izquierda", "en": "Move left"},
	"ACTION_move_right": {"es": "Mover a la derecha", "en": "Move right"},
	"ACTION_move_up": {"es": "Mover arriba", "en": "Move up"},
	"ACTION_move_down": {"es": "Mover abajo", "en": "Move down"},
	"EXAMPLE_TITLE": {"es": "Escena de ejemplo", "en": "Example scene"},
	"EXAMPLE_HINT": {"es": "Mueve el cuadrado con tus teclas. Abre Ajustes para cambiarlas.", "en": "Move the square with your keys. Open Settings to change them."},
	"EXAMPLE_OPEN": {"es": "Ajustes", "en": "Settings"},
}

## Crea un Translation por idioma y lo registra. Sin ficheros CSV: no depende del importador.
static func register() -> void:
	for lang in LANGUAGES:
		var t := Translation.new()
		t.locale = lang
		for key in MESSAGES:
			t.add_message(key, MESSAGES[key][lang])
		TranslationServer.add_translation(t)
