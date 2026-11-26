# Illusion of Gaia and Time

*Illusion of Gaia and Time* is a Super Nintendo ROM hack of Quintet’s *Illusion of Gaia*. It follows Will and his friends on the original journey, with a revised script, more flexible controls, and new equipment that changes how Will and Freedan use their abilities. The script builds on L Thammy’s retranslation and develops the friendships within the group, the history of the ruins, and the choices posed by the comet.

This README describes the **Story v111 playtest build** on the `drew/gaia-and-time` branch. The full gameplay QA pass is pending.

## Inherited from GaiaLabs and Retranslation

- **ROM foundation.** GaiaLabs Base ROM 0.2.8 and Gaia Core provide the extracted game source, asset loaders, and build tools.
- **Script and presentation.** L Thammy’s English retranslation provides the script foundation. GaiaLabs contributes the character-specific dialogue borders, enhanced fonts, centered location titles, boot logo, and the restored red fountain palette in Seaside Palace.
- **Audio.** MSU-1 soundtrack support and scene music fades. MSU-1 playback requires a compatible emulator or cartridge and a matching external music pack.
- **Minimap V2.** A scrollable map for combat areas shows enemies, chests, exits, and Dark Space. Gaia and Time integrates the map with its controls. Press **Start** in a combat area to open it.
- **Inventory and HUD.** Stack counts, optional automatic Red Jewel credit, the Relics tab, an equipped-item icon, and the Minimal HUD setting. Supported locks, altars, statues, and puzzles can use the appropriate quest item when you interact with them.
- **Travel and exploration.** Sky Deliveryman return travel, replacement pickups at Nazca for missed Sky Garden Red Jewels, and the Black Crystal Glasses sparkle system.
- **New Game+ and fixes.** New Game+ becomes available in the Diary after completion. Inherited fixes include quicker Pyramid portal re-entry and the flower’s follow-up dialogue in Edward Castle.

## Added or updated in Gaia and Time

### Story and presentation

- Chapter-by-chapter script revisions combine earlier Gaia and Time writing with new scenes and exchanges. Thoughts, spoken dialogue, narration, and written documents have their own presentation.
- **Normal**, **Instant**, and **Cinematic** text speeds. Cinematic is the default for a new game. Hold the mapped **Run** action to speed up text in Normal and Cinematic.
- New games start in Stereo with Classic A controls. The simplified Diary opens directly into file operations and uses mapped Confirm and Cancel inputs for New Game+.

### Controls and combat

- **Auto-Run** starts a sprint after 120 frames of movement, or 15 with Run held. Turning sideways keeps momentum. Reversing direction resets it. Turning Auto-Run off lets the mapped Run button start a sprint immediately.
- **Field item cycling** has separate forward and backward actions. With Classic A, **R** cycles forward, **X** cycles backward, and **L** blocks. Jumping Slash and Spin Dash work with a single mapped Block action.
- **Recovery and pacing.** Dark Space restores full HP, transformations animate faster from the first use, and Psycho Slider has a shorter recovery. A fresh game starts with 400 Dark Power.

### Equipment, rewards, and exploration

| Feature | Effect |
| --- | --- |
| **Gem’s Ledger** | Earned after turning in one Red Jewel. It reports how many jewels you’ve turned in and the total available in the current region. |
| **Negative Arc** | Earned after turning in five Red Jewels. While equipped, it reverses Will’s telekinesis so he pushes instead of pulls. |
| **Shira’s Gift** | Earned through dialogue choices. While equipped, it shortens Will’s Psycho Dash and Spin Dash charge and allows him to extend Psycho Slider by holding Attack. |
| **Knight’s Emblem** | Available from Bill, with a fallback pickup at Angkor Wat. While equipped, it shortens Freedan’s Dark Flare and Aura Barrier charge, widens Aura Barrier, and lets him sustain it by holding Block. |
| **Herb refills** | Gem replaces a spent Herb for 50 Dark Power, up to the capacity you’ve earned. |

- Seth can give Will the Black Crystal Glasses early, with later opportunities to obtain them. In South Cape, the fisherman takes the jewel-related spot after the Seaside Cave visit until the jewel is collected. In Edward Castle, the sleeping and awake guard encounters award the same Red Jewel.
- Will keeps the Memory Melody after using it to help Lance.

## Source and credits

Project patches live in [`baserom/`](baserom/), with the chapter script in [`baserom/retranslation-dialogue/`](baserom/retranslation-dialogue/). See the [base ROM documentation](docs/README.md) for the extraction and rebuild workflow.

Original game by **Quintet and Enix**. English retranslation by **L Thammy**. Thanks to **Azarem and the GaiaLabs contributors** for the [Base ROM](https://github.com/Azarem/gaia-iog-baserom), [Gaia Core](https://github.com/Azarem/gaia-core), and [Illusion of Gaia: Retranslated](https://github.com/Azarem/IOGRetranslation).
