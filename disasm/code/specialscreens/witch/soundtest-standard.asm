
; Original soundtest has been altered with replaced and/or added musics through an automated tool.
; Manual edits in this file is strongly discouraged.

; =============== S U B R O U T I N E =======================================


SoundTest:      txt     464                         ; "Oh! I have a good idea.{N}Let's listen to music!{W1}"
                sndCom  SOUND_COMMAND_FADE_OUT
                clr.w   ((CURRENT_SPEECH_SFX-$1000000)).w
                clr.w   d0
                clr.w   d7                          ; D7 = # bytes into sound table, so we clear it here
                
                lea     table_SoundtrackTitles(pc),a0
                clr.w   d1
                moveq   #-1,d2                      ; d2.w = index beyond which a number is written instead of a title (-1 = disabled)
                
@UpdateTrack:   move.b  table_Soundtracks(pc,d7.w),d1
                jsr     (DisplaySoundtrackTitle).w
                
@Start:         jsr     (WaitForVInt).w
                
@Right:         btst    #INPUT_BIT_RIGHT,((PLAYER_1_INPUT-$1000000)).w
                beq.s   @Left
                cmpi.w  #108,d7      ; check we're not trying to go beyond final track
                bge.s   @First      ; if we are, go to first track (circular navigation)
                addq.w  #1,d7
                bra.s   @UpdateTrack
                
@Left:          btst    #INPUT_BIT_LEFT,((PLAYER_1_INPUT-$1000000)).w
                beq.s   @A
                tst.w   d7          ; check we're not trying to go below the first track
				ble.s   @Last       ; if we are, go to last track (circular navigation)
                subq.w  #1,d7
                bra.s   @UpdateTrack
                
@First:         move.b  #0,d7       ; go to first track
                bra.s   @UpdateTrack

@Last:          move.b  #108,d7      ; go to last track
                bra.s   @UpdateTrack

@A:             btst    #INPUT_BIT_A,((PLAYER_1_INPUT-$1000000)).w
                beq.s   @C
                
                ; Fade out if pressed A
                sndCom  SOUND_COMMAND_FADE_OUT
                bra.s   @Start
                
@C:             btst    #INPUT_BIT_START,((PLAYER_1_INPUT-$1000000)).w
                bne.s   @PlayTrack2
                btst    #INPUT_BIT_C,((PLAYER_1_INPUT-$1000000)).w
                beq.s   @B
				
                ; Play track if pressed C or play track without stopping first if pressed START
@PlayTrack:     sndCom  MUSIC_STOP
@PlayTrack2:    move.b  d1,d0
                sndCom  SOUND_COMMAND_GET_D0_PARAMETER

                ; Exit sound test if pressed B
@B:             btst    #INPUT_BIT_B,((PLAYER_1_INPUT-$1000000)).w
                bne.s   @Return
                bra.s   @Start
                
@Return:        rts

    ; End of function SoundTest

; ---------------------------------------------------------------------------

