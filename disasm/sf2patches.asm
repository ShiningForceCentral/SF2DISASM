
; 0 = OFF, 1 = ON

; Initial configuration settings
ALL_ALLIES_JOINED:          equ 0       ; All allies join from the beginning at level 1, this will BREAK story events flow, starting with Astral missing from school basement, only enable this if your ROM hack removes story segments
INITIAL_SPECIAL_TURBO:      equ -1      ; -1 = toggle ON
INITIAL_DEBUG_MODE:         equ 0       ; -1 = toggle ON
INITIAL_CONTROL_OPPONENT:   equ 0       ; -1 = toggle ON
INITIAL_AUTO_BATTLE:        equ 0       ; -1 = toggle ON
INITIAL_CONFIGURATION_MODE: equ 0       ; -1 = toggle ON
INITIAL_GAME_COMPLETED:     equ 0
INITIAL_MESSAGE_SPEED:      equ 3       ; [0, 3]
INITIAL_NO_BATTLE_MESSAGES: equ 0       ; 1 = no battle messages display ON


; TEST_BUILD: Game starts by applying all TEST_BUILD features below.
;   This is determined by whether standard.bat or standard-test.bat is used when building.

; Test build configuration settings
TEST_BUILD_ALL_ALLIES_JOINED:           equ 1		; All allies join from the beginning, this will BREAK story events flow, starting with Astral missing from school basement
TEST_BUILD_ALLIES_START_LEVEL:          equ 40      ; Starting level for all characters if TEST_BUILD_ALL_ALLIES_JOINED is ON
TEST_BUILD_FILL_BATTLE_PARTY:			equ 0		;  0 = Bowie is the only character in the battle party		1 = Battle party is filled from top to bottom
TEST_BUILD_INITIAL_SPECIAL_TURBO:       equ -1      ; -1 = toggle ON
TEST_BUILD_INITIAL_DEBUG_MODE:          equ -1      ; -1 = toggle ON
TEST_BUILD_INITIAL_CONTROL_OPPONENT:    equ 0       ; -1 = toggle ON
TEST_BUILD_INITIAL_AUTO_BATTLE:         equ 0       ; -1 = toggle ON
TEST_BUILD_INITIAL_CONFIGURATION_MODE:  equ 0       ; -1 = toggle ON
TEST_BUILD_INITIAL_GAME_COMPLETED:      equ 1
TEST_BUILD_INITIAL_MESSAGE_SPEED:       equ 3       ; [0, 3]
TEST_BUILD_INITIAL_NO_BATTLE_MESSAGES:  equ 1       ; 1 = no battle messages display ON


