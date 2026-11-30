extends Node2D

enum Phase { TITLE, GAP, ENTER, TALK, COOK, MINI, LEAVE, CLEAR, OVER }

const WALK_SEC := 1.2
const FIRST_GAP_SEC := 1.5
const NEXT_GAP_SEC := 5.0
const DAY_GOAL := 100
const DAY_GOAL_STEP := 15
const SPEECH_TOP := 802.0
const SPEECH_BOTTOM := 1012.0
const SPEECH_Y0 := 804.0
const SPEECH_LEFT0 := 168.0
const SPEECH_Y1 := 1010.0
const SPEECH_LEFT1 := 42.0
const SPEECH_WIDTH := 1696.0
const SPEECH_PAD := 36.0
const HINT_PAD := 120.0
const HINT_TITLE := "ПОДСКАЗКА:"
const RAVEN_TITLE := "Ворон:"
const NOTE_BODY := "Зелья готовятся по просьбе гостя нашего. Рецепт я оставила в книге, ингредиенты ищи в мешке!\n\nКогда свечу используешь — смотри, чтобы ничего не перегорело, а когда в ступке мелешь — перетирай везде, где увидишь слишком крупные крупицы."
const NOTE_SIGN := "- Баба Яга"
const NOTE_PAD := 44.0
const NOTE_GAP := 22.0
const NOTE_BAR_W := 18.0
const NOTE_BAR_EDGE := 14.0
const NOTE_BAR_GAP := 12.0
const NOTE_WHEEL := 64.0
const NOTE_BOOK := "Чтобы посмотреть все рецепты, смотри в книгу рецептов:"
const NOTE_CANDLE := "Когда используешь свечу, появятся две шкалы — красная и зеленая. Доведи зеленую до конца, но следи, чтобы красная шкала не заполнилась:"
const NOTE_MORTAR := "Когда используешь ступку — кликай нужными клавишами на мыши по значкам. Ты поймешь, какую нажимать — она будет отмечена красным цветом:"
const NOTE_BOOK_OPEN := preload("res://art/tutorial/book_open.png")
const NOTE_BOOK_PAGES := preload("res://art/tutorial/book_pages.png")
const NOTE_CANDLE_TEX := preload("res://art/tutorial/candle.png")
const NOTE_MORTAR_TEX := preload("res://art/tutorial/mortar.png")
const NoteBarScript := preload("res://scripts/note_bar.gd")
const DAY_PRAISE: PackedStringArray = [
	"Мне немного КАРжется, что ты сегодня старался.",
	"КАРРРкой же ты молодец.",
	"Ты КАРнечно не Баба Яга, но зелья варишь лучше неё.",
]
const STORY_DAYS := 3
const CINEMA_FADE := 1.8
const KASHCHEI_BBOX := Rect2(1075, 8, 232, 652)
const KASHCHEI_TEX := preload("res://art/Кащей.png")
const INTRO_TEX := preload("res://art/начальная заставка.png")
const BAD_ENDING_TEX := preload("res://art/плохая концовка.png")
const GOOD_ENDING_TEX := preload("res://art/хорошая концовка.png")
const RAVEN_TEX := preload("res://art/Ворон.png")
const RAVEN_PRESSED := preload("res://art/Ворон нажат.png")
const POT_BUBBLE := preload("res://art/Котел с пузыр.png")
const MUSIC_ON := preload("res://art/music/on.png")
const MUSIC_ON_PRESSED := preload("res://art/music/on_pressed.png")
const MUSIC_OFF := preload("res://art/music/off.png")
const MUSIC_OFF_PRESSED := preload("res://art/music/off_pressed.png")
const SURE_TEX := preload("res://art/ui/sure.png")
const YES_TEX := preload("res://art/ui/yes.png")
const YES_PRESSED := preload("res://art/ui/yes_pressed.png")
const NO_TEX := preload("res://art/ui/no.png")
const NO_PRESSED := preload("res://art/ui/no_pressed.png")
const GIVE_TEX := preload("res://art/ui/give.png")
const GIVE_PRESSED := preload("res://art/ui/give_pressed.png")
const CONTINUE_TEX := preload("res://art/menu/continue.png")
const CONTINUE_PRESSED := preload("res://art/menu/continue_pressed.png")
const PropScene := preload("res://prop_button.tscn")
const KASHCHEI_LINES: PackedStringArray = [
	"День окончился, я пришел за своей долей.",
	"Итак, я пришел за деньгами.",
	"Пора рассчитаться. Монеты на стол.",
	"Срок вышел. Я заберу то, что мне причитается.",
]
const RAVEN_TIPS: PackedStringArray = [
	"Если забыл рецепт — посмотри в книгу.",
	"Постарайся не делать ошибок.",
	"Ингредиенты лежат в мешке, бери сколько нужно.",
	"Сначала подготовь траву и только потом лей её в котёл.",
	"Четыре ошибки — и гость уйдёт ни с чем.",
	"Чем меньше промахов, тем больше монет за зелье.",
	"Следи за целью дня: недобранные монеты обернутся бедой.",
]
const MINI_HINTS := {
	"instr_a": "Вовремя нажимай нужной кнопкой мыши по значкам!",
	"instr_b": "Доведи продукт до готовности, но не допусти перегрева!",
}
const CARRY_TEXTURES := {
	"ingr_a": preload("res://art/ingredients/ingr_a.png"),
	"ingr_b": preload("res://art/ingredients/ingr_b.png"),
	"ingr_c": preload("res://art/ingredients/ingr_c.png"),
	"ingr_d": preload("res://art/ingredients/ingr_d.png"),
	"ingr_f": preload("res://art/ingredients/ingr_f.png"),
}
const CRUMBS_TEXTURE := preload("res://art/crumbs.png")
const ASH_TEXTURE := preload("res://art/ash.png")
const BAG_EMPTY := preload("res://art/bag/empty.png")
const BAG_ART := {
	"ingr_a": [preload("res://art/bag/ingr_a.png"), preload("res://art/bag/ingr_a_pressed.png")],
	"ingr_b": [preload("res://art/bag/ingr_b.png"), preload("res://art/bag/ingr_b_pressed.png")],
	"ingr_c": [preload("res://art/bag/ingr_c.png"), preload("res://art/bag/ingr_c_pressed.png")],
	"ingr_d": [preload("res://art/bag/ingr_d.png"), preload("res://art/bag/ingr_d_pressed.png")],
	"ingr_f": [preload("res://art/bag/ingr_f.png"), preload("res://art/bag/ingr_f_pressed.png")],
}
const BrewMiniScript := preload("res://scripts/brew_mini.gd")

