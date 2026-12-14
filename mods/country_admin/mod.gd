extends RefCounted

var panel: CanvasLayer
var legacy: CanvasLayer

var catalog_manager: Node
var pinned_card: Dictionary = {}

func _unpin() -> void:
	if not is_instance_valid(catalog_manager) or pinned_card.is_empty(): return
	var cards = catalog_manager.get("_builtin_catalog_cache")
	if cards is Array:
		for i in range(cards.size()-1,-1,-1):
			if is_same(cards[i],pinned_card): cards.remove_at(i)
	pinned_card = {}

func _pin(entries: Array) -> void:
	_unpin()
	var cards = catalog_manager.get("_builtin_catalog_cache")
	if not cards is Array: return
	if cards.is_empty() and catalog_manager.has_method("_scan_builtin_catalog"):
		catalog_manager.call("_scan_builtin_catalog")
	for item in entries:
		if item.get("id","") == "country_admin":
			pinned_card = item.duplicate(true)
			pinned_card["_is_builtin"] = false
			cards.push_front(pinned_card)
			return

func init_mod(manager: Node) -> void:
	catalog_manager = manager
	if manager.has_signal("catalog_loaded") and manager.get("catalog_mods") is Array:
		manager.connect("catalog_loaded", _pin)
		_pin(manager.get("catalog_mods"))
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
	if manager.has_signal("catalog_loaded") and manager.is_connected("catalog_loaded", _pin):
		manager.disconnect("catalog_loaded", _pin)
	_unpin()
	catalog_manager = null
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
	var home := VBoxContainer.new()
	var wars := VBoxContainer.new()
	var opponents := OptionButton.new()
	var confirm_id := -1
	var confirm_button := Button.new()
	var report := PackedStringArray()
	const CIVIL = [K.POWER_PLANT, K.SOLAR, K.SOLAR_FARM, K.REFINERY, K.FARM, K.CIV_FACTORY, K.POLICE_STATION, K.SAWMILL]
	const BASES = [K.BARRACKS, K.AIRFIELD, K.DRONE_FACTORY, K.DRONE_PORT, K.MISSILE_FACTORY, K.TEL, K.AD_RADAR, K.AD_EW, K.AD_SAM, K.AD_PATRIOT, K.AD_INT, K.AD_MFG, K.AD_SPAAG, K.DUGOUT, K.COASTAL_ASM, K.NAVAL_BASE]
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
		actions.add_child(home)
		actions.add_child(wars)
		var row := HBoxContainer.new()
		home.add_child(row)
		amount.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		row.add_child(amount)
		_button(row, "В казну", _grant)
		var grid := GridContainer.new()
		grid.columns = 2
		home.add_child(grid)
		_button(grid, "Восстановить всё", _repair)
		_button(grid, "Расширить границы", _expand)
		_button(grid, "Нефть и рудники", _oil)
		_button(grid, "Военные объекты", _bases)
		_button(grid, "Склады и ракеты", _supply)
		_button(grid, "Управление войной", _war_page)
		_button(home, "Полное развитие и все запасы", _develop)
		opponents.custom_minimum_size.y = 54
		wars.add_child(opponents)
		opponents.item_selected.connect(_reset_confirm)
		_button(wars, "Заключить перемирие", _truce)
		confirm_button.text = "Победить и присоединить страну"
		confirm_button.custom_minimum_size.y = 56
		confirm_button.pressed.connect(_win)
		wars.add_child(confirm_button)
		_button(wars, "← Управление страной", _home)
		info.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		info.custom_minimum_size = Vector2(508, 66)
		box.add_child(info)
		_button(box, "Закрыть", _close)

	func _button(parent: Control, caption: String, fn: Callable) -> void:
		var b := Button.new()
		b.text = caption
		b.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		b.custom_minimum_size.y = 54
		b.pressed.connect(fn)
		parent.add_child(b)

	func _available() -> bool:
		return not RankedRules.active() and not host_game.in_menu and host_game.net != null and not host_game.net.in_match and not GameConfig.tutorial and host_game.world.player != null and not host_game.world.player.eliminated and not host_game.menus.is_open()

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
		_home()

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

	func _home() -> void:
		wars.hide()
		home.show()
		confirm_id = -1
		info.text = "Казна %d · Городов %d\nПолное развитие включает расширение границ." % [owner_country.money, owner_country.city_ids.size()]

	func _ready_country() -> bool:
		if not _allowed(): return false
		var w: GameWorld = host_game.world
		var id := owner_country.capital_id
		if id < 0 or id >= w.cities.size() or w.cities[id].country_id != owner_country.id:
			info.text = "Сначала основайте столицу"
			return false
		return true

	func _stock() -> void:
		_fill()
		for i in owner_country.missile_stock.size():
			owner_country.missile_stock[i] = maxi(999, owner_country.missile_stock[i])

	func _supply() -> void:
		if not _allowed(): return
		_stock()
		host_game.world.changed.emit()
		info.text = "Склады заполнены. По 999 или больше ракет каждого типа (%d)." % owner_country.missile_stock.size()

	func _restore() -> int:
		var w: GameWorld = host_game.world
		var c := owner_country
		var count := 0
		for f: Facility in w.mil.facilities:
			if f == null or f.country_id != c.id: continue
			if f.restore_t > 0.0 or w.mil.can_restore(f):
				w.mil._restore_tick(f, f.restore_t + 1.0)
				count += 1
			if not f.craters.is_empty():
				f.craters.clear()
				f.repair_t = 0.0
				count += 1
			if f.hp > 0.0 and f.hp < 100.0:
				f.hp = 100.0
				count += 1
		for u: Unit in w.army.units:
			if u.country_id == c.id and u.alive() and u.hp < u.max_hp:
				u.hp = u.max_hp
				count += 1
		for i in range(w.ruins.size() - 1, -1, -1):
			var obj := int(w.ruins[i][0])
			if obj < 0 or obj >= w.obj_state.size() or w.obj_state[obj] != 1: continue
			var x := int(w.obj_x[obj])
			var y := int(w.obj_y[obj])
			if w.data.inside(x,y) and w.data.get_owner_id(x,y) == c.id:
				w.obj_state[obj] = 0
				w._mark_obj_chunk(obj)
				w.ruins.remove_at(i)
				count += 1
		for city: City in w.cities:
			if city == null or city.country_id != c.id: continue
			city.garrison_max = maxf(city.garrison_max, city.garrison_cap())
			if city.garrison < city.garrison_max: count += 1
			city.garrison = city.garrison_max
		for st: Dictionary in w.rail.stations:
			if w.rail._station_country(int(st.id)) != c.id: continue
			var obj := int(st.obj)
			if obj >= 0 and w.obj_state[obj] == 1 and float(st.get("bt", 0)) <= 0:
				w.obj_state[obj] = 0
				st.ruin_t = -1.0
				w._mark_obj_chunk(obj)
				count += 1
		for edge: Dictionary in w.rail.edges:
			var cuts: Array = edge.cuts
			for i in range(cuts.size()-1, -1, -1):
				var point: Vector2 = cuts[i][2]
				var cell := Vector2i(point / GameWorld.CELL)
				if w.data.inside(cell.x, cell.y) and w.data.get_owner_id(cell.x, cell.y) == c.id:
					cuts.remove_at(i)
					w.rail.layer.mark_rect(Rect2(point - Vector2(12,12), Vector2(24,24)))
					count += 1
		w.changed.emit()
		return count

	func _repair() -> void:
		if _ready_country():
			info.text = "Восстановление завершено · Исправлено %d\nЗдания, гарнизоны, взлётные полосы и железная дорога" % _restore()

	func _grow(extra: int) -> int:
		var w: GameWorld = host_game.world
		var total := 0
		for id in owner_country.city_ids:
			var city: City = w.cities[id]
			if city.country_id != owner_country.id: continue
			var limit := maxi(city.claim_max, mini(144, city.claim_max + extra))
			if city.claim_done and limit == city.claim_max: continue
			city.claim_max = limit
			city.claim_v = 2
			if city.claim_done or city.frontier.is_empty():
				city.claim_done = false
				city.frontier = [Vector3i(city.center.x, city.center.y, 0)]
				city.visited = {city.center.y * w.data.w + city.center.x: true}
			for step in range(2 * limit + 8):
				if city.claim_done: break
				total += w._grow_city(city, true).size()
			if city.claim_done: city.visited.clear()
		w._checkpoints_dirty = true
		w._flush_territory()
		w.changed.emit()
		return total

	func _expand() -> void:
		if not _ready_country(): return
		info.text = "Присоединено свободных клеток · %d" % _grow(16)

	func _extractors() -> int:
		var w: GameWorld = host_game.world
		var c := owner_country
		var placed := 0
		var old: bool = w.mil._no_construct
		w.mil._no_construct = true
		for res: String in ["oil","metal","titanium","precious","uranium"]:
			var need := 3 if res == "oil" else 1
			var kind := K.OIL_RIG if res == "oil" else (K.URANIUM_MINE if res == "uranium" else K.MINE)
			for f: Facility in w.mil.facilities:
				if f != null and f.country_id == c.id and f.kind == kind and str(f.deposit.get("res","")) == res: need -= 1
			if need <= 0: continue
			for dep: Dictionary in w.econ.deposits:
				if need <= 0: break
				if dep.res != res or dep.mine != null or int(dep.left) <= 0: continue
				var at: Vector2i = dep.cell
				if w.data.get_owner_id(at.x,at.y) != c.id: continue
				if w.mil.build(kind, at, c, null, true) != null:
					need -= 1
					placed += 1
			var cap: City = w.cities[c.capital_id]
			for radius in range(cap.radius + 5, 65, 6):
				if need <= 0: break
				for a in range(0,360,20):
					if need <= 0: break
					var at := cap.center + Vector2i((Vector2.RIGHT.rotated(deg_to_rad(a))*radius).round())
					if not w.data.inside(at.x,at.y) or w.data.get_owner_id(at.x,at.y) != c.id: continue
					if not w.econ._deposit_spot_ok(at, 9, c.id): continue
					w.econ.add_deposit(at,res,false,30000)
					if w.mil.build(kind, at, c, null, true) == null: break
					need -= 1
					placed += 1
		w.mil._no_construct = old
		return placed

	func _oil() -> void:
		if not _ready_country(): return
		var n := _extractors()
		_upgrade()
		info.text = "Новых добывающих предприятий · %d\nЦель — три вышки и по шахте на каждый вид руды." % n

	func _build(kinds: Array) -> int:
		var w: GameWorld = host_game.world
		var c := owner_country
		var have := {}
		for f: Facility in w.mil.facilities:
			if f != null and f.country_id == c.id: have[f.kind] = true
		var old: bool = w.mil._no_construct
		w.mil._no_construct = true
		var added := 0
		report.clear()
		for kind: int in kinds:
			if have.has(kind): continue
			var built := false
			for id in c.city_ids:
				var city: City = w.cities[id]
				if w.mil.auto_place(kind,city.center,c,maxi(6,city.radius),64) != null:
					added += 1
					built = true
					break
			if not built: report.append(Military.title_of(kind))
		w.mil._no_construct = old
		w.changed.emit()
		return added

	func _reinforce() -> int:
		var w: GameWorld = host_game.world
		var c := owner_country
		var count := 0
		for f: Facility in w.mil.facilities:
			if f == null or f.country_id != c.id or not w.mil.alive(f): continue
			if f.kind == K.BARRACKS:
				for i in range(w.army.units_of(f).size(),w.army.cap_of(f)):
					var t: int = w.army._next_type(f)
					if t < 0: break
					w.army._spawn(f,t)
					count += 1
			elif f.kind == K.AIRFIELD:
				for t: int in [Aircraft.Type.FIGHTER, Aircraft.Type.BOMBER, Aircraft.Type.HELI, Aircraft.Type.ATTACK]:
					if w.mil.air.count(c.id,t) > 0: continue
					var cash := c.money
					c.money = maxi(cash,100000)
					_fill()
					if w.mil.air.buy(f,t,c) == "": count += 1
					c.money = cash
					_fill()
		return count

	func _bases() -> void:
		if not _ready_country(): return
		var n := _build(BASES)
		var units := _reinforce()
		info.text = "Объектов +%d · Пополнение +%d" % [n,units] + _missing()

	func _missing() -> String:
		if report.is_empty(): return ""
		return "\nБез места (%d) · %s" % [report.size(), ", ".join(report.slice(0, 3))]

	func _upgrade() -> void:
		var w: GameWorld = host_game.world
		for f: Facility in w.mil.facilities.duplicate():
			if f == null or f.country_id != owner_country.id or not Economy.UPG_RES.has(f.kind) or not w.mil.alive(f): continue
			while f.level < Economy.MAX_LEVEL:
				if Economy.is_deep(f.kind):
					f.upg_t = 0.0
					w.econ._deep_finish(f)
				else:
					f.level += 1
					w.econ._place_extra(f)
		w.econ._cap_bonus.erase(owner_country.id)
		w.econ.draw_ver += 1
		w.changed.emit()

	func _develop() -> void:
		if not _ready_country(): return
		var w: GameWorld = host_game.world
		var c := owner_country
		c.money = maxi(c.money, 10000000)
		c.earned = maxi(c.earned, int(Rail.DEV_LEVELS.back()))
		w.rail.dev_pts[c.id] = maxi(c.earned,w.rail.points_of(c.id))
		w.rail.dev_level[c.id] = Rail.DEV_LEVELS.size()-1
		_restore()
		var cells := _grow(24)
		var count := _extractors() + _build(CIVIL + BASES)
		_upgrade()
		_reinforce()
		_stock()
		w.changed.emit()
		info.text = "Развитие 4/4 · +%d клеток · +%d зданий" % [cells,count] + _missing()

	func _war_page() -> void:
		if not _ready_country(): return
		home.hide()
		wars.show()
		opponents.clear()
		for enemy: Country in host_game.world.countries:
			if _enemy_ok(enemy):
				opponents.add_item("%s · городов %d" % [enemy.name,enemy.city_ids.size()],enemy.id)
		_reset_confirm(0)

	func _enemy_ok(enemy: Country) -> bool:
		return enemy != null and enemy != owner_country and not enemy.eliminated and host_game.world.diplo.at_war(owner_country.id, enemy.id)

	func _reset_confirm(_idx: int) -> void:
		confirm_id = -1
		confirm_button.text = "Победить и присоединить страну"
		confirm_button.disabled = opponents.item_count == 0
		wars.get_child(1).disabled = confirm_button.disabled
		info.text = "Выберите противника" if opponents.item_count else "Сейчас нет активных войн"

	func _target() -> Country:
		if not _ready_country() or not wars.visible or opponents.selected < 0: return null
		var enemy: Country = host_game.world.country_by_id(opponents.get_selected_id())
		if not _enemy_ok(enemy):
			_war_page()
			return null
		return enemy

	func _truce() -> void:
		var enemy := _target()
		if enemy == null: return
		host_game.world.diplo._set_rel(owner_country.id, enemy.id, Diplomacy.Rel.TRUCE)
		_war_page()
		info.text = "Перемирие · " + enemy.name

	func _win() -> void:
		var enemy := _target()
		if enemy == null: return
		var w: GameWorld = host_game.world
		var c := owner_country
		if confirm_id != enemy.id:
			confirm_id = enemy.id
			confirm_button.text = "Подтвердить присоединение"
			info.text = "Все города и земли страны «%s» перейдут вам. Отменить нельзя." % enemy.name
			return
		confirm_id = -1
		if w.diplo.conf == null:
			w.diplo.conf = Diplomacy.PeaceConfS.new(w.diplo)
		var conf = w.diplo.conf
		if conf.applying or not conf.active.is_empty():
			info.text = "Дождитесь окончания мирной конференции"
			return
		var terr := []
		for city: City in w.cities:
			if city != null and city.country_id == enemy.id:
				terr.append({"city":city.id,"by":c.id,"mode":"annex"})
		if terr.is_empty() or terr.size() != enemy.city_ids.size():
			info.text = "Список городов изменился. Откройте панель заново"
			return
		w._enc_drain()
		conf._apply({"id":-2,"def":enemy.id,"name":enemy.name,"parts":[c.id],"terr":terr})
		if not enemy.city_ids.is_empty():
			info.text = "Переданы не все города"
			return
		var own: PackedByteArray = w.data.owners
		var idx := own.find(enemy.id)
		while idx >= 0:
			own[idx] = c.id
			idx = own.find(enemy.id, idx + 1)
		w.data.owners = own
		w.data.owners_dirty = true
		for f: Facility in w.mil.facilities:
			if f != null and f.country_id == enemy.id: f.country_id = c.id
		enemy.eliminated = true
		w.session._cleanup(enemy)
		c.captured += terr.size()
		w._checkpoints_dirty = true
		w._flush_territory()
		w.changed.emit()
		_war_page()
		info.text = "Победа · %s. Получено городов %d" % [enemy.name,terr.size()]