table_Soundtracks:
                dc.b MUSIC_MAIN_THEME
                dc.b MUSIC_ATTACK
                dc.b MUSIC_PROMOTED_ATTACK
                dc.b MUSIC_PROMOTED_ATTACK_LOOP
                dc.b MUSIC_ENEMY_ATTACK
                dc.b MUSIC_BOSS_ATTACK
                dc.b MUSIC_ZEON_ATTACK
                dc.b MUSIC_TOWN
                dc.b MUSIC_SAD_JOIN
                dc.b MUSIC_SAVE
                dc.b MUSIC_CURE
                dc.b MUSIC_UNUSED_REVIVE
                dc.b MUSIC_REVIVE
                dc.b MUSIC_CUSTOM_THE_FIRST_BATTLE
                dc.b MUSIC_CUSTOM_SILENCE
                dc.b MUSIC_CUSTOM_SELF_DISCIPLINE
                dc.b MUSIC_CUSTOM_FINAL
                dc.b MUSIC_CUSTOM_LAST_AREA_ABRIDGED
                dc.b MUSIC_CUSTOM_SHOP
                dc.b MUSIC_CUSTOM_AIRSHIP
                dc.b MUSIC_CUSTOM_CHOOSE_A_PATH
                dc.b MUSIC_CUSTOM_GUARDIANA_CASTLE
                dc.b MUSIC_CUSTOM_BATTLE_FOR_TOMORROW
                dc.b MUSIC_CUSTOM_CHALA
                dc.b MUSIC_CUSTOM_YOYO_SAD
                dc.b MUSIC_CUSTOM_YOYO
                dc.b MUSIC_CUSTOM_COZY_CAVE
                dc.b MUSIC_CUSTOM_MAGUS
                dc.b MUSIC_CUSTOM_MAGUS_ABRIDGED
                dc.b MUSIC_INTRO
                dc.b MUSIC_WITCH
                dc.b MUSIC_SUSPEND
                dc.b MUSIC_SAD_THEME_2
                dc.b MUSIC_ELVEN_TOWN
                dc.b MUSIC_MITULA
                dc.b MUSIC_SAD_THEME_3
                dc.b MUSIC_SAD_THEME_1
                dc.b MUSIC_PIANO_THEME
                dc.b MUSIC_CORRUPTED_SAVE
                dc.b MUSIC_JOIN
                dc.b MUSIC_PROMOTION
                dc.b MUSIC_CURSED_ITEM
                dc.b MUSIC_ITEM
                dc.b MUSIC_TITLE
                dc.b MUSIC_BATTLE_THEME_3
                dc.b MUSIC_BATTLE_THEME_1
                dc.b MUSIC_SHRINE
                dc.b MUSIC_FINAL_BATTLE
                dc.b MUSIC_MITHRIL_DIGGERS
                dc.b MUSIC_CASTLE
                dc.b MUSIC_HEADQUARTERS
                dc.b MUSIC_MITULA_SHRINE
                dc.b MUSIC_ENDING
                dc.b SFX_MENU_SWITCH
                dc.b SFX_MENU_SELECTION
                dc.b SFX_VALIDATION
                dc.b SFX_REFUSAL
                dc.b SFX_DIALOG_BLEEP_1
                dc.b SFX_DIALOG_BLEEP_2
                dc.b SFX_DIALOG_BLEEP_3
                dc.b SFX_DIALOG_BLEEP_4
                dc.b SFX_DIALOG_BLEEP_5
                dc.b SFX_DIALOG_BLEEP_6
                dc.b SFX_DIALOG_BLEEP_7
                dc.b SFX_DIALOG_BLEEP_8
                dc.b SFX_SPELL_CAST
                dc.b SFX_DOOR_OPEN_HIGH_PITCH
                dc.b SFX_WALKING
                dc.b SFX_UNUSED_FROM_LANDSTALKER
                dc.b SFX_LIGHTNING_1
                dc.b SFX_LIGHTNING_2
                dc.b SFX_HIT_1
                dc.b SFX_HIT_2
                dc.b SFX_BLAST
                dc.b SFX_SWORDS_HIT
                dc.b SFX_JUMP
                dc.b SFX_FALLING
                dc.b SFX_WARP
                dc.b SFX_CHIRRUP_SANDALS
                dc.b SFX_MONSTER_DIALOG_BLEEP
                dc.b SFX_DOOR_OPEN
                dc.b SFX_BIG_DOOR_RUMBLE
                dc.b SFX_MONSTER_SCREAM
                dc.b SFX_BUUBOBI
                dc.b SFX_SECRET_PATH_ROCK
                dc.b SFX_PSH
                dc.b SFX_PSHHH
                dc.b SFX_BLOAB
                dc.b SFX_BLO
                dc.b SFX_LANDSTALKER_ITEM
                dc.b SFX_LEVEL_UP
                dc.b SFX_PRISM_LASER_LOADING
                dc.b SFX_SPAWN
                dc.b SFX_SFCD_STATUES
                dc.b SFX_DESOUL
                dc.b SFX_SITD_HOWL
                dc.b SFX_PRISM_LASER_FIRING
                dc.b SFX_BOOST
                dc.b SFX_DESOUL_HOVERING
                dc.b SFX_PRISM_LASER_CUTSCENE_FIRING
                dc.b SFX_TAROS_DIALOG_BLEEP
                dc.b SFX_HEALING
                dc.b SFX_BLAST_SPELL
                dc.b SFX_WING_FLAP
                dc.b SFX_BATTLEFIELD_DEATH
                dc.b SFX_DEMON_BREATH
                dc.b SFX_INTRO_LIGHTNING
                dc.b SFX_BOLT_SPELL
                dc.b SFX_TINKLING


; ---------------------------------------------------------------------------