var phase := Phase.TITLE
var day := 1
var money := 0
var earned := 0
var goal := DAY_GOAL
var guests := 0
var bad_number := 0
var step_index := 0
var guest_id := ""
var potion_id := ""
var selected := ""
var guests_pool: Array[String] = []
var potions_pool: Array[String] = []
var _token := 0
var _tween: Tween
var _pot_shake: Tween
var _pot_home := Vector2.ZERO
var _pot_shaking := false
var _after_speech: Callable = Callable()
var _cells: Dictionary = {}
var _bag_icons: Dictionary = {}
var _music: AudioStreamPlayer
var _mortar_sound: AudioStreamPlayer
var _candle_sound: AudioStreamPlayer
var _pot_sound: AudioStreamPlayer
var _guest_sound: AudioStreamPlayer
var _awaiting_pot := false
var _potion_ready := false
var _mini: Node
var _mini_tool := ""
var _mini_hint := false
var _raven_image: Image
var _hover_label: Label
var _music_button: PropButton
var _music_on := true
var _raven_down := false
var _pot_base := Vector2.ZERO
var _pot_normal_tex: Texture2D
var _last_raven_tip := -1
var _last_praise := -1
var _last_kashchei := -1
var _cinema: Control
var _cinema_picture: TextureRect
var _cinema_caption: Label
var _cinema_earned: Label
var _cinema_tween: Tween
var _cinema_shown := false
var _after_cinema := Callable()
var _note_view: Control
var _note_content: Control
var _note_bar
var _note_offset := 0.0
var _note_max := 0.0

signal _leave_done

@onready var guest: Sprite2D = $Guest
@onready var speech: CanvasItem = $Speech
@onready var speech_label: Label = $Speech/Catcher/Text
@onready var speech_name: Label = $Speech/Catcher/Name
@onready var speech_lines: Control = $Speech/Catcher/Lines
@onready var day_title: Label = $DayTitle
@onready var money_label: Label = $Props/Coins/Money
@onready var errors_label: Label = $Props/Coins/Errors
@onready var goal_label: Label = $Goal
@onready var selected_label: Label = $Props/Bag/Sprite2D/Selected
@onready var bag_interior: CanvasItem = $BagInterior
@onready var recipe_book: CanvasItem = $RecipeBook
@onready var good_day: CanvasItem = $GoodDay
@onready var game_over: CanvasItem = $GameOver
@onready var restart: PropButton = $Restart
@onready var carry: Node2D = $Carry
@onready var carry_icon: Sprite2D = $Carry/Icon
@onready var carry_shadow: Sprite2D = $Carry/Shadow
@onready var give_potion: Button = $GivePotion
@onready var help: PropButton = $Props/Help
@onready var note: Control = $Note


func _ready() -> void:
	randomize()
	_mini = BrewMiniScript.new()
	add_child(_mini)
	_mini.missed.connect(_on_mini_missed)
	_mini.finished.connect(_on_mini_finished)
	_connect_ui()
	_build_cells()
	_setup_audio()
	_layout_note()
	_setup_raven()
	_setup_cinema()
	_setup_hover()
	_setup_music()
	_setup_confirm()
	_setup_give()
	_setup_good_continue()
	_raise_recipe_book()
	_set_tools_enabled(false)
	$Exit.enabled = true
	$Exit.process_mode = Node.PROCESS_MODE_ALWAYS
	_show_title()
	_open_menu()


func _connect_ui() -> void:
	$Props/Quest.clicked.connect(_on_quest)
	help.clicked.connect(_on_help)
	$Note/Catcher.gui_input.connect(_on_note_input)
	$Note/Window.gui_input.connect(_on_note_wheel)
	$Props/Book.clicked.connect(_on_book)
	$Props/Mortar.clicked.connect(func() -> void: _on_tool("instr_a"))
	$Props/Candle.clicked.connect(func() -> void: _on_tool("instr_b"))
	$Props/Cauldron.clicked.connect(func() -> void: _on_tool("instr_c"))
	$Props/Bag.clicked.connect(_on_bag)
	restart.clicked.connect(_on_restart)
	$Exit.clicked.connect(_on_exit)
	$ExitConfirm/Window/Yes.pressed.connect(_on_exit_yes)
	$ExitConfirm/Window/No.pressed.connect(_on_exit_no)
	$Speech/Catcher.gui_input.connect(_on_speech_input)
	$DayTitle.gui_input.connect(_on_title_input)
	$GoodDay/Catcher.gui_input.connect(_on_good_day_input)
	$RecipeBook/Catcher.gui_input.connect(_on_recipe_input)
	$BagInterior/Catcher.gui_input.connect(_on_bag_backdrop)
	give_potion.pressed.connect(_on_give_potion)
	$Menu/Start.pressed.connect(_on_menu_start)
	$Menu/Quit.pressed.connect(_on_menu_quit)


func _build_cells() -> void:
	var host: Sprite2D = $BagInterior/Sprite2D
	var empty := Sprite2D.new()
	empty.texture = BAG_EMPTY
	empty.centered = true
	host.add_child(empty)
	for entry in GameCatalog.BAG_CELLS:
		var rect: Rect2 = entry[0]
		var ingredient: String = entry[1]
		var icon := Sprite2D.new()
		icon.texture = BAG_ART[ingredient][0]
		icon.centered = true
		host.add_child(icon)
		_bag_icons[ingredient] = icon
		var cell := ColorRect.new()
		cell.color = Color(1, 1, 1, 0)
		cell.position = rect.position - GameCatalog.VIEW_CENTER
		cell.size = rect.size
		cell.mouse_filter = Control.MOUSE_FILTER_STOP
		cell.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
		cell.z_as_relative = false
		cell.z_index = 40
		cell.gui_input.connect(_on_cell_input.bind(ingredient))
		host.add_child(cell)
		_cells[ingredient] = cell


func _setup_audio() -> void:
	_music = _make_player("res://audio/фоновая музыка.mp3", true)
	_mortar_sound = _make_player("res://audio/звук ступки.mp3", true)
	_candle_sound = _make_player("res://audio/свеча миниигра.mp3", true)
	_pot_sound = _make_player("res://audio/котел кипит.mp3", true)
	_guest_sound = _make_player("res://audio/гость зашел.mp3", false)
	_music.play()


func _make_player(path: String, looping: bool) -> AudioStreamPlayer:
	var stream := (load(path) as AudioStreamMP3).duplicate() as AudioStreamMP3
	stream.loop = looping
	var player := AudioStreamPlayer.new()
	player.stream = stream
	add_child(player)
	return player


func _announce_guest(gap: float, token: int) -> void:
	var delay := maxf(gap - 1.0, 0.0)
	if delay > 0.0 and not await _wait(delay, token):
		return
	if _current(token):
		_guest_sound.play()


func _play_mini_sound(tool_id: String) -> void:
	_stop_mini_sound()
	var player := _mortar_sound if tool_id == "instr_a" else _candle_sound
	player.play()


func _stop_mini_sound() -> void:
	if _mortar_sound:
		_mortar_sound.stop()
	if _candle_sound:
		_candle_sound.stop()


