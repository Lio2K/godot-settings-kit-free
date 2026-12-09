# IDEA_04: prueba funcional en Godot 4.7.2 headless (9/12/2026)

Script: [`prueba_funcional.gd`](prueba_funcional.gd) (extiende `SceneTree`; usa el autoload `Settings` real del módulo). No duplica la revisión estática ([REVISION_ESTATICA.md](REVISION_ESTATICA.md)): aquí solo se ejecuta.
Re-ejecutada tras los cambios de la tarea #194 (ver REVISION_ESTATICA.md): fase 1 36 OK, fase 2 11 OK. El `settings.cfg` previo del usuario se respaldó y restauró.

## Comandos
```
cd biblioteca/ideas/IDEA_04/modulo
godot --headless --path . -s ../prueba_funcional.gd                # fase 1: 36 comprobaciones OK, 0 FALLO, exit 0
PHASE=2 godot --headless --path . -s ../prueba_funcional.gd        # fase 2 (proceso nuevo): 11 OK, exit 0
```
Fase 1 escribe `user://settings.cfg` (vol 0.4, en, move_left=Q); fase 2, en otro proceso, lo relee y luego lo corrompe a propósito.

## Veredicto por función
| Función prometida | Qué se probó (salida real) | Veredicto |
|---|---|---|
| Carga de ajustes (defaults) | `ajustes: defaults` OK; 4 acciones registradas con tecla A/D/W/S en InputMap | OK |
| Volumen | 0.5 → bus Master -6.02 dB; clamp 7.0→1.0 y -3→0 con mute; 0.4 sin mute | OK |
| Pantalla completa | flag guardado; `window_get_mode()=1` en headless (sin ventana, no verificable aquí) | OK solo el flag; el modo real **a probar con ventana** |
| Guardado | `settings.cfg` contiene volume=0.4, move_left=81 | OK |
| Lectura tras reinicio | proceso nuevo: volumen 0.4, idioma en, move_left=Q, evento Q en InputMap | OK |
| Fichero manipulado/corrupto | volumen "hola", fullscreen=7, idioma "fr", teclas -5/"x" ignorados; fichero basura no rompe; volumen 5.0 → 1.0 | OK |
| Rebinding | `rebind("move_left",Q)` → "" ; evento Q casa con la acción, A ya no; `Input.is_action_pressed` tras Q = true | OK |
| Conflicto de tecla | `rebind("move_up",D)` devuelve `move_right`, que queda en 0 y sin eventos; `key_text` → "(unbound)"/"(sin asignar)" | OK |
| Acción desconocida / reset | `rebind("jump",…)` ignorado; `reset_keys()` restaura defaults | OK |
| Idioma es/en | `tr("SETTINGS_TITLE")` = "Ajustes"/"Settings"; "fr" rechazado; señal `language_changed` emitida 2 veces; todas las claves tienen es y en; `KEY_TAKEN` admite `%s` | OK |
| Idioma inicial = sistema | en este PC arrancó con `en` (locale del sistema); la rama "otro idioma → en" no se forzó | OK parcial |
| Menú de ajustes | se instancia por código (README paso 5); textos es y en tras cambio en caliente (títulos, etiquetas, nombres de acciones) | OK |
| Escena de ejemplo | `example.tscn` carga e instancia sin errores | OK |

Sin errores ni warnings de Godot en la salida final.

## Fuera del alcance headless (siguen para el dueño, ver REVISION_ESTATICA.md)
Pantalla completa real, volumen audible, clic en botón + pulsar tecla en el menú (la prueba usó `rebind()` directo, no `_input` del menú), Esc cancela, aspecto, teclado AZERTY. El aviso «SIN PROBAR» del README no se quita: falta la prueba humana con ventana.

## Nota de método
En un script `-s` el autoload aún no ha ejecutado `_ready` dentro de `_initialize`: hay que esperar un frame (primer intento falló por eso; era error del script de prueba, no del módulo).