table_SoundtrackTitles:
                defineName ""
                defineName "Test Silence"
                defineName "Test Note Length"
                defineName "Test Basic"
                defineName "Test Tricky Loop"
                defineName "Test Illegal Volume Ramp"
                defineName "Test Sample"
                defineName "Test Effects"
                defineName "Test PSG"
                defineName "Lurking in the Darkness"
                defineName "Witch in the Forest of Illusion"
                defineName "Midnight in the Forest of Illusion"
                defineName "Time of Trials"
                defineName "Fairy Woods"
                defineName "Dreaming Elis"
                defineName "Reminiscence"
                defineName "Heartbreak"
                defineName "Twilight of the Warriors"
                defineName "Oh, Damnit"
                defineName "Joined the Party"
                defineName "Obviously Town Theme"
                defineName "Maker's Ruin"
                defineName "L1 Battle"
                defineName "SF1 Attack"
                defineName "First Area"
                defineName "Promotion"
                defineName "You've Been Cursed!"
                defineName "It's a Treasure Chest!"
                defineName "Shining Force II"
                defineName ""
                defineName ""
                defineName ""
                defineName ""
                defineName "The Call of a Long Journey"
                defineName "Entrance to the Demon World"
                defineName "A Message from Ancient Times"
                defineName "The King of Devils has Appeared"
                defineName "Dwarf Dwarf Dwarf"
                defineName "The Bloodline of Ground Seal"
                defineName "The Caravan Proceeds"
                defineName "Ancient Wings"
                defineName "Chosen Heroes"
                defineName ""
                defineName ""
                defineName ""
                defineName "The First Battle"
                defineName "Silence"
                defineName "Self Discipline"
                defineName "Final"
                defineName "Last Area (Abridged)"
                defineName "Shop"
                defineName "Airship"
                defineName ""
                defineName ""
                defineName ""
                defineName ""
                defineName "Choose a Path"
                defineName "Guardia(na) Castle"
                defineName "Battle for Tomorrow"
                defineName "Cha-La"
                defineName "Yoyo (Sad)"
                defineName "Yoyo"
                defineName "Cozy Cave"
                defineName "Magus"
                defineName "Magus (Abridged)"
                defineName "SFX: MENU_SWITCH"
                defineName "SFX: MENU_SELECTION"
                defineName "SFX: VALIDATION"
                defineName "SFX: REFUSAL"
                defineName "SFX: DIALOG_BLEEP_1"
                defineName "SFX: DIALOG_BLEEP_2"
                defineName "SFX: DIALOG_BLEEP_3"
                defineName "SFX: DIALOG_BLEEP_4"
                defineName "SFX: DIALOG_BLEEP_5"
                defineName "SFX: DIALOG_BLEEP_6"
                defineName "SFX: DIALOG_BLEEP_7"
                defineName "SFX: DIALOG_BLEEP_8"
                defineName "SFX: SPELL_CAST"
                defineName "SFX: DOOR_OPEN_HIGH_PITCH"
                defineName "SFX: WALKING"
                defineName "SFX: UNUSED_FROM_LANDSTALKER"
                defineName "SFX: LIGHTNING_1"
                defineName "SFX: LIGHTNING_2"
                defineName "SFX: HIT_1"
                defineName "SFX: HIT_2"
                defineName "SFX: BLAST"
                defineName "SFX: SWORDS_HIT"
                defineName "SFX: JUMP"
                defineName "SFX: FALLING"
                defineName "SFX: WARP"
                defineName "SFX: CHIRRUP_SANDALS"
                defineName "SFX: MONSTER_DIALOG_BLEEP"
                defineName "SFX: DOOR_OPEN"
                defineName "SFX: BIG_DOOR_RUMBLE"
                defineName "SFX: MONSTER_SCREAM"
                defineName "SFX: BUUBOBI"
                defineName "SFX: SECRET_PATH_ROCK"
                defineName "SFX: PSH"
                defineName "SFX: PSHHH"
                defineName "SFX: BLOAB"
                defineName "SFX: BLO"
                defineName "SFX: LANDSTALKER_ITEM"
                defineName "SFX: LEVEL_UP"
                defineName "SFX: PRISM_LASER_LOADING"
                defineName "SFX: SPAWN"
                defineName "SFX: SFCD_STATUES"
                defineName "SFX: DESOUL"
                defineName "SFX: SITD_HOWL"
                defineName "SFX: PRISM_LASER_FIRING"
                defineName "SFX: BOOST"
                defineName "SFX: DESOUL_HOVERING"
                defineName "SFX: PRISM_LASER_CUTSCENE_FIRING"
                defineName "SFX: TAROS_DIALOG_BLEEP"
                defineName "SFX: HEALING"
                defineName "SFX: BLAST_SPELL"
                defineName "SFX: WING_FLAP"
                defineName "SFX: BATTLEFIELD_DEATH"
                defineName "SFX: DEMON_BREATH"
                defineName "SFX: INTRO_LIGHTNING"
                defineName "SFX: BOLT_SPELL"
                defineName "SFX: TINKLING"