func _show_title() -> void:
	phase = Phase.TITLE
	_close_panels()
	speech.visible = false
	good_day.visible = false
	game_over.visible = false
	restart.visible = false
	restart.enabled = false
	guest.visible = false
	_reset_brew()
	if day == STORY_DAYS + 1:
		day_title.text = "Бесконечный режим!\nДЕНЬ %d" % day
	else:
		day_title.text = "ДЕНЬ %d" % day
	day_title.visible = true
	_mini_hint = false
	$Speech/Catcher.mouse_filter = Control.MOUSE_FILTER_STOP
	_set_tools_enabled(false)
	help.enabled = false
	_update_money()


func _open_menu() -> void:
	day_title.visible = false
	goal_label.visible = false
	money_label.visible = false
	errors_label.visible = false
	$Exit.visible = false
	if _music_button:
		_music_button.visible = false
	$Menu.visible = true


func _on_menu_start() -> void:
	$Menu.visible = false
	_play_cinema("intro", _enter_shop)


func _enter_shop() -> void:
	day_title.visible = true
	goal_label.visible = true
	money_label.visible = true
	errors_label.visible = true
	$Exit.visible = true
	_music_button.visible = true


func _on_menu_quit() -> void:
	get_tree().quit()


func _on_title_input(event: InputEvent) -> void:
	if phase != Phase.TITLE:
		return
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		phase = Phase.GAP
		day_title.visible = false
		help.enabled = true
		_start_day()


func _start_day() -> void:
	_invalidate()
	var token := _token
	_reset_day()
	_announce_guest(FIRST_GAP_SEC, token)
	await _wait(FIRST_GAP_SEC, token)
	if not _current(token):
		return
	await _visit_loop(token)


func _reset_day() -> void:
	guests = 0
	bad_number = 0
	step_index = 0
	guest_id = ""
	potion_id = ""
	_reset_brew()
	guests_pool = GameCatalog.guest_ids()
	potions_pool = GameCatalog.potion_ids()
	guests_pool.shuffle()
	potions_pool.shuffle()
	_update_money()


func _visit_loop(token: int) -> void:
	while guests < 5 and _current(token):
		await _one_visit(token)
		if not _current(token):
			return
		if guests >= 5:
			break
		phase = Phase.GAP
		_announce_guest(NEXT_GAP_SEC, token)
		await _wait(NEXT_GAP_SEC, token)
		if not _current(token):
			return
	if _current(token):
		_finish_day()


func _one_visit(token: int) -> void:
	if guests_pool.is_empty() or potions_pool.is_empty():
		return
	guest_id = guests_pool.pop_back()
	potion_id = potions_pool.pop_back()
	guests += 1
	bad_number = 0
	step_index = 0
	_reset_brew()
	_update_money()
	_close_panels()
	var bbox := GameCatalog.bbox_of(guest_id)
	guest.texture = GameCatalog.texture_of(guest_id)
	var stand := _stand_position(bbox)
	guest.position = _off_left(bbox, stand.y)
	guest.visible = true
	phase = Phase.ENTER
	if not await _slide_guest(stand, token):
		return
	_show_speech(GameCatalog.order_line(guest_id, potion_id), _resume_cook)
	if not await _wait_leave(token):
		return


func _resume_cook() -> void:
	if not _current(_token) or phase == Phase.TITLE or phase == Phase.OVER or phase == Phase.CLEAR:
		return
	phase = Phase.COOK
	if _potion_ready:
		_set_tools_enabled(false)
		give_potion.visible = true
		return
	_apply_cook_tools()


func _on_tool(tool_id: String) -> void:
	if phase != Phase.COOK or _potion_ready:
		return
	if tool_id == "instr_c" and _awaiting_pot:
		_pour_into_cauldron()
		return
	if selected == "":
		return
	var expected: Array = GameCatalog.step(potion_id, step_index)
	if selected == expected[0] and tool_id == expected[1]:
		_begin_mini(tool_id)
	else:
		_fail_step()


func _begin_mini(tool_id: String) -> void:
	var tex: Texture2D = CARRY_TEXTURES[selected]
	_prop(tool_id).flash_pressed()
	phase = Phase.MINI
	_set_selected("")
	_set_tools_enabled(false)
	_close_panels()
	_mini.start(tool_id, tex)
	_mini_tool = tool_id
	_play_mini_sound(tool_id)
	_show_mini_hint(tool_id)


func _on_mini_finished(tool_id: String) -> void:
	if phase != Phase.MINI:
		return
	phase = Phase.COOK
	_stop_mini_sound()
	_hide_mini_hint()
	_awaiting_pot = true
	_show_processed(tool_id)
	_apply_cook_tools()


func _on_mini_missed() -> void:
	if phase != Phase.MINI:
		return
	bad_number += 1
	_update_money()
	_stop_mini_sound()
	if bad_number >= 4:
		_mini.abort()
		_resolve_failure()
		return
	_mini.suspend()
	_show_speech("Ворон:\n%s" % GameCatalog.raven_line(), _resume_mini)


func _resume_mini() -> void:
	if not _current(_token) or phase == Phase.TITLE or phase == Phase.OVER or phase == Phase.CLEAR:
		return
	phase = Phase.MINI
	_mini.resume()
	_play_mini_sound(_mini_tool)
	_show_mini_hint(_mini_tool)


func _pour_into_cauldron() -> void:
	_awaiting_pot = false
	carry.visible = false
	step_index += 1
	$Props/Cauldron.flash_pressed()
	if step_index >= GameCatalog.step_count(potion_id):
		_set_tools_enabled(false)
		_shake_cauldron()
	else:
		_apply_cook_tools()


func _shake_cauldron() -> void:
	var sprite: Sprite2D = $Props/Cauldron/Sprite2D
	_stop_pot_shake()
	_pot_base = sprite.position
	_pot_normal_tex = sprite.texture
	sprite.texture = POT_BUBBLE
	var shift := (POT_BUBBLE.get_height() - _pot_normal_tex.get_height()) * 0.5 * absf(sprite.scale.y)
	_pot_home = _pot_base + Vector2(0.0, -shift)
	sprite.position = _pot_home
	_pot_shaking = true
	var amp := _pot_normal_tex.get_height() * absf(sprite.scale.y) * 0.05
	_pot_shake = create_tween()
	_pot_shake.tween_method(_pot_offset.bind(sprite, amp), 0.0, 4.5, 4.5)
	_pot_shake.finished.connect(_on_pot_shake_finished)
	_pot_sound.play()


func _pot_offset(time: float, sprite: Sprite2D, amp: float) -> void:
	if not _pot_shaking or not is_instance_valid(sprite):
		return
	var omega := (1.0 / 0.5) / 0.05
	sprite.texture = POT_BUBBLE
	sprite.position = _pot_home + Vector2(sin(time * omega), cos(time * omega)) * amp


func _on_pot_shake_finished() -> void:
	if not _pot_shaking:
		return
	_stop_pot_shake()
	if phase != Phase.COOK:
		return
	_potion_ready = true
	_set_tools_enabled(false)
	give_potion.visible = true


