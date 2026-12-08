class_name Pit_King
extends Mod

const ID="pit_king"
const PREFIX=ID+":"

const intent_icon_path:="res://mods/pit_king/arte/intents/"

const SPELLS = {
	JP_8 = PREFIX+"JP_8",
	boost_repair = PREFIX+"boost_repair",
	double_jump = PREFIX+"double_jump",
	horned_crown = PREFIX+"horned_crown"
	}

const SPELL_POOL: Dictionary[String, float] = {
	SPELLS.JP_8: 0.0,
	SPELLS.boost_repair: 0.0,
	SPELLS.double_jump: 1.0,
	SPELLS.horned_crown: 0.75 
	}

const SPELL_CATEGORIES: Dictionary[String, Array] = {
	Globals.SPELL_CATEGORY.DEFENSIVE: [
		SPELLS.double_jump
		],
	Globals.SPELL_CATEGORY.DIRECT_DEFENSE: [
		SPELLS.double_jump
		],
	Globals.SPELL_CATEGORY.OFFENSIVE: [
		SPELLS.horned_crown
		],
		}

const INTENTS:Dictionary[String,String]={
	KING_LOCK="king_lock",
	KING_RED_LOCK="king_red_lock",
	KING_REROLL="king_reroll"
}

const CHARACTERS: Dictionary[String, String] = {
	king = PREFIX+"king"
}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func _init() -> void:
	#CustomIntent.custom_intent_icons["king_lock"]=load("res://mods/pit_king/arte/intents/king_lock.png")
	#CustomIntent.custom_intent_icons["king_reroll"]=load("res://mods/pit_king/arte/intents/king_reroll.png")
	#CustomIntent.custom_intent_icons["king_red_lock"]=load("res://mods/pit_king/arte/intents/king_red_lock.png")
	#CharacterLoader.add_character("king", "pit_king:JP_8",preload("res://mods/pit_king/arte/characters/PronounPalaceIcons.png"))
	#CharacterLoader.custom_spell_upgrades["pit_king:JP_8"]="pit_king:boost_repair"
	#CharacterLoader.speech_bubbles["king"]=["res://mods/pit_king/arte/bubbles/king_speech_bubble.png","res://mods/pit_king/arte/bubbles/king_speech_bubble_tail.png"]
	pass
# Called every frame. 'delta' is the elapsed time since the previous frame.

func register_callbacks(helper: CallbackHelper) -> void:
	helper.add_callback(Callbacks.REGISTER_SPELLS.MOD,register_spells)
	helper.add_callback(Callbacks.REGISTER_CHARACTERS.MOD, 
		_register_characters, Callbacks.BASE_GAME_PRIORITY.FIRST)
	

func _register_characters():
	CharacterRegistry.register(self, CHARACTERS.values())
	CharacterRegistry.get_data(CHARACTERS.king).set_flag(Globals.CHARACTER_FLAGS.SELECTABLE)

func register_spells():
	SpellRegistry.register(self,SPELLS.values())
	SpellRegistry.add_spells_to_pool(SPELL_POOL)
	SpellRegistry.add_spells_to_categories(SPELL_CATEGORIES)
