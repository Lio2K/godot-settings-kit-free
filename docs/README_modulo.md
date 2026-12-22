# Settings Kit Free: ajustes + rebinding + localización es/en · Godot 4 (GDScript)

**Licencia / License: MIT. Uso comercial permitido / Commercial use allowed.** Ver / see [LICENSE](../LICENSE).
**Estado: SIN PROBAR con ventana (solo headless, 47 de 47 comprobaciones en Godot 4.7.2)** (escrito para Godot **4.3 estable**, GDScript, renderer Compatibility). Ver aviso en [README raíz](../README.md). / Remove this notice only after running it with a window.

---

## Español

Módulo gratuito para tus juegos en Godot 4:
- **Ajustes:** volumen general, pantalla completa, idioma. Se guardan en `user://settings.cfg`.
- **Rebinding de teclas:** 4 acciones de ejemplo (`move_left/right/up/down`), reasignables en pantalla; si una tecla ya estaba en uso, la otra acción queda sin asignar y se avisa.
- **Localización es/en:** textos en `scripts/translations.gd`, sin CSV ni importador. Idioma inicial = el del sistema (es/en; si no, inglés).
- **Escena de ejemplo:** `scenes/example.tscn` (mueve un cuadrado y abre Ajustes).

### Uso
1. Abre la carpeta con Godot 4.3 o superior (probado sin ventana en 4.7.2; falta probarlo con ventana).
2. Ejecuta el proyecto (F5). El autoload `Settings` se registra solo.
3. En tu juego: copia `scripts/` y añade `scripts/settings_manager.gd` como autoload llamado `Settings`. Después deja que el editor reimporte (o reábrelo) para que registre `KitTranslations`.
4. Tus acciones: añádelas en `Settings.DEFAULT_KEYS` y sus textos `ACTION_<nombre>` en `translations.gd`.
5. Abre los ajustes con: `var m := Control.new(); m.set_script(load("res://scripts/settings_menu.gd")); add_child(m)`.

### Límites (honestos)
Solo teclado (no mando) · sin combinaciones de teclas · sin accesibilidad avanzada · sin garantía de compatibilidad con versiones futuras de Godot. Existen alternativas gratuitas más completas, p. ej. Maaack/Godot-Game-Template (MIT).

### ¿Te falta algo?
No existe una versión ampliada ni se vende nada. Abre un *issue* y cuéntalo.

---

## English

Free module for your Godot 4 games:
- **Settings:** master volume, fullscreen, language. Saved to `user://settings.cfg`.
- **Key rebinding:** 4 sample actions (`move_left/right/up/down`) rebindable in-game; if a key is already used, the other action becomes unbound and the player is told.
- **es/en localization:** strings in `scripts/translations.gd`, no CSV or importer needed. Initial language = system language (es/en, else English).
- **Example scene:** `scenes/example.tscn` (moves a square and opens Settings).

### Usage
1. Open the folder with Godot 4.3 or newer (headless-tested on 4.7.2; not tested with a window yet).
2. Run the project (F5). The `Settings` autoload registers itself.
3. In your game: copy `scripts/` and add `scripts/settings_manager.gd` as an autoload named `Settings`. Then let the editor reimport (or reopen it) so it registers `KitTranslations`.
4. Your own actions: add them to `Settings.DEFAULT_KEYS` and their `ACTION_<name>` strings to `translations.gd`.
5. Open the screen with: `var m := Control.new(); m.set_script(load("res://scripts/settings_menu.gd")); add_child(m)`.

### Limits (honest)
Keyboard only (no gamepad) · no key chords · no advanced accessibility · no promise of compatibility with future Godot versions. More complete free alternatives exist, e.g. Maaack/Godot-Game-Template (MIT).

### Missing something?
There is no extended version and nothing is for sale. Open an issue and tell us.

Licencias de terceros / Third-party licenses: [PROCEDENCIA.md](../PROCEDENCIA.md).