; Fixes
;
; Note that the following fixes are always being applied to the standard build :
; - FIX_CARAVAN_DESCRIPTIONS
; - FIX_CARAVAN_FREE_REPAIR_EXPLOIT -- Turning this off will reproduce the exploit, however the inventory will still be limited.
; - FIX_SPELL_LEARNING_PROMO_CHECK
;
FIX_AI_CLAUDE_ATTACK_RANGE:          equ 1   ; Corrects an oversight resulting in AI-controlled Claude to attack with the same 1-2 range as the Kraken Arm enemy.
FIX_ATTACK_PRIORITY_ADJUSTMENT:      equ 1   ; Apply adjustment to attack (regular or spell) priority score based on attacker's movetype and defender's class for AI controlled enemies rather than allies, since enemies do not have a class.
FIX_BATTLE_TO_MOUN_SKIP:             equ 1   ; Sets the Egress map to Pacalon after Frayja asks to go to Moun, preventing the battle to Moun to be skipped by egressing to Tristan.
FIX_CARAVAN_DESCRIPTIONS:            equ 1   ; Breaks up character list into chunks of 4.
FIX_CARAVAN_FREE_REPAIR_EXPLOIT:     equ 1   ; Preserves the broken bit when items are stored in the Caravan, though as a result, inventory size must be halved to 32 items.
FIX_CLASSES_RESISTANCE:              equ 1   ; Swap the upper and lower bytes of the resistance bitfield for character classes, resulting in coherent resistance settings for promoted Kiwi, Zynk, and Claude. (Promoted Peter is unaffected.)
FIX_COPY_SWAP_EXPLOIT:               equ 1   ; Some game data will be carried over from a previous file to a new one when deleting a save after copying it. Known items include: Character EXP, kills and defeats, item dropped flags, and queued up Mithril items.
FIX_COUNT_DEFEATED_ENEMIES:          equ 1   ; Fixes the death counter that impacts "swarm AI" for battles 16, 20, 21. In vanilla, does not impact battles 16, 20, but makes 21 more aggressive.
FIX_CRITICAL_HIT_DEFINITIONS:        equ 1   ; Makes the "Increase Critical" equipeffect increase chance while never impacting damage potential.
FIX_DWARVEN_MINER_VOICE:             equ 1   ; A cutscene has a fairy NPC concluding her dialogue, and when the dwarf delivers his first line, it uses the same female NPC speech sound effect until his follow-up dialogue line.
FIX_ELIS_DIALOGUE_ASSIGNMENT:        equ 1   ; A line of dialogue used during the cutscene in the tower underground room before Granseal's destruction is wrongly assigned to Bowie.
FIX_ELIS_SPEECH_SFX:                 equ 1   ; Corrects Elis's speech SFX when using MAPSPRITE_POSE6.
FIX_ENEMY_BATTLE_EQUIP:              equ 1   ; Enemies will equip battle items as designated in the battle spriteset.
FIX_EXPLORATION_MAGIC_MENU_ICONS:    equ 1   ; Applies the index mask $3F to spell entries when populating the currently displayed icons table.
FIX_FIELD_ITEM_CONSUMABLE:           equ 1   ; Field items will only be consumed if the CONSUMABLE flag is set.
FIX_GARBLED_HP_BAR:                  equ 1   ; Prevents drawing garbage pixels when HP is greater then 600 by continuing to draw black bars instead.
FIX_GIZMO_ARRANGEMENT:               equ 1   ; Moves the Gizmo enemies during the before battle cutscene to positions matching the battle formation.
FIX_MASTER_MONK_IN_CUTSCENES:        equ 1   ; Fix cutscenes of battle 29, 31, 32 incorrectly showing death monks instead of master monks.
FIX_GODDESS_STAFF_DEALS_EXPLOIT:     equ 1   ; If one of the following items is sitting in the Deals section after a DEF-CON switch is activated: Quick Ring, Protect Ring, White Ring, or Running Ring; a Goddess Staff will also be added to Deals.
FIX_GOLD_GIFT:                       equ 1   ; Gold increases when Minister gives you gift in New Granseal.
FIX_HIGINS_SPELL:                    equ 1   ; Prevents unequipping from possibly corrupting characters spell entries.
FIX_INCREASE_DOUBLE_RESETS_COUNTER:  equ 1   ; Equipment that increases the chance to double attack also erroneously set the chance to counter attack to 1/32.
FIX_AI_JARO_NOT_LEAVING_THE_FORCE:   equ 1   ; Resets Jaro's stats, makes him leave the battle party and the Force, and clears the flag indicating that he switched sides when leaving battle 32 (en route to Moun) before completing it.
FIX_KARNA_INCREASED_DOUBLE:          equ 1   ; 1 = No increased double, 2 = Sheela gets increased double instead.  An oddity in the character initialization routine causes the chance to double attack to be increased if the character happens to start knowing Heal 3.
FIX_KIWI_BREATH_UPGRADE_LEVELS:      equ 1   ; Kiwi's breath upgrades are based on effective rather than current level.
FIX_LABYRINTH_DELETION:              equ 1   ; Prevents a section of the labyrinth from being deleted due to AI region activation.
FIX_MEMBER_GOLD_MENU_GLITCH:         equ 1   ; The gold window displayed on the member status screen should only be 4 tiles tall rather than 12. This fixes a visual glitch in the lower-left corner of screen.
FIX_MISSING_RANDOM_BATTLES:          equ 1   ; Adds zone events for random battles without.
FIX_MOVEMENT_GLITCH:                 equ 1   ; The movement glitch is used in battles to reach places which are out of the controlled character's moving boundaries.
FIX_PRISM_FLOWER_OVERWORLD_ENTRANCE: equ 1   ; On Map 77, walking to the right on the tile closest to the bottom mountain brings the player into the Prism Flower battle rather than to the world map to the right.
FIX_RANGED_COUNTER_EXP:              equ 1   ; Switches focus to ally target before giving EXP if a counterattack occurred.
FIX_SEARCH_IN_BATTLE:                equ 1   ; Restores the ability to search chests during battle.
FIX_SLADE_EXPLODES_AFTER_BATTLE_5:   equ 1   ; Fixes the bug where at the end of battle 5, if you kill the Galam Knight and at least one other target simultaneously, then Slade explodes during post-battle cutscene.
FIX_SPELL_LEARNING_PROMO_CHECK:      equ 1   ; Correctly determine whether a character is promoted when learning spells.
FIX_TIMER_WINDOW_POSITION:           equ 1   ; Re-positions the timer window displayed during the Fairy Woods special stage battle to perfectly overlap the gold window when viewing the member status screen.
FIX_USABLE_ITEM_VALIDATION:          equ 1   ; Compares an item's Use Spell index to the "No spell" index $3F instead of $FF.
FIX_SPELL_ANIMATION_END_LAG:         equ 1   ; Ensure spell animation finishes at the same time actor reverts to idle animation (i.e: fixes breath animations still playing a little while while actor is idle).
FIX_NO_ATTACK_RANDOM_SPELL_MUDDLED:  equ 1   ; Disable attack random spells (e.g: Kiwi's breath) when actor is muddled
FIX_BATTLESCENE_WINDOW_OVERLAP:      equ 1   ; Fix broken text window and enemy status window overlap that may sometimes occur in battlescenes.


; Quality of life features
AUTO_CONFIGURATION_MODE:            equ 1       ; Hold Start when leaving the witch screen to execute the Configuration sequence without having to enter the input sequence.
AUTO_DEBUG_MODE:                    equ 0       ; Hold Start when starting the game to enable debug mode and execute the Configuration sequence without having to enter the input sequence.
CAPITALIZED_CHARACTER_NAMES:        equ 1       ; Capitalize allies and enemies names, as well as change "JAR" and the Chess Army's "DARK BISHOP" to "Jaro" and "Bishop".
CARAVAN_IN_TOWER:                   equ 1       ; Add access to Caravan before tower climb battle.
CUTSCENE_PROTECTION:                equ 1       ; Prevent game from freezing if dead character is needed for scene after leader death (as Slade for battle 5.)
LEADER_CAN_LEAVE_BATTLE_PARTY:      equ 0       ; Player is required to leave at least one member in the party. Message #20 should be edited to reflect this new rule.
MINIATURES_SHOP:                    equ 1       ; Place a shopworker on the desktop and floor of the Miniatures Room.
MODIFY_MOV_STAT_ON_PROMOTION:       equ 1       ; Modify a character's MOV stat when promoting based on the difference between the current and the new class data instead of overwriting it (and losing increases from the Running Pimento in the process.)
NO_AI_JARO:                         equ 0       ; 
NO_AI_PETER:                        equ 0       ; 
NO_DARKNESS_IN_CAVES:               equ 0       ; The darkness gimmick in caves is disabled.
NO_DEFEAT_ON_LEADER_DEATH:          equ 0       ; Death of the Force Leader character does not cause defeat.
NO_RANDOM_BATTLES:                  equ 0       ; 0 = Battles    1 = No Battles (this will skip some battles with story cutscenes!)    2 = Only Once    3 = Let the player decide with YES/NO prompt (also see mandatoryrandombattles-standard.asm)
RECRUIT_ALL_CREED_CHARACTERS:       equ 1       ; lets you recruit all four of them at any time after leaving Floor World.
SELL_BEFORE_BUY:                    equ 1       ; When buying a weapon, adds an option to first sell the currently equipped weapon (before checking if item slots are full).
SKIP_SEGA_LOGO:                     equ 0
SKIP_GAME_INTRO:                    equ 0
SKIP_TITLE_SCREEN:                  equ 0
SKIP_WITCH_DIALOGUE:                equ 0
UNLOCK_RENAME_CHARACTERS:           equ 1       ; Hold Start while confirming the leader's name to rename all characters when starting a new game.
UNLOCK_SOUND_TEST:                  equ 1       ; Hold Up while entering Configuration Mode; there is no need to have set Game Completed save flag.
BATTLE_CURSOR_SPEED:				equ 0		; 0 = Normal    1 = 25% Faster    2 = 50% Faster    (special turbo mode cursor speed is already at max speed)
CHARACTER_SWITCH_WAIT_FRAMES:		equ 30		; (30 in the base game) Number of extra wait frames before switching characters in battlescenes.


; Misc. features
AGILITY_AFFECTS_CHANCE_TO_DODGE:    equ 0       ; Adjust chance to dodge proportionally to the difference between the attacker's and the target's current AGI.
DIAGONAL_LASERS:                    equ 0       ; Allows laser based enemies to fire in 8 directions (Up, Up-Left, Left, Down-Left, etc).
DIFFICULTY_FACTORS:                 equ 0       ; Allows 4 distinct difficulties.
EXPANDED_RANGES:                    equ 1       ; Weapons/spells can have ranges up to 7 and spell radii up to 4.
MUSCLE_MAGIC:                       equ 0       ; 0 = OFF, 1-256 = spell power increased by (muscleMagicStat * n) / 256
MUSCLE_MAGIC_STAT:                  equ 5       ; 0 = Max HP, 1 = Current HP, 2 = Max MP, 3 = Current MP, 4 = Base ATT, 5 = Current ATT, 6 = Base DEF, 7 = Current DEF, 8 = Base AGI, 9 = Current AGI
ORIGINAL_TAROS_INVULNERABILITY:     equ 0       ; 0 = OFF, 1 = Japanese version behavior (i.e, Bowie must continually attack to keep invulnerability off), 2 = SFCD behavior (invulnerability stays off for the remainder of the battle)
PER_LEVEL_CHURCH_COST:              equ 0       ; Raise/Cure cost based on ally level (double cost per promo level.)
PERCENT_POISON_DAMAGE:              equ 0       ; 1-100 = n% of max HP
PLAYER_DEFEAT_IS_GAME_OVER:         equ 0       ; On player defeat, rather than halve the gold and return to town, reset the game.
SEND_DESTROYED_ITEMS_TO_DEALS:      equ 1       ; Add item that was destroyed upon usage to shop deals if rare and if not a consumable.
SEND_DROPPED_ITEMS_TO_CARAVAN:      equ 1       ; If character inventory is full, add dropped item to the Caravan instead of shop deals, regardless of rarity. If the Caravan itself is full, then drops follow the usual routine: go to deals if rare, or become lost completely if not rare.
SPELLS_REFRESH_STATUS_COUNTERS:     equ 1       ; Boost, Slow, and Attack spells refresh status counters instead of failing, as long as the counter is increased by at least 1. Battle messages display the actual regained stats values.
TRADEABLE_ITEMS:                    equ 0       ; Allow trading items in battle without full inventory.
TRAP_DAMAGE_RAISES_WITH_DIFFICULTY: equ 0       ; Increase Laser/Burst Rock damage with difficulty.   Normal:100%  Hard:125%  Super: 150%  Ouch: 175%
SPELL_LEARNING_SOUND_EFFECT:		equ 0		; 0 = 0FF, xxx = Play xxx SFX when a character learns a new spell or upgrades a spell.
ITEM_DROP_SOUND_EFFECT:				equ 0		; 0 = 0FF, xxx = Play xxx SFX when a character gets an item drop.
SCREEN_SHAKE_ON_ENEMY_KILL:			equ 0		; 0 = OFF, 1 = ON (This won't work when a spell animation that does screen shakes play at the same time)


; Music features
ENABLE_ALLY_SPECIAL_MUSIC:			equ 1		; Enable specific battlescene music to play for specific characters (behave like boss music, but doesn't play when using items), defined in 'allybattlescenemusics-standard.asm' file, has highest priority
ENABLE_ALLY_SUPPORT_MUSIC:			equ 1		; Enable specific battlescene music to play when ally unit uses a spell/item on self or other ally units (e.g: healing and buff spells), doesn't apply if affected by Muddle
ENABLE_ALLY_SPELL_MUSIC:			equ 1		; Enable specific battlescene music to play when ally unit uses a spell/item (restricted to damage and debuff spells if support music patch is also enabled)
ENABLE_ENEMY_SUPPORT_MUSIC:			equ 1		; Enable specific battlescene music to play when enemy unit uses a spell/item on self or other enemy units (e.g: healing and buff spells), doesn't apply if affected by Muddle
ENABLE_ENEMY_SPELL_MUSIC:			equ 1		; Enable specific battlescene music to play when enemy unit uses a spell/item (restricted to damage and debuff spells if support music patch is also enabled)
ENABLE_UNINTERRUPTIBLE_MUSIC:		equ 1       ; Keep playing battle map music in battlescenes if the battle map music is present in 'uninterruptiblemusics-standard.asm' list


; Support/spell patch music selector (note: this patch works best if you add new custom musics)
ALLY_SUPPORT_MUSIC:   				equ MUSIC_TODO		; Requires ENABLE_ALLY_SUPPORT_MUSIC patch to be enabled
ALLY_SUPPORT_PROMOTED_MUSIC:   		equ MUSIC_TODO		; Requires ENABLE_ALLY_SUPPORT_MUSIC patch to be enabled
ALLY_SPELL_MUSIC:   				equ MUSIC_TODO		; Requires ENABLE_ALLY_SPELL_MUSIC patch to be enabled
ALLY_SPELL_PROMOTED_MUSIC:   		equ MUSIC_TODO		; Requires ENABLE_ALLY_SPELL_MUSIC patch to be enabled
ENEMY_SUPPORT_MUSIC:   				equ MUSIC_TODO		; Requires ENABLE_ENEMY_SUPPORT_MUSIC patch to be enabled
ENEMY_SPELL_MUSIC:   				equ MUSIC_TODO		; Requires ENABLE_ENEMY_SPELL_MUSIC patch to be enabled


; Music features
ENABLE_ALLY_SPECIAL_MUSIC:			equ 0		; Enable specific battlescene music to play for specific characters (behave like boss music, but doesn't play when using items), defined in 'allybattlescenemusics-standard.asm' file, has highest priority
ENABLE_ALLY_SUPPORT_MUSIC:			equ 0		; Enable specific battlescene music to play when ally unit uses a spell/item on self or other ally units (e.g: healing and buff spells), doesn't apply if affected by Muddle
ENABLE_ALLY_SPELL_MUSIC:			equ 0		; Enable specific battlescene music to play when ally unit uses a spell/item (restricted to damage and debuff spells if support music patch is also enabled)
ENABLE_ENEMY_SUPPORT_MUSIC:			equ 0		; Enable specific battlescene music to play when enemy unit uses a spell/item on self or other enemy units (e.g: healing and buff spells), doesn't apply if affected by Muddle
ENABLE_ENEMY_SPELL_MUSIC:			equ 0		; Enable specific battlescene music to play when enemy unit uses a spell/item (restricted to damage and debuff spells if support music patch is also enabled)
ENABLE_UNINTERRUPTIBLE_MUSIC:		equ 0       ; Keep playing battle map music in battlescenes if the battle map music is present in 'uninterruptiblemusics-standard.asm' list


; Support/spell patch music selector (note: this patch works best if you add new custom musics)
ALLY_SUPPORT_MUSIC:   				equ MUSIC_SHRINE		; Requires ENABLE_ALLY_SUPPORT_MUSIC patch to be enabled
ALLY_SUPPORT_PROMOTED_MUSIC:   		equ MUSIC_ELVEN_TOWN	; Requires ENABLE_ALLY_SUPPORT_MUSIC patch to be enabled
ALLY_SPELL_MUSIC:   				equ MUSIC_WITCH			; Requires ENABLE_ALLY_SPELL_MUSIC patch to be enabled
ALLY_SPELL_PROMOTED_MUSIC:   		equ MUSIC_INTRO			; Requires ENABLE_ALLY_SPELL_MUSIC patch to be enabled
ENEMY_SUPPORT_MUSIC:   				equ MUSIC_SUSPEND		; Requires ENABLE_ENEMY_SUPPORT_MUSIC patch to be enabled
ENEMY_SPELL_MUSIC:   				equ MUSIC_BOSS_ATTACK	; Requires ENABLE_ENEMY_SPELL_MUSIC patch to be enabled


; Special screens
CHAPTER_SCREEN:                     equ 0       ; Patch implementation with template SFCD screen as applicable example.
CONFIGURATION_SCREEN:               equ 1       ; Re-implements the configuration screen featured in Final Conflict.
SCROLLING_TEXT_INTRODUCTION:        equ 0       ; An example for adding a scrolling text introduction between the SEGA logo and the introduction cutscene. Text extracted from SFC's translation of Shining Force : Final Conflict.


; AI enhancements (experimental)
HEALER_AI_ENHANCEMENTS:             equ 0       ; See SF2_AI_Healing_Rewrite.txt for more details.
SUPPORT_AI_ENHANCEMENTS:            equ 0       ; Increase support spell options enemies can use.


; Turn order modifications
DISABLE_TURN_ORDER_RANDOMIZATION:   equ 0       ; Combatants always act in the same order from highest to lowest AGI, prioritizing allies by their index and starting with the Force leader.
EXTENDED_BATTLE_TURN_UPDATE:        equ 1       ; Trigger regions, activate AI, spawn region activated enemies, and play region activated cutscenes after each individual turn instead of at the start of a new round.
                                                ; Also, partially regenerates the turn order table after each turn for combatants waiting to act in order for the BOOST and SLOW spells to have an impact on the current round.

; Game pacing (leveling, exp, money)
GOLD_MULTIPLIER_PERCENT:			equ 0		; 0 = OFF, x = ON    Modify gold earned in battle from defeated monsters by +x% (x can be positive or negative, up to -100).
ITEM_REPAIR_PERCENT:				equ 25		; Set the cost to repair items to x% of item buy value (25 in the base game).
ITEM_DECURSE_PERCENT:				equ 25		; Set the cost to unequip a cursed item to x% of item buy value (25 in the base game).
PROMOTION_FLAG_LOCK:				equ 0		; 0 = OFF, x = ON    Disallow promotion until the specified story flag x is set (hint: flag 805 is set when Astral joins the party for the second half of the game).
MIN_LEVEL_FOR_PROMOTION:			equ 20		; Minimum level required on unpromoted class before promotion is allowed (20 in the base game).
MAX_UNPROMOTED_LEVEL:				equ 40		; Maximum level for unpromoted classes (40 in the base game, 30 is suggested if enabling SF1-style leveling patch).
MAX_PROMOTED_LEVEL:                 equ 79      ; Maximum level after promotion (99 in the base game). You may consider lowering it to 79 if you display the effective level (+20) in the status screen.
KEEP_EXP_ON_PROMOTION:				equ 0		; 0 = OFF, 1 = ON    Keep current experience points when promoting instead of doing a reset to zero.
KEEP_EXP_ON_APPLE:					equ 0		; 0 = OFF, 1 = ON    Keep current experience points when leveling a character with a Brave Apple instead of doing a reset to zero.
KEEP_EXP_ON_OVERFLOW:				equ 0		; 0 = OFF, 1 = ON	 Keep 99 experience points when a character triggers a level up that would cause the character to go over the level cap.
RANDOM_BATTLE_UPGRADE_LEVEL_OFFSET: equ 0		; 0 = OFF, x = ON    Adjust Bowie level by x levels (positive or negative) when figuring out if random battle enemies should be upgraded.
DAMAGE_EXP_LEVEL_OFFSET:			equ 0		; 0 = OFF, x = ON    Negative value x = monsters will start giving 1 EXP x levels sooner (discourage grinding), positive value x = 1 EXP x levels later (favor grinding).
DAMAGE_EXP_GUARANTEED_HP_PERCENT:	equ 0		; 0 = OFF, x = ON    Guarantees that at least [ x% of kill EXP ] will be given to a character, even if the character deals less than [ x% of max HP ] damage to the monster.
HEALING_EXP_MUST_HEAL_ONE_HP:		equ 0		; 0 = OFF, 1 = ON    If enabled, healers will only get 1 EXP if healing full health targets.
HEALING_EXP_PROMOTED_PENALTY:		equ 0		; 0 = OFF, x = ON    Reduce EXP gains from healing for promoted healers by x%.
HEALING_EXP_AURA_FLAT_PENALTY:		equ 0		; 0 = OFF, x = ON    Subtract x EXP if the healing spell being cast is AURA (this penalty is applied on each target).
HEALING_EXP_MIN:            		equ 10      ; Guaranteed amount of EXP given to a healer (10 in the base game), regardless of HP amount recovered (except if MUST_HEAL_ONE_HP patch is enabled).
HEALING_EXP_MAX:            		equ 25      ; Amount of EXP given to a healer (25 in the base game) if the target recovered 100% HP (max value can never happen because you can't heal 0% HP targets).
STATUS_EXP:							equ 5		; Amount of EXP given when applying or curing a status effect on a target (5 in the base game).
STATUS_BUFF_EXP:					equ 5		; Amount of EXP given when applying a positive status effect on a target (5 in the base game).
EXP_CAP:							equ 49		; Maximum total amount of EXP earnable (49 in the base game) by performing a non-healing action (+/- 1 with randomness).
EXP_CAP_HEALING:					equ 25		; Maximum total amount of EXP earnable (25 in the base game) by performing a healing action (+/- 1 with randomness).
EXP_DAMPENING:						equ 0		; 0 = OFF, x = ON    If enabled, healing and status effect EXP (damage EXP is NOT affected) will be halved for each level above (x + current battle expected level).
ENABLE_BONUS_EXPERIENCE:			equ 0		; 0 = OFF, 1 = ON    If enabled, underleveled characters (compared to current battle expected level) receive bonus experience points in battlescenes.
												; Please also take a look at "expectedlevelforbattles-standard.asm", "bonusexp-standard.asm" and "halvedexpearnedbattles.asm" files.

; SF1 mechanics
SF1_LEVELUP:                        equ 0       ; Reproduces the stat gain calculations from SF1 using SF2 ally stat blocks and growthcurves, with modified parameters to better suit SF2's higher growth values.
SF1_LEVELUP_RNG_SCALE_RATE:         equ 8       ; Determines the rate at which the randomization range scales relative to stat value. Higher value = slower rate (minimum = 1.) Starting at stat target value ± 1, range increases by ± 1 for every n points in a stat. Vanilla SF1 default = 4
SF1_LEVELUP_RNG_CAP:                equ 8       ; Caps the randomization range to stat target value ± n. Vanilla SF1 default = 4
LEARN_SPELLS_BASED_ON_TOTAL_LEVEL:  equ 1       ; If enabled, consider level = (promoted at level + current level - 1) when a promoted character is set-up to learn spells from its base class spell list.


; Combat mechanics
RESISTANCE_MINOR_PERCENT:			equ 25		; Minor resistance will adjust spell damage by -x% (25 in the base game).
RESISTANCE_MAJOR_PERCENT:			equ 50		; Major resistance will adjust spell damage by -x% (50 in the base game).
RESISTANCE_WEAKNESS_PERCENT:		equ 25		; Weakness will adjust spell damage by +x% (25 in the base game).
RESISTANCE_CRITICAL_PERCENT:		equ 25		; Critical hit will adjust spell damage by +x% (25 in the base game). This stacks ADDITIVELY with resistance %.
RESISTANCE_SUPER_PERCENT:           equ 0		; Super difficulty will adjust spell damage by +x% (0 in the base game). This stacks ADDITIVELY with resistance %.
ATTACK_DIVIDER						equ 8		; Modify this value to adjust the power of Attack (8 in the base game). As a reminder, first turn Attack increases ATT stat by [3 * (100 / DIVIDER)]%.
BOOST_DIVIDER						equ 8		; Modify this value to adjust the power of Boost (8 in the base game). As a reminder, first turn Boost increases DEF/AGI stats by [3 * (100 / DIVIDER)]%.
SLOW_DIVIDER						equ 8		; Modify this value to adjust the power of Slow (8 in the base game). As a reminder, first turn Slow decreases DEF/AGI stats by [3 * (100 / DIVIDER)]%.
ARCHER_DAMAGE_BONUS_IGNORE_DEF:		equ 0		; 0 = OFF, 1 = ON   Change the Archer 25% damage bonus against Flying/Hovering characters to ignore DEF.
PLAY_CONSUMABLE_ITEM_ANIMATION:		equ 0		; 0 = OFF, 1 = ON   If enabled, play spell animation attached to a consumable item.
ATTACKS_CHECK_STATUS_RESISTANCE:	equ 1		; 0 = OFF, 1 = ON   If enabled, status resistance can prevent status ailments from attacks (minor: 1/4 chance of avoiding ailment, major: 1/2 chance).
JEWELS_GRANT_STATUS_RESISTANCE:		equ 0		; 0 = OFF, 1 = ON   If enabled, give major/immunity to status effects to Bowie when he gets the Jewels.
UNRESISTED_SLOW_ALWAYS_LAND:		equ 1		; 0 = OFF, 1 = ON   If enabled, Slow debuff will always land successfully if the target has no status resistance (this is enabled in the base game).
MUDDLE1_IGNORES_STATUS_RESISTANCE:  equ 1		; 0 = OFF, 1 = ON	If enabled, Muddle 1 will ignore status resistance of the target (this is enabled in the base game).
DAMAGE_CURE_SLEEP:					equ 0		; 0 = OFF, 1 = ON	If enabled, receiving damage will cure sleep status ailment.
CONSUME_ITEM_IMMEDIATELY:			equ 1 		; 0 = OFF, 1 = ON	If enabled, consumable items are removed immediately when used in battlescene. This allows item drops to work with a full inventory. Don't enable this if you can equip consumable items in your hack.


; Menu enhancements
ACCURATE_LAND_EFFECT_DISPLAY:       equ 1       ; Reads values to be displayed from a table. Damage multipliers are converted to reduction percent values during assembly through a macro.
ALTERNATE_JEWEL_ICONS_DISPLAY:      equ 1       ; 0 = OFF, 1 = small icons in top right corner of the K/D window, 2 = no display.
DRAW_CRACKS_OVERLAY_IN_ITEM_MENU:   equ 1       ; Draws a cracked icon for damaged items in item submenus.
EIGHT_CHARACTERS_MEMBER_NAMES:      equ 1       ; Remodels windows and sprites to make room for an extra character in Force member names.
EXTENDED_SPELL_NAMES:               equ 1       ; Increases the maximum number of characters in spell names from 6 to 7, and makes room for them to span 2 lines.
EXTENDED_STATUS:                    equ 1       ; Display additional information on the member screen: Promotion indicator, Critical hit type and chance, Double and Counter chances, Resistance levels, and Movetype name.
FULL_CLASS_NAMES:                   equ 1       ; Remodels the member status and members list screens in order to fit fully spelled out class names which are also displayed in dialogues, while the classic shorthands are still used in places where space is limited.
SHOW_ALL_SPELLS_IN_MEMBER_SCREEN:   equ 1       ; All spells now appears on the member status screen regardless of whether they are affected by silence. (Without modifications to spell definitions, this impacts enemy-only spells.)
SHOW_EFFECTIVE_LEVEL:               equ 1       ; Effective level (i.e., current level + promoted extra levels if promoted) is shown for allies instead of current level.
SHOW_ENEMY_LEVEL:                   equ 1       ; The enemy's current level is shown on the member status screen.
SHOW_STATUS_EFFECT_COUNTER:         equ 1       ; Shows status effect counter values next to the corresponding tiles on the member status screen.
THREE_DIGITS_STATS:                 equ 1       ; Remodels the member status screen and mini status window to make room for 3 digits stat values.

; If standard build, and either THREE_DIGITS_STATS or FULL_CLASS_NAMES are enabled, implement a second member list stats page.
secondMembersListPage = 0
    if (STANDARD_BUILD&(THREE_DIGITS_STATS|FULL_CLASS_NAMES)=1)
secondMembersListPage = 1
    endif
SECOND_MEMBERS_LIST_PAGE: equ secondMembersListPage


; Sound driver
MUSIC_RESUMING:                     equ 1       ; Enable music resuming (musics only resume in battlescenes if they are added to 'resumingbattlescenemusics-standard.asm' list)
RESUME_MUSIC_AFTER_JOIN_JINGLE:     equ 1       ; Resume background music after playing a "Joined the Force" jingle.


; Data expansions
EXPANDED_CLASSES:           equ 1       ; Enable support for 64 classes.
EXPANDED_FORCE_MEMBERS:     equ 1       ; Enable all 32 force members supported by the engine instead of 30.
EXPANDED_ITEMS_AND_SPELLS:  equ 1       ; Expand number of items from 127 to 255, and number of spells from 44 to 63. Forces build of a >= 4MB ROM with 32KB SRAM.
EXPANDED_MAPSPRITES:        equ 1       ; Store mapsprite index in word-sized structure allowing 65k+ unique sprites.


; Hardware expansions
ROM_EXPANSION:              equ 1       ; 0 = 2 MB ROM, 1 = 4 MB ROM (default), 2 = 6 MB ROM
SRAM_EXPANSION:             equ 1       ; Expands cartridge SaveRAM from 8KB to 32KB. (8-bit)
SAVED_DATA_EXPANSION:       equ 1       ; Expands the save file size.

; If standard build, and either ROM_EXPANSION or EXPANDED_ITEMS_AND_SPELLS are enabled, build an expanded ROM.
expandedRom = 0
    ;if (STANDARD_BUILD&(ROM_EXPANSION!EXPANDED_ITEMS_AND_SPELLS)=1)
    if (STANDARD_BUILD=1)
        if (ROM_EXPANSION!EXPANDED_ITEMS_AND_SPELLS>=1)
expandedRom = 1
        endif
    endif
EXPANDED_ROM: equ expandedRom

; If building a >= 6MB ROM, implement ROM and SRAM mapping management, supporting both SEGA and Extended SSF mappers.
memoryMapper = 0
    if (ROM_EXPANSION>=2)
memoryMapper = 1
    endif
MEMORY_MAPPER: equ memoryMapper
SSF_SYSTEM_ID: equ 0    ; Put "SEGA SSF" string in ROM header to activate memory mapper on Mega EverDrive cartridges.

; If standard build, and either SAVED_DATA_EXPANSION, SF1_LEVELUP, LEARN_SPELLS_BASED_ON_TOTAL_LEVEL or ENABLE_BONUS_EXPERIENCE are enabled, expand saved data.
expandedSavedData = 0
    if (STANDARD_BUILD&(SAVED_DATA_EXPANSION|SF1_LEVELUP|LEARN_SPELLS_BASED_ON_TOTAL_LEVEL|ENABLE_BONUS_EXPERIENCE)=1)
expandedSavedData = 1
    endif
EXPANDED_SAVED_DATA: equ expandedSavedData

; If standard build, and either SRAM_EXPANSION, EXPANDED_SAVED_DATA, or EXPANDED_ITEMS_AND_SPELLS are enabled, expand SRAM.
expandedSram = 0
    if (STANDARD_BUILD&(SRAM_EXPANSION!EXPANDED_SAVED_DATA!EXPANDED_ITEMS_AND_SPELLS)=1)
expandedSram = 1
    endif
EXPANDED_SRAM: equ expandedSram

; If standard build, and both EXPANDED_SAVED_DATA and EXPANDED_SRAM are enabled, relocate saved data to cartridge SaveRAM.
relocatedSavedData = 0
    if (STANDARD_BUILD&(EXPANDED_SAVED_DATA&EXPANDED_SRAM)=1)
relocatedSavedData = 1
    endif
RELOCATED_SAVED_DATA_TO_SRAM: equ relocatedSavedData

; Assembler optimizations
OPTIMIZED_PC_RELATIVE_ADDRESSING:   equ 1       ; Optimize to PC relative addressing.
OPTIMIZED_SHORT_BRANCHES:           equ 1       ; Optimize short branches.
OPTIMIZED_ABSOLUTE_LONG_ADDRESSING: equ 1       ; Optimize absolute long addressing.
OPTIMIZED_ZERO_DISPLACEMENTS:       equ 1       ; Optimize zero displacements.
OPTIMIZED_ADDS_TO_QUICK_FORM:       equ 1       ; Optimize adds to quick form.
OPTIMIZED_SUBS_TO_QUICK_FORM:       equ 1       ; Optimize subtract to quick form.
OPTIMIZED_MOVE_TO_QUICK_FORM:       equ 1       ; Optimize move to quick form.


    ; Apply optional assembler optimizations.
    if (STANDARD_BUILD&OPTIMIZED_PC_RELATIVE_ADDRESSING=1)
        opt op+     ; Switches to PC relative addressing from absolute long addressing if this is permissible in the current code context.
    endif
    if (STANDARD_BUILD&OPTIMIZED_SHORT_BRANCHES=1)
        opt os+     ; Backwards relative branches will use the short form if this is permissible in the current code context.
    endif
    if (STANDARD_BUILD&OPTIMIZED_ABSOLUTE_LONG_ADDRESSING=1)
        opt ow+     ; If the absolute long addressing mode is used but the address will only occupy a word, the Assembler will switch to the short form.
    endif
    if (STANDARD_BUILD&OPTIMIZED_ZERO_DISPLACEMENTS=1)
        opt oz+     ; If the address register is used with a zero displacement, the Assembler will switch to the address register indirect mode.
    endif
    
    ; When these options are enabled, provided that it is permissible in the current code context, all ADD, SUB and MOVE instructions are coded as quick forms.
    if (STANDARD_BUILD&OPTIMIZED_ADDS_TO_QUICK_FORM=1)
        opt oaq+
    endif
    if (STANDARD_BUILD&OPTIMIZED_SUBS_TO_QUICK_FORM=1)
        opt osq+
    endif
    if (STANDARD_BUILD&OPTIMIZED_MOVE_TO_QUICK_FORM=1)
        opt omq+
    endif
