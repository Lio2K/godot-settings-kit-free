<p align="center"><img src="assets/banner.png" alt="Settings Kit Free: menú de ajustes para Godot 4, settings menu for Godot 4" width="820"></p>

<p align="center">
<img src="https://img.shields.io/badge/Godot-4.3%2B-b79bff?labelColor=0c0c0e" alt="Godot 4.3+">
<img src="https://img.shields.io/badge/license-MIT-b79bff?labelColor=0c0c0e" alt="MIT license">
<img src="https://img.shields.io/badge/headless%20checks-48%2F48-b79bff?labelColor=0c0c0e" alt="48 of 48 headless checks">
<img src="https://img.shields.io/badge/idiomas-es%20·%20en-b79bff?labelColor=0c0c0e" alt="Spanish and English">
</p>

# Settings Kit Free · Godot 4 (GDScript)

**Godot 4.3 estable · GDScript · MIT (uso comercial permitido) / Godot 4.3 stable · GDScript · MIT (commercial use allowed)**

> ⚠️ **SIN PROBAR con ventana / NOT TESTED with a window.** Solo probado en modo headless (48/48 comprobaciones, Godot 4.7.2, ver `docs/PRUEBA_FUNCIONAL.md`). Sin cubrir: pantalla completa real, audio, clic+tecla en menú, Esc, teclado AZERTY. / Only headless-tested; real fullscreen, audio, menu clicks, Esc and AZERTY are unverified.
> **No se vende nada. / Nothing is for sale.** Este módulo es gratuito.

---

## Español

Pantalla de ajustes, reasignación de teclas y textos en castellano e inglés para tus juegos en Godot 4, con documentación en **es/en**.

- **Ajustes:** volumen general, pantalla completa, idioma (`user://settings.cfg`).
- **Rebinding de teclas:** 4 acciones de ejemplo reasignables en pantalla; si una tecla ya estaba en uso, se avisa.
- **Localización es/en:** textos en `scripts/translations.gd`, sin CSV ni importador.
- **Escena de ejemplo:** `scenes/example.tscn` (mueve un cuadrado y abre Ajustes). Ábrela y pulsa F5.

**Licencia:** MIT; puedes usarlo en juegos comerciales sin pagar nada ni pedir permiso ([LICENSE](LICENSE)).

**Uso rápido:** copia `scripts/` a tu proyecto y registra `scripts/settings_manager.gd` como autoload `Settings`. Detalle en el README del módulo.

**Límites:** solo teclado (sin mando), sin combinaciones de teclas, sin garantía con futuras versiones de Godot. Existen alternativas gratuitas más completas (p. ej. Maaack/Godot-Game-Template, MIT). La ventaja de este módulo es su documentación en castellano.

### Versión ampliada
No existe ni se vende nada. Si te falta algo (mando, combinaciones, más idiomas), abre un *issue*.

---

## English

Settings screen, key rebinding and Spanish/English strings for your Godot 4 games, with docs in **Spanish and English**.

- **Settings:** master volume, fullscreen, language (`user://settings.cfg`).
- **Key rebinding:** 4 sample actions rebindable in-game; the player is told when a key is already taken.
- **es/en localization:** strings in `scripts/translations.gd`, no CSV or importer.
- **Example scene:** `scenes/example.tscn` (moves a square and opens Settings). Open it and press F5.

**License:** MIT; use it in commercial games, free, no permission needed ([LICENSE](LICENSE)).

**Quick start:** copy `scripts/` into your project and add `scripts/settings_manager.gd` as an autoload named `Settings`. See the module README.

**Limits:** keyboard only (no gamepad), no key chords, no compatibility promise for future Godot versions. More complete free alternatives exist (e.g. Maaack/Godot-Game-Template, MIT). This module's edge is its Spanish documentation.

### Extended version
Nothing is for sale. If you miss something (gamepad, chords, more languages), open an issue.