func _stop_pot_shake() -> void:
	var running := _pot_shake
	var was := _pot_shaking
	_pot_shake = null
	_pot_shaking = false
	if was and is_node_ready():
		var sprite := $Props/Cauldron/Sprite2D as Sprite2D
		sprite.position = _pot_base
		if _pot_normal_tex:
			sprite.texture = _pot_normal_tex
	if running and is_instance_valid(running):
		running.kill()
	if _pot_sound:
		_pot_sound.stop()


func _fail_step() -> void:
	_awaiting_pot = false
	_set_selected("")
	_set_tools_enabled(false)
	bad_number += 1
	_update_money()
	if bad_number >= 4:
		_resolve_failure()
	else:
		_show_speech("Ворон:\n%s" % GameCatalog.raven_line(), _resume_cook)


func _on_give_potion() -> void:
	if not _potion_ready or phase != Phase.COOK:
		return
	_potion_ready = false
	give_potion.visible = false
	_resolve_success()


func _prop(tool_id: String) -> PropButton:
	match tool_id:
		"instr_a":
			return $Props/Mortar
		"instr_b":
			return $Props/Candle
		_:
			return $Props/Cauldron


func _resolve_success() -> void:
	phase = Phase.TALK
	_close_panels()
	var pay := GameCatalog.payout(potion_id, bad_number)
	money += pay
	earned += pay
	_update_money()
	_show_speech(GameCatalog.success_line(guest_id), _begin_leave)


func _resolve_failure() -> void:
	phase = Phase.TALK
	_close_panels()
	_show_speech(GameCatalog.failure_line(guest_id), _begin_leave)


func _begin_leave() -> void:
	_leave(_token)


func _leave(token: int) -> void:
	if not _current(token):
		return
	phase = Phase.LEAVE
	var bbox := GameCatalog.bbox_of(guest_id)
	if not await _slide_guest(_off_right(bbox, guest.position.y), token):
		return
	guest.visible = false
	_leave_done.emit()


func _wait_leave(token: int) -> bool:
	await _leave_done
	return _current(token)


func _finish_day() -> void:
	_set_tools_enabled(false)
	help.enabled = false
	_close_panels()
	speech.visible = false
	_mini_hint = false
	$Speech/Catcher.mouse_filter = Control.MOUSE_FILTER_STOP
	guest.visible = false
	_reset_brew()
	_kashchei_visit(_token)


func _kashchei_visit(token: int) -> void:
	guest.texture = KASHCHEI_TEX
	var stand := _stand_position(KASHCHEI_BBOX)
	guest.position = _off_left(KASHCHEI_BBOX, stand.y)
	guest.visible = true
	phase = Phase.ENTER
	if not await _slide_guest(stand, token):
		return
	_last_kashchei = _next_line(KASHCHEI_LINES, _last_kashchei)
	_show_speech("Кащей\n%s" % KASHCHEI_LINES[_last_kashchei], func() -> void: _kashchei_leave(token))


func _kashchei_leave(token: int) -> void:
	if not _current(token):
		return
	phase = Phase.LEAVE
	if not await _slide_guest(_off_right(KASHCHEI_BBOX, guest.position.y), token):
		return
	guest.visible = false
	if _current(token):
		_resolve_day()


func _resolve_day() -> void:
	var story := day <= STORY_DAYS
	if money >= goal:
		money -= goal
		goal += DAY_GOAL_STEP
		_update_money()
		if story and day == STORY_DAYS:
			phase = Phase.OVER
			_play_cinema("good", _enter_free_mode)
		else:
			_show_good_day()
	elif story:
		phase = Phase.OVER
		_play_cinema("bad", _return_to_menu)
	else:
		phase = Phase.OVER
		game_over.visible = true
		restart.visible = true
		restart.enabled = true


func _show_good_day() -> void:
	phase = Phase.CLEAR
	$GoodDay/Praise.visible = false
	good_day.visible = true


func _enter_free_mode() -> void:
	day += 1
	_show_title()


func _return_to_menu() -> void:
	_invalidate()
	day = 1
	money = 0
	earned = 0
	goal = DAY_GOAL
	game_over.visible = false
	good_day.visible = false
	restart.visible = false
	speech.visible = false
	_reset_brew()
	_update_money()
	_show_title()
	_open_menu()


func _setup_cinema() -> void:
	var root := Control.new()
	root.name = "Cinema"
	root.position = Vector2.ZERO
	root.size = Vector2(1920, 1080)
	root.mouse_filter = Control.MOUSE_FILTER_STOP
	root.z_index = 80
	root.z_as_relative = false
	root.visible = false
	root.gui_input.connect(_on_cinema_input)
	var black := ColorRect.new()
	black.color = Color.BLACK
	black.position = Vector2.ZERO
	black.size = Vector2(1920, 1080)
	black.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(black)
	_cinema_picture = TextureRect.new()
	_cinema_picture.position = Vector2.ZERO
	_cinema_picture.size = Vector2(1920, 1080)
	_cinema_picture.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	_cinema_picture.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	_cinema_picture.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(_cinema_picture)
	_cinema_caption = Label.new()
	_cinema_caption.text = "Хорошая концовка"
	_cinema_caption.position = Vector2.ZERO
	_cinema_caption.size = Vector2(1920, 1080)
	_cinema_caption.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_cinema_caption.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	_cinema_caption.add_theme_font_size_override("font_size", 72)
	_cinema_caption.add_theme_color_override("font_color", Color.WHITE)
	_cinema_caption.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_cinema_caption.visible = false
	root.add_child(_cinema_caption)
	_cinema_earned = Label.new()
	_cinema_earned.position = Vector2(958, 688)
	_cinema_earned.size = Vector2(220, 28)
	_cinema_earned.vertical_alignment = VERTICAL_ALIGNMENT_TOP
	_cinema_earned.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_cinema_earned.add_theme_font_size_override("font_size", 22)
	_cinema_earned.add_theme_color_override("font_color", Color(0.1, 0.08, 0.07))
	_cinema_earned.visible = false
	_cinema_picture.add_child(_cinema_earned)
	add_child(root)
	_cinema = root


func _play_cinema(kind: String, then: Callable) -> void:
	_after_cinema = then
	_cinema_shown = false
	var fading: CanvasItem
	_cinema_caption.visible = false
	_cinema_picture.visible = true
	_cinema_earned.visible = kind == "good"
	if kind == "good":
		_cinema_picture.texture = GOOD_ENDING_TEX
		_cinema_earned.text = str(earned)
	else:
		_cinema_picture.texture = INTRO_TEX if kind == "intro" else BAD_ENDING_TEX
	_cinema_picture.modulate.a = 0.0
	fading = _cinema_picture
	_cinema.visible = true
	if _cinema_tween and _cinema_tween.is_valid():
		_cinema_tween.kill()
	_cinema_tween = create_tween()
	_cinema_tween.tween_property(fading, "modulate:a", 1.0, CINEMA_FADE)
	_cinema_tween.finished.connect(func() -> void: _cinema_shown = true, CONNECT_ONE_SHOT)


