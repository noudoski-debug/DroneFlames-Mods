extends RefCounted

var panel: CanvasLayer
var legacy: CanvasLayer

func init_mod(manager: Node) -> void:
	manager.register_hook("on_world_started", _attach)
	manager.register_hook("on_match_tick", _tick)

func _tick(main: Node, world: Node, _delta: float) -> void:
	if not is_instance_valid(panel):
		_attach(main, world)

func _attach(main: Node, _world: Node) -> void:
	if not is_instance_valid(main) or main.net == null or main.net.in_match:
		return
	if is_instance_valid(panel) and panel.get_parent() == main:
		return
	_detach()
	for child in main.get_children():
		if child is CanvasLayer and child.get_script() != null and child.get_script().resource_path == "res://game/local_admin.gd":
			legacy = child
			if legacy.get("shade").visible:
				legacy.call("_close")
			legacy.hide()
			legacy.set_process(false)
	panel = CountryPanel.new()
	panel.name = "CountryAdminPanel"
	main.add_child(panel)

func _detach() -> void:
	if is_instance_valid(panel):
		if panel.get("shade").visible:
			panel.call("_close")
		panel.hide()
		panel.set_process(false)
		panel.queue_free()
	panel = null
	if is_instance_valid(legacy):
		legacy.show()
		legacy.set_process(true)
	legacy = null

func cleanup_mod(manager: Node) -> void:
	manager.unregister_hook("on_world_started", _attach)
	manager.unregister_hook("on_match_tick", _tick)
	_detach()

