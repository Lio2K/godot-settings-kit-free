extends SceneTree
var fails := 0
func ck(name: String, cond: bool, extra := "") -> void:
	print(("OK    " if cond else "FALLO ") + name + " " + extra)
	if not cond: fails += 1
func _initialize() -> void:
	await process_frame
	var S = root.get_node("Settings")
	var mode := OS.get_environment("PHASE")
	if mode == "2":
		ck("persist: volumen tras reinicio", is_equal_approx(S.volume, 0.4), str(S.volume))
		ck("persist: idioma tras reinicio", S.language == "en", S.language)
		ck("persist: tecla move_left=Q", S.keys["move_left"] == KEY_Q, str(S.keys["move_left"]))
		ck("persist: InputMap move_left tiene evento Q", InputMap.action_get_events("move_left").size()==1 and InputMap.action_get_events("move_left")[0].physical_keycode == KEY_Q)
		ck("persist: tr en inglés", S.tr("SETTINGS_TITLE") == "Settings", S.tr("SETTINGS_TITLE"))
		# fichero manipulado
		var f := FileAccess.open("user://settings.cfg", FileAccess.WRITE)
		f.store_string("[general]\nvolume=\"hola\"\nfullscreen=7\nlanguage=\"fr\"\n[keys]\nmove_left=-5\nmove_right=\"x\"\n")
		f.close()
		S.volume = 1.0; S.language = "es"; S.keys = S.DEFAULT_KEYS.duplicate()
		S.load_settings()
		ck("tamper: volumen inválido ignorado", S.volume == 1.0)
		ck("tamper: idioma fr ignorado", S.language == "es")
		ck("tamper: fullscreen no-bool ignorado", S.fullscreen == false)
		ck("tamper: teclas inválidas ignoradas", S.keys["move_left"] == KEY_A and S.keys["move_right"] == KEY_D)
		f = FileAccess.open("user://settings.cfg", FileAccess.WRITE)
		f.store_string("esto no es cfg [[[")
		f.close()
		S.load_settings()
		ck("tamper: fichero corrupto no rompe", true)
		f = FileAccess.open("user://settings.cfg", FileAccess.WRITE)
		f.store_string("[general]\nvolume=5.0\n")
		f.close()
		S.load_settings()
		ck("tamper: volumen 5.0 se recorta a 1.0", S.volume == 1.0)
		quit(fails); return
	# FASE 1
	ck("ajustes: defaults", S.volume == 1.0 and S.fullscreen == false and S.keys.size() == 4)
	ck("idioma inicial válido", S.language in ["es","en"], S.language)
	ck("acciones registradas", InputMap.has_action("move_left") and InputMap.has_action("move_down"))
	for a in S.DEFAULT_KEYS:
		var evs = InputMap.action_get_events(a)
		ck("default key " + a, evs.size()==1 and evs[0].physical_keycode == S.DEFAULT_KEYS[a])
	S.set_volume(0.5)
	var bus := AudioServer.get_bus_index("Master")
	ck("volumen 0.5 -> bus dB", absf(AudioServer.get_bus_volume_db(bus) - linear_to_db(0.5)) < 0.01, str(AudioServer.get_bus_volume_db(bus)))
	S.set_volume(7.0); ck("volumen clamp alto", S.volume == 1.0)
	S.set_volume(-3.0); ck("volumen clamp bajo + mute", S.volume == 0.0 and AudioServer.is_bus_mute(bus))
	S.set_volume(0.4); ck("volumen 0.4 sin mute", not AudioServer.is_bus_mute(bus))
	S.set_fullscreen(true); ck("fullscreen flag", S.fullscreen == true, "modo=" + str(DisplayServer.window_get_mode()) + " (headless: sin ventana)")
	S.set_fullscreen(false)
	# idioma
	var cnt := [0]
	S.language_changed.connect(func(): cnt[0] += 1)
	S.set_language("es"); ck("idioma es", S.tr("SETTINGS_TITLE") == "Ajustes" and TranslationServer.get_locale().begins_with("es"), S.tr("SETTINGS_TITLE"))
	S.set_language("en"); ck("idioma en", S.tr("SETTINGS_TITLE") == "Settings", S.tr("SETTINGS_TITLE"))
	S.set_language("fr"); ck("idioma fr rechazado", S.language == "en" and cnt[0] == 2, "señales=" + str(cnt[0]))
	var ok := true
	for k in KitTranslations.MESSAGES:
		for l in KitTranslations.LANGUAGES:
			if not KitTranslations.MESSAGES[k].has(l) or str(KitTranslations.MESSAGES[k][l]) == "": ok = false
	ck("todas las claves tienen es y en", ok)
	S.set_language("es"); ck("ACTION_move_left es", S.tr("ACTION_move_left") == "Mover a la izquierda")
	S.set_language("en"); ck("KEY_TAKEN formato", (S.tr("KEY_TAKEN") % "x").find("x") > 0)
	# rebind
	var r = S.rebind("move_left", KEY_Q)
	ck("rebind libre devuelve ''", r == "" and S.keys["move_left"] == KEY_Q)
	var ev := InputEventKey.new(); ev.physical_keycode = KEY_Q; ev.pressed = true
	Input.parse_input_event(ev)
	ck("input: evento Q coincide con move_left (InputMap)", InputMap.event_is_action(ev, "move_left"))
	ck("input: evento A ya no coincide con move_left", not InputMap.event_is_action(_k(KEY_A), "move_left"))
	await process_frame
	ck("input: Input.is_action_pressed(move_left) tras Q", Input.is_action_pressed("move_left"), "(headless)")
	ev = InputEventKey.new(); ev.physical_keycode = KEY_Q; ev.pressed = false
	Input.parse_input_event(ev)
	ck("rebind: A ya no activa move_left", not InputMap.event_is_action(_k(KEY_A), "move_left"))
	r = S.rebind("move_up", KEY_D)
	ck("conflicto: devuelve move_right", r == "move_right", r)
	ck("conflicto: move_right sin tecla", S.keys["move_right"] == 0 and InputMap.action_get_events("move_right").is_empty())
	ck("key_text sin asignar", S.key_text("move_right") == "(unbound)", S.key_text("move_right"))
	S.set_language("es"); ck("key_text es", S.key_text("move_right") == "(sin asignar)")
	ck("key_text Q", S.key_text("move_left") == "Q", S.key_text("move_left"))
	ck("rebind acción desconocida", S.rebind("jump", KEY_SPACE) == "" and not S.keys.has("jump"))
	ck("rebind misma tecla a la misma acción", S.rebind("move_up", KEY_D) == "" and S.keys["move_up"] == KEY_D)
	S.reset_keys()
	ck("reset_keys", S.keys == S.DEFAULT_KEYS and InputMap.action_get_events("move_right").size()==1)
	# guardar para fase 2
	S.rebind("move_left", KEY_Q); S.set_volume(0.4); S.set_language("en"); S.save_settings()
	var c := ConfigFile.new(); c.load("user://settings.cfg")
	ck("fichero guardado", c.get_value("general","volume") == 0.4 and c.get_value("keys","move_left") == KEY_Q, ProjectSettings.globalize_path("user://settings.cfg"))
	# menú
	var m := Control.new(); m.set_script(load("res://scripts/settings_menu.gd")); root.add_child(m)
	await process_frame
	ck("menú se instancia", is_instance_valid(m) and m.get_child_count() > 0)
	S.set_language("es"); await process_frame
	var labels := []
	_collect(m, labels)
	ck("menú muestra textos es", "Ajustes" in labels and "Controles" in labels, str(labels))
	S.set_language("en"); await process_frame
	labels = []; _collect(m, labels)
	ck("menú muestra textos en tras cambio en caliente", "Settings" in labels and "Controls" in labels, str(labels))
	m.queue_free()
	# escena ejemplo
	var sc = load("res://scenes/example.tscn").instantiate(); root.add_child(sc)
	await process_frame
	ck("escena ejemplo carga", is_instance_valid(sc))
	S.save_settings()
	quit(fails)
func _k(code) -> InputEventKey:
	var e := InputEventKey.new(); e.physical_keycode = code; e.pressed = true; return e
func _collect(n: Node, out: Array) -> void:
	if n is Label or n is Button or n is CheckBox: out.append(n.text)
	for c in n.get_children(): _collect(c, out)