func _on_cinema_input(event: InputEvent) -> void:
	if not (event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed):
		return
	if not _cinema_shown:
		if _cinema_tween and _cinema_tween.is_valid():
			_cinema_tween.kill()
		_cinema_picture.modulate.a = 1.0
		_cinema_caption.modulate.a = 1.0
		_cinema_shown = true
		return
	_cinema.visible = false
	var then := _after_cinema
	_after_cinema = Callable()
	if then.is_valid():
		then.call()


func _on_good_day_input(event: InputEvent) -> void:
	if phase != Phase.CLEAR:
		return
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		good_day.visible = false
		day += 1
		_show_title()


func _on_exit() -> void:
	if note.visible:
		note.visible = false
	_hover_label.visible = false
	$ExitConfirm.visible = true
	get_tree().paused = true


func _on_exit_yes() -> void:
	get_tree().quit()


func _on_exit_no() -> void:
	$ExitConfirm.visible = false
	get_tree().paused = false


func _on_restart() -> void:
	_invalidate()
	day = 1
	money = 0
	earned = 0
	goal = DAY_GOAL
	_show_title()


func _on_help() -> void:
	if phase == Phase.TITLE or phase == Phase.CLEAR or phase == Phase.OVER:
		return
	if $ExitConfirm.visible:
		return
	if note.visible:
		_close_note()
		return
	bag_interior.visible = false
	recipe_book.visible = false
	_hover_label.visible = false
	_reset_note_scroll()
	note.visible = true
	_music.process_mode = Node.PROCESS_MODE_ALWAYS
	get_tree().paused = true


func _on_note_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		var window := $Note/Window as Control
		if window.get_global_rect().has_point(window.get_global_mouse_position()):
			return
		_close_note()


func _close_note() -> void:
	if not note.visible:
		return
	note.visible = false
	if not $ExitConfirm.visible:
		get_tree().paused = false
	_music.process_mode = Node.PROCESS_MODE_INHERIT


func _layout_note() -> void:
	var body: Label = $Note/Window/Body
	var sign: Label = $Note/Window/Sign
	var window: Panel = $Note/Window
	var lo := 280.0
	var hi := 860.0
	var column := 480.0
	for _i in 16:
		column = (lo + hi) * 0.5
		if _note_old_height(body, sign, column) > column:
			lo = column
		else:
			hi = column
	column = hi
	var measured := _note_block(body, sign, column)
	var block := measured.x + NOTE_GAP + measured.y
	var side := maxf(block, column) + NOTE_PAD * 2.0
	var origin := (Vector2(1920, 1080) - Vector2(side, side)) * 0.5
	window.offset_left = origin.x
	window.offset_top = origin.y
	window.offset_right = origin.x + side
	window.offset_bottom = origin.y + side
	_ensure_note_scroll(window)
	var bar_x := side - NOTE_BAR_EDGE - NOTE_BAR_W
	_note_view.position = Vector2(NOTE_PAD, NOTE_PAD)
	_note_view.size = Vector2(column, block)
	_note_bar.position = Vector2(bar_x, NOTE_BAR_EDGE)
	_note_bar.size = Vector2(NOTE_BAR_W, side - NOTE_BAR_EDGE * 2.0)
	if body.get_parent() != _note_content:
		body.reparent(_note_content)
	if sign.get_parent() != _note_content:
		sign.reparent(_note_content)
	body.mouse_filter = Control.MOUSE_FILTER_IGNORE
	sign.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var y := 0.0
	_place_note_label(body, column, y, measured.x)
	y += measured.x + NOTE_GAP
	_place_note_label(sign, column, y, measured.y)
	var line_h := sign.get_theme_font("font").get_height(sign.get_theme_font_size("font_size"))
	y += measured.y + line_h * 10.0
	_clear_note_extra()
	y = _add_note_text(NOTE_BOOK, column, y)
	var pair := (column - NOTE_GAP) * 0.5
	_add_note_picture(NOTE_BOOK_OPEN, 0.0, y, pair)
	_add_note_picture(NOTE_BOOK_PAGES, pair + NOTE_GAP, y, pair)
	y += pair + NOTE_GAP
	y = _add_note_text(NOTE_CANDLE, column, y)
	_add_note_picture(NOTE_CANDLE_TEX, 0.0, y, column)
	y += column + NOTE_GAP
	y = _add_note_text(NOTE_MORTAR, column, y)
	_add_note_picture(NOTE_MORTAR_TEX, 0.0, y, column)
	y += column
	_note_content.position = Vector2.ZERO
	_note_content.size = Vector2(column, y)
	_note_max = maxf(0.0, y - block)
	_reset_note_scroll()


func _note_old_height(body: Label, sign: Label, column: float) -> float:
	var measured := _note_block(body, sign, column)
	return measured.x + NOTE_GAP + measured.y


func _note_block(body: Label, sign: Label, column: float) -> Vector2:
	body.text = NOTE_BODY
	sign.text = NOTE_SIGN
	body.set_size(Vector2(column, 4))
	sign.set_size(Vector2(column, 4))
	return Vector2(body.get_minimum_size().y, sign.get_minimum_size().y)


func _ensure_note_scroll(window: Control) -> void:
	if _note_view != null:
		return
	_note_view = Control.new()
	_note_view.name = "View"
	_note_view.clip_contents = true
	_note_view.mouse_filter = Control.MOUSE_FILTER_STOP
	_note_view.gui_input.connect(_on_note_wheel)
	window.add_child(_note_view)
	_note_content = Control.new()
	_note_content.name = "Content"
	_note_content.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_note_view.add_child(_note_content)
	_note_bar = Control.new()
	_note_bar.name = "Bar"
	_note_bar.set_script(NoteBarScript)
	_note_bar.mouse_filter = Control.MOUSE_FILTER_STOP
	_note_bar.gui_input.connect(_on_note_wheel)
	window.add_child(_note_bar)
	_note_bar.ratio_changed.connect(_on_note_bar_ratio)


func _place_note_label(label: Label, column: float, y: float, height: float) -> void:
	label.position = Vector2(0.0, y)
	label.size = Vector2(column, height)
	label.offset_left = 0.0
	label.offset_top = y
	label.offset_right = column
	label.offset_bottom = y + height


func _clear_note_extra() -> void:
	var extras: Array[Node] = []
	for child in _note_content.get_children():
		if child.name != "Body" and child.name != "Sign":
			extras.append(child)
	for child in extras:
		child.free()


func _add_note_text(text: String, column: float, y: float) -> float:
	var source: Label = $Note/Window/View/Content/Body
	var label := Label.new()
	label.text = text
	label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	label.add_theme_font_override("font", source.get_theme_font("font"))
	label.add_theme_font_size_override("font_size", source.get_theme_font_size("font_size"))
	label.add_theme_color_override("font_color", source.get_theme_color("font_color"))
	label.position = Vector2(0.0, y)
	label.size = Vector2(column, 4.0)
	_note_content.add_child(label)
	var height := label.get_minimum_size().y
	label.size = Vector2(column, height)
	return y + height + 10.0


