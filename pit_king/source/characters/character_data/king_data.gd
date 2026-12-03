extends CharacterData

func get_relative_folder_path() -> String:
	return "source/characters"


func get_relative_string_path() -> String:
	return "character"


func instantiate() -> Player:
	return super.instantiate()


func instantiate_sprite() -> CharacterSprite:
	return super.instantiate_sprite()


func get_speech_bubble_hv_frames() -> Vector2i:
	return Vector2i(1, 1)


func get_speech_bubble_frame_coords() -> Vector2i:
	if id in Globals.CHARACTER_SPEECH_BUBBLES:
		return Globals.CHARACTER_SPEECH_BUBBLES[id]
	else:
		return Globals.CHARACTER_SPEECH_BUBBLES[Globals.CHARACTERS.LEXICOGRAPHER]


func get_speech_bubble_texture() -> Texture2D:
	var path: = mod.resolve_relative_path("arte/ui/king_speech_bubble.png")
	if ResourceLoader.exists(path, "Texture2D"):
		return load(path)
	else:
		return load("res://arte/ui/speech_bubble.png")


func get_speech_bubble_tail_texture() -> Texture2D:
	var path: = mod.resolve_relative_path("arte/ui/king_speech_bubble_tail.png")
	if ResourceLoader.exists(path, "Texture2D"):
		return load(path)
	else:
		return load("res://arte/ui/speech_bubble_tail.png")


func get_ghost_texture() -> Texture2D:
	var path: = mod.resolve_relative_path("arte/characters/ghosts/%s_ghost.png" % get_base_id())
	if ResourceLoader.exists(path, "Texture2D"):
		return load(path)
	else:
		return load("res://arte/characters/ghosts/lexicographer_ghost.png")


func get_icon_hv_frames(_trans: bool) -> Vector2i:
	return Vector2i(1, 2)


func get_icon_frame_coords(trans: bool) -> Vector2i:
	var coords: = Vector2i(0, 0)
	if id in Globals.CHARACTER_ICONS:
		coords = Globals.CHARACTER_ICONS[id]

	if trans:
		return coords + Vector2i(0, 1)
	else:
		return coords


func get_icon_texture(_trans: bool) -> Texture2D:
	var filename: String = "character_icons.png"
	if ( not Engine.is_editor_hint() and Game.is_steam_inactive()):
		filename = "character_piracy_icons.png"

	var path: = mod.resolve_relative_path("arte/ui/%s" % filename)
	if ResourceLoader.exists(path, "Texture2D"):
		return load(path)
	else:
		return load("res://arte/ui/%s" % filename)


func get_character_select_spell() -> String:
	return "pit_king:JP_8"


func get_nobody_string_group() -> String:
	return mod.get_string_root().path_join("nobody/%s" % get_base_id())


func get_nobody_scene() -> PackedScene:
	var path: = mod.resolve_relative_path("source/enemies/nobody/nobody_%s.tscn" % get_base_id())
	if ResourceLoader.exists(path, "PackedScene"):
		return load(path)

	return load("res://source/enemies/nobody/nobody_lexicographer.tscn")