class CountryPanel extends CanvasLayer:


	const LOCK_FILE = "user://country_admin.cfg"
	var first_entry := ""
	const K = Facility.Kind
	var host_game
	var toggle := Button.new()
	var shade := ColorRect.new()
	var box := VBoxContainer.new()
	var password := LineEdit.new()
	var amount := LineEdit.new()
	var info := Label.new()
	var actions := VBoxContainer.new()
	var previous_pause := false
	var owner_country: Country

	func _ready() -> void:
		host_game = get_parent()
		layer = 115
		toggle.text = "АДМ"
		toggle.custom_minimum_size = Vector2(76, 52)
		toggle.position = Vector2(12, 208)
		toggle.pressed.connect(_open)
		toggle.hide()
		add_child(toggle)
		add_child(shade)
		shade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
		shade.color = Color("071225d9")
		shade.hide()
		var center := CenterContainer.new()
		shade.add_child(center)
		center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
		var panel := PanelContainer.new()
		var bg := StyleBoxFlat.new()
		bg.bg_color = Color("14263c")
		bg.set_corner_radius_all(16)
		bg.set_content_margin_all(22)
		panel.add_theme_stylebox_override("panel", bg)
		center.add_child(panel)
		panel.add_child(box)
		box.custom_minimum_size.x = 508
		box.add_theme_constant_override("separation", 12)
		var title := Label.new()
		title.text = "УПРАВЛЕНИЕ СТРАНОЙ"
		title.add_theme_font_size_override("font_size", 25)
		title.modulate = Color("79e2cd")
		box.add_child(title)
		password.secret = true
		password.placeholder_text = "Пароль администратора"
		password.custom_minimum_size.y = 54
		password.text_submitted.connect(func(_s): _login())
		box.add_child(password)
		_button(box, "Войти", _login)
		box.add_child(actions)
		actions.add_theme_constant_override("separation", 9)
		amount.placeholder_text = "Сумма от 1 до 100 000 000"
		amount.text = "1000000"
		amount.virtual_keyboard_type = LineEdit.KEYBOARD_TYPE_NUMBER
		amount.custom_minimum_size.y = 52
		actions.add_child(amount)
		_button(actions, "Пополнить казну", _grant)
		_button(actions, "Заполнить склады", _supply)
		_button(actions, "Развить страну и усилить гарнизоны", _develop)
		info.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		info.custom_minimum_size = Vector2(508, 66)
		box.add_child(info)
		_button(box, "Закрыть", _close)

	func _button(parent: Control, caption: String, fn: Callable) -> void:
		var b := Button.new()
		b.text = caption
		b.custom_minimum_size.y = 54
		b.pressed.connect(fn)
		parent.add_child(b)

	func _available() -> bool:
		return not host_game.in_menu and host_game.net != null and not host_game.net.in_match and not GameConfig.tutorial and host_game.world.player != null and not host_game.world.player.eliminated and not host_game.menus.is_open()

	func _input(event: InputEvent) -> void:
		if shade.visible and event is InputEventKey and event.pressed and event.keycode == KEY_ESCAPE:
			get_viewport().set_input_as_handled()
			_close()

	func _process(_delta: float) -> void:
		var ok := _available()
		if shade.visible and (not ok or owner_country != host_game.world.player):
			_close()
		toggle.visible = ok and not shade.visible

	func _open() -> void:
		if not _available(): return
		host_game.set_meta("admin_open", true)
		owner_country = host_game.world.player
		previous_pause = host_game._paused
		host_game._paused = true
		host_game._apply_speed()
		password.clear()
		first_entry = ""
		password.placeholder_text = "Пароль" if FileAccess.file_exists(LOCK_FILE) else "Придумайте пароль от 6 символов"
		password.show()
		box.get_child(2).show()
		actions.hide()
		info.text = "Одиночная игра · симуляция приостановлена"
		shade.show()
		toggle.hide()

	func _close() -> void:
		first_entry = ""
		host_game.remove_meta("admin_open")
		password.clear()
		actions.hide()
		shade.hide()
		if not host_game.in_menu and not host_game.net.in_match and owner_country == host_game.world.player and not host_game.menus.is_open():
			host_game._paused = previous_pause
			host_game._apply_speed()
		owner_country = null

	func _login() -> void:
		if not shade.visible or not password.visible: return
		var cfg := ConfigFile.new()
		if not FileAccess.file_exists(LOCK_FILE):
			if password.text.length() < 6:
				info.text = "Введите минимум 6 символов"
				return
			if first_entry.is_empty():
				first_entry = password.text
				password.clear()
				info.text = "Повторите пароль"
				return
			if first_entry != password.text:
				first_entry = ""
				password.clear()
				info.text = "Пароли различаются. Задайте пароль заново"
				return
			first_entry = ""
			var salt := Crypto.new().generate_random_bytes(16).hex_encode()
			cfg.set_value("lock", "salt", salt)
			cfg.set_value("lock", "digest", (salt + password.text).sha256_text())
			if cfg.save(LOCK_FILE) != OK:
				info.text = "Не удалось сохранить пароль"
				return
		elif cfg.load(LOCK_FILE) != OK or (str(cfg.get_value("lock", "salt", "")) + password.text).sha256_text() != str(cfg.get_value("lock", "digest", "")):
			info.text = "Неверный пароль"
			password.clear()
			return
		password.clear()
		password.hide()
		box.get_child(2).hide()
		actions.show()
		info.text = "Казна · %d\nРазвитие даст минимум 1 млн, запасы и новые здания." % owner_country.money

	func _allowed() -> bool:
		return shade.visible and actions.visible and _available() and owner_country == host_game.world.player

	func _grant() -> void:
		if not _allowed(): return
		var n := amount.text.strip_edges()
		if not n.is_valid_int() or n.length() > 9 or n.to_int() < 1 or n.to_int() > 100000000:
			info.text = "Введите целое число от 1 до 100 000 000"
			return
		owner_country.money += n.to_int()
		host_game.world.changed.emit()
		info.text = "Зачислено %s · Казна %d" % [n, owner_country.money]

	func _fill() -> void:
		for key: String in Economy.TRADE_RES + ["fuel"]:
			var cap: int = host_game.world.econ.res_cap(owner_country, key)
			owner_country.set(key, maxi(int(owner_country.get(key)), cap))

	func _supply() -> void:
		if not _allowed(): return
		_fill()
		host_game.world.changed.emit()
		info.text = "Склады пополнены до текущей вместимости"

	func _develop() -> void:
		if not _allowed(): return
		var w: GameWorld = host_game.world
		var c := owner_country
		if c.capital_id < 0 or c.capital_id >= w.cities.size():
			info.text = "Сначала основайте столицу"
			return
		var capital: City = w.cities[c.capital_id]
		if capital.country_id != c.id:
			info.text = "Столица вне вашего контроля"
			return
		c.money = maxi(c.money, 1000000)
		c.earned = maxi(c.earned, int(Rail.DEV_LEVELS.back()))
		w.rail.dev_pts[c.id] = maxi(c.earned, w.rail.points_of(c.id))
		w.rail.dev_level[c.id] = Rail.DEV_LEVELS.size() - 1
		var present := {}
		for f: Facility in w.mil.facilities:
			if f != null and f.country_id == c.id:
				present[f.kind] = true
		var added := 0
		var missing := 0
		var old_mode: bool = w.mil._no_construct
		w.mil._no_construct = true
		for kind: int in [K.POWER_PLANT, K.BARRACKS, K.FARM, K.CIV_FACTORY, K.REFINERY, K.DRONE_FACTORY, K.AIRFIELD, K.SOLAR, K.POLICE_STATION]:
			if present.has(kind): continue
			if w.mil.auto_place(kind, capital.center, c, maxi(6, capital.radius), 56) != null:
				added += 1
			else:
				missing += 1
		w.mil._no_construct = old_mode
		for f: Facility in w.mil.facilities.duplicate():
			if f == null or f.country_id != c.id or not Economy.UPG_RES.has(f.kind) or not w.mil.alive(f): continue
			while f.level < Economy.MAX_LEVEL:
				if w.econ.is_deep(f.kind):
					f.upg_t = 0.0
					w.econ._deep_finish(f)
				else:
					f.level += 1
					w.econ._place_extra(f)
		w.econ._cap_bonus.erase(c.id)
		w.econ.draw_ver += 1
		for city: City in w.cities:
			if city != null and city.country_id == c.id:
				city.garrison_max = maxf(city.garrison_max, city.garrison_cap())
				city.garrison = city.garrison_max
		_fill()
		w.changed.emit()
		info.text = "Развитие 4/4 · Казна %d\nНовых зданий %d · Не размещено %d" % [c.money, added, missing]