func _add_note_picture(texture: Texture2D, x: float, y: float, side: float) -> void:
	var rect := TextureRect.new()
	rect.texture = texture
	rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	rect.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	rect.position = Vector2(x, y)
	rect.size = Vector2(side, side)
	_note_content.add_child(rect)


func _on_note_wheel(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed:
		if event.button_index == MOUSE_BUTTON_WHEEL_UP:
			_scroll_note(-NOTE_WHEEL)
			get_viewport().set_input_as_handled()
		elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			_scroll_note(NOTE_WHEEL)
			get_viewport().set_input_as_handled()


func _on_note_bar_ratio(ratio: float) -> void:
	_note_offset = ratio * _note_max
	if _note_content != null:
		_note_content.position.y = -_note_offset


func _scroll_note(delta: float) -> void:
	if _note_max <= 0.0:
		return
	_note_offset = clampf(_note_offset + delta, 0.0, _note_max)
	_note_content.position.y = -_note_offset
	_note_bar.set_ratio(_note_offset / _note_max)


func _reset_note_scroll() -> void:
	_note_offset = 0.0
	if _note_content != null:
		_note_content.position.y = 0.0
	if _note_bar != null:
		_note_bar.set_ratio(0.0)


func _on_quest() -> void:
	if phase != Phase.COOK:
		return
	_close_panels()
	_show_speech(GameCatalog.order_line(guest_id, potion_id), _resume_cook)


func _on_book() -> void:
	if phase != Phase.COOK:
		return
	bag_interior.visible = false
	_raise_recipe_book()
	recipe_book.visible = true


func _raise_recipe_book() -> void:
	recipe_book.z_as_relative = false
	recipe_book.z_index = 100
	$RecipeBook/Sprite2D.z_as_relative = false
	$RecipeBook/Sprite2D.z_index = 100
	$RecipeBook/Catcher.z_as_relative = false
	$RecipeBook/Catcher.z_index = 101


func _on_recipe_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		recipe_book.visible = false


func _on_bag() -> void:
	if phase != Phase.COOK or recipe_book.visible:
		return
	_refresh_cells()
	bag_interior.visible = true


func _on_bag_backdrop(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		bag_interior.visible = false


func _on_cell_input(event: InputEvent, ingredient: String) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		_set_selected(ingredient)
		bag_interior.visible = false


func _setup_raven() -> void:
	var raven: Sprite2D = $Props/Raven
	_raven_image = raven.texture.get_image()
	var used := _raven_image.get_used_rect()
	var hit := Control.new()
	hit.name = "Hit"
	hit.mouse_filter = Control.MOUSE_FILTER_STOP
	hit.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	hit.position = Vector2(used.position) - raven.texture.get_size() * 0.5
	hit.size = Vector2(used.size)
	hit.gui_input.connect(_on_raven_input)
	raven.add_child(hit)


func _on_raven_input(event: InputEvent) -> void:
	if not (event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT):
		return
	if not event.pressed:
		_release_raven()
		return
	var local := (event as InputEventMouseButton).position
	var hit := $Props/Raven/Hit as Control
	var pixel := hit.position + local + ($Props/Raven as Sprite2D).texture.get_size() * 0.5
	var x := int(pixel.x)
	var y := int(pixel.y)
	if x < 0 or y < 0 or x >= _raven_image.get_width() or y >= _raven_image.get_height():
		return
	if _raven_image.get_pixel(x, y).a <= 0.08:
		return
	_raven_down = true
	($Props/Raven as Sprite2D).texture = RAVEN_PRESSED
	_speak_raven()


func _input(event: InputEvent) -> void:
	if _raven_down and event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and not event.pressed:
		_release_raven()


func _release_raven() -> void:
	if not _raven_down:
		return
	_raven_down = false
	($Props/Raven as Sprite2D).texture = RAVEN_TEX


func _speak_raven() -> void:
	if phase == Phase.TITLE or phase == Phase.MINI or phase == Phase.TALK or phase == Phase.OVER or phase == Phase.CLEAR:
		return
	if speech.visible or _pot_shaking or bag_interior.visible or recipe_book.visible:
		return
	_last_raven_tip = _next_line(RAVEN_TIPS, _last_raven_tip)
	_layout_hint(RAVEN_TIPS[_last_raven_tip], true)
	speech.visible = true
	_after_speech = Callable()


func _next_line(lines: PackedStringArray, last: int) -> int:
	var count := lines.size()
	var index := randi() % count
	if count > 1 and index == last:
		index = (index + 1 + randi() % (count - 1)) % count
	return index


func _show_mini_hint(tool_id: String) -> void:
	if not MINI_HINTS.has(tool_id):
		return
	_layout_hint(str(MINI_HINTS[tool_id]), false)
	speech.visible = true
	_mini_hint = true
	_after_speech = Callable()
	$Speech/Catcher.mouse_filter = Control.MOUSE_FILTER_IGNORE


func _hide_mini_hint() -> void:
	if not _mini_hint:
		return
	_mini_hint = false
	speech.visible = false
	$Speech/Catcher.mouse_filter = Control.MOUSE_FILTER_STOP


func _on_speech_input(event: InputEvent) -> void:
	if not speech.visible or _mini_hint:
		return
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		speech.visible = false
		var then := _after_speech
		_after_speech = Callable()
		if then.is_valid():
			then.call()


func _speech_left(y: float) -> float:
	var t := (y - SPEECH_Y0) / (SPEECH_Y1 - SPEECH_Y0)
	return lerpf(SPEECH_LEFT0, SPEECH_LEFT1, t)


func _wrap_speech(font: Font, text: String, font_size: int, max_width: float) -> PackedStringArray:
	var lines: PackedStringArray = []
	var current := ""
	for word in text.split(" ", false):
		var trial := word if current.is_empty() else current + " " + word
		var width := font.get_string_size(trial, HORIZONTAL_ALIGNMENT_LEFT, -1, font_size).x
		if width <= max_width or current.is_empty():
			current = trial
		else:
			lines.append(current)
			current = word
	if not current.is_empty():
		lines.append(current)
	return lines


func _layout_hint(body: String, raven: bool) -> void:
	var font := speech_label.get_theme_font("font")
	var body_size := speech_label.get_theme_font_size("font_size")
	var body_color := speech_label.get_theme_color("font_color")
	var title_size := speech_name.get_theme_font_size("font_size")
	var title_color := speech_name.get_theme_color("font_color")
	var max_width := SPEECH_WIDTH - HINT_PAD * 2.0
	speech_name.visible = false
	for child in speech_lines.get_children():
		child.free()
	var line_h := font.get_height(body_size)
	var lines := _wrap_speech(font, body, body_size, max_width)
	var y: float
	if raven:
		var title_h := font.get_height(title_size)
		var block_h := title_h + 8.0 + lines.size() * line_h
		var area_top := SPEECH_TOP + 16.0
		var area_h := (SPEECH_BOTTOM - 20.0) - area_top
		y = area_top + maxf(0.0, (area_h - block_h) * 0.5)
		y = _add_centered_line(RAVEN_TITLE, y, title_size, title_color, font, max_width) + 8.0
	else:
		y = SPEECH_TOP + 14.0
		y = _add_centered_line(HINT_TITLE, y, title_size, title_color, font, max_width) + 6.0
		var room := (SPEECH_BOTTOM - 20.0) - y
		y += maxf(0.0, (room - lines.size() * line_h) * 0.5)
	for line in lines:
		y = _add_centered_line(line, y, body_size, body_color, font, max_width)


func _add_centered_line(text: String, y: float, font_size: int, color: Color, font: Font, max_width: float) -> float:
	var line_h := font.get_height(font_size)
	var x := _speech_left(y + line_h * 0.5) + HINT_PAD
	var label := Label.new()
	label.text = text
	label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", color)
	label.position = Vector2(x, y)
	label.size = Vector2(max_width, line_h)
	speech_lines.add_child(label)
	return y + line_h


func _show_speech(text: String, then: Callable) -> void:
	_mini_hint = false
	$Speech/Catcher.mouse_filter = Control.MOUSE_FILTER_STOP
	phase = Phase.TALK
	_set_tools_enabled(false)
	_close_panels()
	var speaker := ""
	var body := text
	var break_at := text.find("\n")
	if break_at >= 0:
		speaker = text.substr(0, break_at)
		body = text.substr(break_at + 1)
	_layout_speech(speaker, body)
	speech.visible = true
	_after_speech = then


func _layout_speech(speaker: String, body: String) -> void:
	var font := speech_label.get_theme_font("font")
	var body_size := speech_label.get_theme_font_size("font_size")
	var body_color := speech_label.get_theme_color("font_color")
	var max_width := SPEECH_WIDTH - SPEECH_PAD * 2.0
	var line_h := font.get_height(body_size)
	var lines := _wrap_speech(font, body, body_size, max_width)
	var body_top: float
	if speaker != "":
		var name_size := speech_name.get_theme_font_size("font_size")
		var name_h := font.get_height(name_size)
		var name_top := SPEECH_TOP + 18.0
		var name_mid := name_top + name_h * 0.5
		var name_left := _speech_left(name_mid) + SPEECH_PAD
		speech_name.text = speaker
		speech_name.visible = true
		speech_name.mouse_filter = Control.MOUSE_FILTER_IGNORE
		speech_name.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		speech_name.offset_left = name_left
		speech_name.offset_right = name_left + max_width
		speech_name.offset_top = name_top
		speech_name.offset_bottom = name_top + name_h
		body_top = name_top + name_h + 6.0
	else:
		speech_name.visible = false
		var block_h := lines.size() * line_h
		var area_top := SPEECH_TOP + 16.0
		var area_h := (SPEECH_BOTTOM - 16.0) - area_top
		body_top = area_top + maxf(0.0, (area_h - block_h) * 0.5)
	for child in speech_lines.get_children():
		child.free()
	for i in lines.size():
		var y := body_top + i * line_h
		var x := _speech_left(y + line_h * 0.5) + SPEECH_PAD
		var label := Label.new()
		label.text = lines[i]
		label.mouse_filter = Control.MOUSE_FILTER_IGNORE
		label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		label.add_theme_font_size_override("font_size", body_size)
		label.add_theme_color_override("font_color", body_color)
		label.position = Vector2(x, y)
		label.size = Vector2(max_width, line_h)
		speech_lines.add_child(label)


func _process(_delta: float) -> void:
	if carry.visible:
		carry.global_position = get_global_mouse_position() + Vector2(56, 48)
	_update_hover()


func _setup_music() -> void:
	_music_button = PropScene.instantiate()
	_music_button.name = "Music"
	_music_button.position = Vector2(400.5, 186.5)
	_music_button.z_index = 35
	_music_button.hitbox = Rect2(0, 0, 108, 108)
	_music_button.solid = true
	_music_button.pressed_texture = MUSIC_ON_PRESSED
	var sprite := _music_button.get_node("Sprite2D") as Sprite2D
	sprite.position = Vector2.ZERO
	sprite.texture = MUSIC_ON
	_music_button.process_mode = Node.PROCESS_MODE_ALWAYS
	add_child(_music_button)
	_music_button.clicked.connect(_on_music)
	_music_button.enabled = true
	_music_button.visible = false


func _on_music() -> void:
	_music_on = not _music_on
	if _music_on:
		_music.play()
		_music_button.set_frames(MUSIC_ON, MUSIC_ON_PRESSED)
	else:
		_music.stop()
		_music_button.set_frames(MUSIC_OFF, MUSIC_OFF_PRESSED)


func _setup_confirm() -> void:
	$ExitConfirm/Window.visible = false
	var board := Sprite2D.new()
	board.texture = SURE_TEX
	board.position = Vector2(960, 540)
	board.z_index = 1
	$ExitConfirm.add_child(board)
	_add_choice($ExitConfirm, YES_TEX, YES_PRESSED, Rect2(835, 385, 249, 79), _on_exit_yes)
	_add_choice($ExitConfirm, NO_TEX, NO_PRESSED, Rect2(836, 502, 249, 79), _on_exit_no)


func _add_choice(parent: Node, normal: Texture2D, pressed: Texture2D, rect: Rect2, action: Callable) -> void:
	var button := TextureButton.new()
	button.texture_normal = normal
	button.texture_pressed = pressed
	button.ignore_texture_size = true
	button.stretch_mode = TextureButton.STRETCH_SCALE
	button.position = rect.position
	button.size = rect.size
	button.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	button.z_index = 2
	button.pressed.connect(action)
	parent.add_child(button)


func _setup_give() -> void:
	give_potion.text = ""
	give_potion.offset_left = 567.5
	give_potion.offset_top = 560.5
	give_potion.offset_right = 982.5
	give_potion.offset_bottom = 641.5
	var normal := StyleBoxTexture.new()
	normal.texture = GIVE_TEX
	var pressed := StyleBoxTexture.new()
	pressed.texture = GIVE_PRESSED
	give_potion.add_theme_stylebox_override("normal", normal)
	give_potion.add_theme_stylebox_override("hover", normal)
	give_potion.add_theme_stylebox_override("pressed", pressed)
	give_potion.add_theme_stylebox_override("focus", normal)


func _setup_good_continue() -> void:
	$GoodDay/Praise.visible = false
	$GoodDay/Catcher.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_add_choice(good_day, CONTINUE_TEX, CONTINUE_PRESSED, Rect2(835.5, 640, 249, 79), _on_good_continue)


func _on_good_continue() -> void:
	if phase != Phase.CLEAR:
		return
	good_day.visible = false
	day += 1
	_show_title()


func _setup_hover() -> void:
	_hover_label = Label.new()
	_hover_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_hover_label.z_as_relative = false
	_hover_label.z_index = 55
	_hover_label.add_theme_font_size_override("font_size", 22)
	_hover_label.add_theme_color_override("font_color", Color.WHITE)
	_hover_label.add_theme_color_override("font_outline_color", Color.BLACK)
	_hover_label.add_theme_constant_override("outline_size", 6)
	_hover_label.visible = false
	add_child(_hover_label)


func _update_hover() -> void:
	var title := ""
	if not _hover_blocked():
		var mouse := get_global_mouse_position()
		title = _bag_hover(mouse) if bag_interior.visible else _table_hover(mouse)
	if title == "":
		_hover_label.visible = false
		return
	_hover_label.text = title
	_hover_label.size = _hover_label.get_minimum_size()
	var mouse := get_global_mouse_position()
	var pos := mouse + Vector2(16, 28)
	if pos.x + _hover_label.size.x > 1904.0:
		pos.x = mouse.x - _hover_label.size.x - 12.0
	if pos.y + _hover_label.size.y > 1064.0:
		pos.y = mouse.y - _hover_label.size.y - 12.0
	_hover_label.position = pos
	_hover_label.visible = true


func _hover_blocked() -> bool:
	return $Menu.visible or _cinema.visible or day_title.visible or note.visible or recipe_book.visible or good_day.visible or game_over.visible or $ExitConfirm.visible


func _table_hover(mouse: Vector2) -> String:
	var exit_button := $Exit as PropButton
	if exit_button.visible and exit_button.contains_point(mouse):
		return "Выйти из игры"
	for entry in [["Help", "Записка"], ["Quest", "Задание"], ["Bag", "Мешок"], ["Cauldron", "Котел"], ["Candle", "Свеча"], ["Mortar", "Ступка"], ["Book", "Книга"]]:
		var prop := $Props.get_node(entry[0]) as PropButton
		if prop.contains_point(mouse):
			return entry[1]
	if _raven_contains(mouse):
		return "Ворон"
	return ""


func _bag_hover(mouse: Vector2) -> String:
	for ingredient in _cells:
		var cell: Control = _cells[ingredient]
		if cell.get_global_rect().has_point(mouse):
			return _capital(GameCatalog.ingredient_name(ingredient))
	return ""


func _raven_contains(mouse: Vector2) -> bool:
	var hit := $Props/Raven/Hit as Control
	if hit == null or not hit.get_global_rect().has_point(mouse):
		return false
	var local := hit.get_global_transform().affine_inverse() * mouse
	var pixel := hit.position + local + ($Props/Raven as Sprite2D).texture.get_size() * 0.5
	var x := int(pixel.x)
	var y := int(pixel.y)
	if x < 0 or y < 0 or x >= _raven_image.get_width() or y >= _raven_image.get_height():
		return false
	return _raven_image.get_pixel(x, y).a > 0.08


func _capital(name: String) -> String:
	if name.is_empty():
		return name
	return name.substr(0, 1).to_upper() + name.substr(1)


func _set_selected(ingredient: String) -> void:
	selected = ingredient
	selected_label.text = GameCatalog.ingredient_name(ingredient) if ingredient != "" else ""
	if ingredient != "" and CARRY_TEXTURES.has(ingredient):
		var tex: Texture2D = CARRY_TEXTURES[ingredient]
		carry_icon.texture = tex
		carry_shadow.texture = tex
		carry.visible = true
		carry.global_position = get_global_mouse_position() + Vector2(56, 48)
	else:
		carry.visible = false
	_refresh_cells()
	if phase == Phase.COOK and not _potion_ready:
		_apply_cook_tools()


func _show_processed(tool_id: String) -> void:
	var tex := CRUMBS_TEXTURE if tool_id == "instr_a" else ASH_TEXTURE
	carry_icon.texture = tex
	carry_shadow.texture = tex
	carry.visible = true
	carry.global_position = get_global_mouse_position() + Vector2(56, 48)


func _apply_cook_tools() -> void:
	var brewing := phase == Phase.COOK and not _potion_ready
	var holding := selected != "" and not _awaiting_pot
	$Props/Quest.enabled = brewing
	$Props/Book.enabled = brewing
	$Props/Bag.enabled = brewing and not _awaiting_pot
	$Props/Mortar.enabled = brewing and holding
	$Props/Candle.enabled = brewing and holding
	$Props/Cauldron.enabled = brewing and (_awaiting_pot or holding)


func _reset_brew() -> void:
	_awaiting_pot = false
	_potion_ready = false
	if _mini:
		_mini.abort()
	_stop_pot_shake()
	_stop_mini_sound()
	if is_node_ready():
		give_potion.visible = false
		_set_selected("")


func _refresh_cells() -> void:
	for ingredient in _cells:
		var cell: ColorRect = _cells[ingredient]
		cell.color = Color(1, 1, 1, 0)
		var icon: Sprite2D = _bag_icons[ingredient]
		icon.texture = BAG_ART[ingredient][1] if ingredient == selected else BAG_ART[ingredient][0]


func _set_tools_enabled(on: bool) -> void:
	for child in $Props.get_children():
		if child is PropButton and child.name != "Help":
			child.enabled = on


func _close_panels() -> void:
	bag_interior.visible = false
	recipe_book.visible = false


func _update_money() -> void:
	money_label.text = str(money)
	errors_label.text = "Ошибок: %d" % bad_number
	goal_label.text = "Цель: %d" % goal


func _invalidate() -> void:
	_token += 1
	_after_speech = Callable()
	if _mini:
		_mini.abort()
	_stop_pot_shake()
	if _tween and is_instance_valid(_tween):
		_tween.kill()
	guest.visible = false
	_leave_done.emit()


func _current(token: int) -> bool:
	return is_inside_tree() and token == _token


func _wait(seconds: float, token: int) -> bool:
	await get_tree().create_timer(seconds).timeout
	return _current(token)


func _slide_guest(to: Vector2, token: int) -> bool:
	if not _current(token):
		return false
	if _tween and is_instance_valid(_tween):
		_tween.kill()
	_tween = create_tween()
	_tween.tween_property(guest, "position", to, WALK_SEC).set_trans(Tween.TRANS_LINEAR)
	await _tween.finished
	return _current(token)


func _stand_position(bbox: Rect2) -> Vector2:
	var center := Vector2(bbox.position.x + bbox.size.x * 0.5, bbox.end.y)
	return _pixel_to_sprite(center, Vector2(960, GameCatalog.COUNTER_Y))


func _off_left(bbox: Rect2, stand_y: float) -> Vector2:
	var x := _pixel_to_sprite(Vector2(bbox.end.x, 0), Vector2(-40, 0)).x
	return Vector2(x, stand_y)


func _off_right(bbox: Rect2, stand_y: float) -> Vector2:
	var x := _pixel_to_sprite(Vector2(bbox.position.x, 0), Vector2(1960, 0)).x
	return Vector2(x, stand_y)


func _pixel_to_sprite(pixel: Vector2, screen: Vector2) -> Vector2:
	return screen - (pixel - GameCatalog.VIEW_CENTER)
