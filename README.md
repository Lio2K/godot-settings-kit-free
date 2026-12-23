<p>
<picture>
  <source media="(max-width: 600px)" srcset="assets/header-mobile.webp">
  <img src="assets/header.webp" width="100%" alt="Settings Kit Free. Menú de ajustes para Godot 4: volumen general, 100 %; pantalla completa, no; idioma, español; mover a la izquierda, tecla A. / Settings menu for Godot 4, shown in Spanish: master volume, 100 %; fullscreen, off; language, Spanish; move left, key A.">
</picture>
</p>

# Settings Kit Free · Godot 4 (GDScript)

Godot 4.3+ · GDScript · español / English · MIT

> **SIN PROBAR con ventana / NOT TESTED with a window.** Solo probado en modo headless (47 de 47 comprobaciones, Godot 4.7.2; ver [`docs/PRUEBA_FUNCIONAL.md`](docs/PRUEBA_FUNCIONAL.md)). Sin cubrir: pantalla completa real, audio, clic+tecla en menú, Esc, teclado AZERTY. / Only headless-tested (47 of 47 checks, Godot 4.7.2); real fullscreen, audio, menu clicks, Esc and AZERTY are unverified.

[Español](#español) · [English](#english)

## Español

Pantalla de ajustes, reasignación de teclas y textos en castellano e inglés para tus juegos en Godot 4, con documentación en **es/en**.

- **Ajustes:** volumen general, pantalla completa, idioma (`user://settings.cfg`).
- **Cambio de teclas:** 4 acciones de ejemplo reasignables en pantalla; si una tecla ya estaba en uso, se avisa.
- **Localización es/en:** textos en `scripts/translations.gd`, sin CSV ni importador.
- **Escena de ejemplo:** `scenes/example.tscn` (mueve un cuadrado y abre Ajustes). Ábrela y pulsa F5.

**Licencia:** MIT; puedes usarlo en juegos comerciales sin pagar nada ni pedir permiso ([LICENSE](LICENSE)).

**Uso rápido:** copia `scripts/` a tu proyecto y registra `scripts/settings_manager.gd` como autoload `Settings`. Los pasos, uno a uno, en el [README del módulo](docs/README_modulo.md).

**Límites:** solo teclado (sin mando), sin combinaciones de teclas, sin garantía con futuras versiones de Godot. Existen alternativas gratuitas más completas (p. ej. [Maaack/Godot-Game-Template](https://github.com/Maaack/Godot-Game-Template), MIT). La ventaja de este módulo es su documentación en castellano.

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

**Quick start:** copy `scripts/` into your project and add `scripts/settings_manager.gd` as an autoload named `Settings`. Step by step in the [module README](docs/README_modulo.md).

**Limits:** keyboard only (no gamepad), no key chords, no compatibility promise for future Godot versions. More complete free alternatives exist (e.g. [Maaack/Godot-Game-Template](https://github.com/Maaack/Godot-Game-Template), MIT). This module's edge is its Spanish documentation.

### Extended version
Nothing is for sale. If you miss something (gamepad, chords, more languages), open an issue.

---

Por / By Lio · [github.com/Lio2K](https://github.com/Lio2K)
