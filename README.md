# Foreign Territory 

**A 2D top-down sci-fi survival roguelite** · Godot · GDScript  
**Development status:** Gameplay prototype / work in progress

## Summary

Foreign Territory follows an alien who crash-lands in an unfamiliar world and must recover the parts needed to repair their ship and escape. Starting at a suburban crash site, the player travels through increasingly hostile environments, facing local wildlife, humans, automated defenses, and experimental technology.

With limited equipment and no easy way home, the player must survive by salvaging materials, adapting to the environment, and integrating new technology into their arsenal. The game combines automatic combat and randomized roguelite upgrades with a more thematic, skill-tree-inspired progression system. Each run gives the player opportunities to develop a different build, specialize in certain abilities, or combine multiple archetypes.

## Project Resources
 
- [Web-playable version of our game](https://midnightnixs.itch.io/foreign-territory)
- [Trailer](https://youtu.be/vVIDZzZ7h5w)
- [Press Kit](https://app.notion.com/p/ForeignTerritory-Press-Kit-56c8032671b48287910301d916588ce9?source=copy_link)
- [Proposal](https://docs.google.com/document/d/1qwWCpMwKJGOLQ-rRJt8G8zisCa2XHFhv6zSWars0eWM/edit?usp=sharing)

## Gameplay Explanation
 
### Gameplay Loop
 
1. Enter a room and survive its enemy wave using automatic or cursor-aimed attacks, movement, and dashing.
2. Defeat enemies to gain experience and collect upgrade or augmentation drops.
3. Improve stats, acquire new abilities, and develop synergies between augmentations.
4. Clear the room to unlock its exits and progress to the next encounter.
5. Defeat each floor's boss and collect its ship repair part.
6. Recover all three parts to complete the campaign.
 
If the player dies, temporary run progression is lost. Currency earned from elites and bosses can be spent on permanent upgrades between runs.
 
### Controls
 
| Input | Action |
| --- | --- |
| `WASD` / Arrow keys | Move |
| `Space` | Dash |
| `E` | Interact with an unlocked doorway |
| `Esc` | Pause / resume and access augmentation inventory |
| `T` | Toggle between automatic targeting and cursor aiming |
| Mouse | Aim plasma shots in cursor mode, select rewards, and navigate menus |
| `1`–`9` (number row or numpad) | Select the corresponding displayed upgrade or augmentation |
| `'` (apostrophe) | Open an augmentation selection (debug only) |
| `;` (semicolon) | Instantly level up once (debug only) |

### Game Modes

| Mode | Description |
| --- | --- |
| **Campaign** | Five floors with three combat rooms per floor and a separate initial starting room. Each floor ends with a boss encounter and ship repair part. |
| **Endless Waves (Testing)** | Repeated waves in a single arena, with increasing difficulty and recurring boss encounters. The five thematic enemy pools cycle as depth increases. |

The room transition framework is implemented, including door locking, doorway-based player placement, and preservation of player progression between rooms. Room progression is currently linear and uses a placeholder arena unless custom room scenes are supplied. Procedural layouts, branching paths, and backtracking are not yet implemented.

### Player & Combat

- WASD or arrow-key movement, dashing with temporary invulnerability, and plasma attacks that can toggle between targeting the nearest enemy and aiming toward the cursor. Both modes fire automatically.
- Health, regenerating shields, armor, attack speed, critical chance, critical damage, luck, and other upgradeable combat stats.
- Enemy melee and ranged attacks, elite and armored enemies, boss encounters, and depth-based difficulty scaling.
- Basic damage feedback, including floating enemy damage numbers, critical hit indicators, enemy name labels, and red or cyan player flashes for health or shield damage.

### Progression & Augmentations

Enemies grant experience and have a chance to drop rewards. Leveling up increases base damage and restores a portion of missing health. Stat upgrades improve the player's attributes, while **augmentations** (previously called relics) introduce new abilities and mechanical interactions.

There are currently **52 augmentations**, including six hybrid abilities, across four archetypes:

| Archetype | Focus | Example abilities |
| --- | --- | --- |
| **Scrap** | Projectile splitting, physical AoE, and armor | Splinter Rounds, Fragmentation, Scrap Storm |
| **Engineering** | Automation, precision, and periodic activations | Combat Drone, Target Scanner, High-Caliber Shot |
| **Bio** | Regeneration, infection, and adaptation | Parasitic Seed, Contagion, Rapid Evolution |
| **Energy** | Shields, plasma, electricity, and energy reactions | Arc Discharge, Railgun, Plasma Field |

Acquiring or leveling up an augmentation increases the rank of its primary archetype. These ranks unlock higher-tier abilities and increase the selection weighting of that archetype, rather than directly increasing the player's stats.

### Permanent Progression

Elite enemies and bosses award persistent currency, which can be spent in the main menu on starting damage, health, movement speed, attack speed, luck, extra reward choices, and additional rerolls. Purchased upgrades and unspent currency are saved locally between sessions.

### Running & Testing

Open `project.godot` in Godot 4 (the current project configuration targets 4.7) and press **F5**. Use Campaign to test room and floor progression, or Endless Waves to test combat, scaling, and augmentation builds.

## Asset Credits

| Creator | Title | Source |
| --- | --- | --- |
| MOMONGA | Sci-Fi Dungeon Crawler Roguelike Tileset Asset Pack | [itch.io](https://momongaa.itch.io/16x16-sci-fi-shooter-tileset-dungeon-crawler) |
| IvoryRed | Rpg Miniatures : The Archer | [itch.io](https://ivoryred.itch.io/rpg-miniatures-the-archer) |
| pixel-boy | Ninja Adventure - Asset Pack | [itch.io](https://pixel-boy.itch.io/ninja-adventure-asset-pack) |
| Riclmbr | Pixel Projectiles - Bullets, Arrows & Laser Beams | [itch.io](https://riclmbr.itch.io/pixel-projectiles-bullets-arrows-laser-beams-472-animated) |
| Phewcumber | Free Rat Pack | [itch.io](https://phewcumber.itch.io/rat-pack) |
| LYASeeK | MiniFolks - Humans | [itch.io](https://lyaseek.itch.io/minifhumans) |
| Pixelnauta | Pixel Dimensional Portal | [itch.io](https://pixelnauta.itch.io/pixel-dimensional-portal-32x32) |
| The Game Smith | TopDown Fence Posts | [itch.io](https://not-a-kappa-games.itch.io/topdown-fence-posts) |

## Team Member Contributions
 
## Paul Nguyen
 
### Main Role - Technical Artist

As the technical artist of the project, I was responsible for creating visual assets for the game
and implementing free assets, animations, projectiles, and tilemaps to create a cohesive art style.
 
### Sub-Role - User Experience
 
I was also responsible for creating a comfortable game experience for players, which included designing the HUD, upgrade/augmentation selection cards, and adding UI assets for all the buttons and displays.

### Contributions outside of roles

I helped contribute to some work related to level design, user interface, and game feel for the project.
- Level Design: I helped build the level template (`level_template.tscn`) so that the map is cohesive in different rooms, and I integrated tilemap assets for the levels. I also set up editor guides to visually layout the rooms and exits.
- User Interface: I integrated a free UI theme from itch.io to setup a consistent font and display layout, including the background color, button style, and frames for the game.
- Game Feel: I contributed to the tuning of player dashing, pixel shadows, frame-timed attacks, projectile impacts, and animation cooldowns to improve the visual quality of gameplay.

### Joint contributions

I worked with Leonardo to develop the checkerboard grid tilemaps and artistic style for the game. I also coordinated with Nicolas and Xunye to implement assets for specific mob attacks and work around unique gameplay mechanics with limited animations and sprites. I also had meetings with individual members to get feedback on game feel and visual assets.
 
### Competency Claim: Versioning and Team Development - Developed
 
**GitHub Username:** [paulcnguyen12](https://github.com/paulcnguyen12)

**Relevant Game System(s):** Art and asset integration (Git branching and merging), level scenes, player/enemy animation and attack integration
 
#### Claim

I am claiming Developed in Versioning and Team Development because of my art and asset integration into the shared repository while keeping up with changing gameplay mechanics. I worked on a seperate 'game-assets' branch and consistently merged 'main' into it to coordinate and solve conflicts with other teammates.

#### Technical Approach

As the technical artist, I was responsible for managing files that other teammates depended on to develop the visual aspects of the project, such as most of the scenes, 'enemy.gd', 'game_hud.gd', and the asset folders. Initially, I made a few errors when merging into 'main' because I've never dealt with branches before. However, I got more comfortable with Git workflows overtime and learned to be more careful with merging.

To avoid any conflicts on 'main', I followed a procedure to merge 'main' into 'game-assets' first, test the project on Godot, and merge it back to 'main'. I also made regular commits and pull requests throughout the project to make sure that other teammates can review my changes, and I updated my branch as soon as I made significant changes to files.

#### Development and Iteration

I ran into some issues related to the configuration of tiles in the level scenes when merging, and it was difficult to find the root of the problem when Github does not display .tscn files very well. To resolve this, I made sure to always close Godot before merging or fixing scene files, and I always commit to ensure that my work wouldn't be lost.

Updating from 'main' and merging branches also gave me the opportunity to check the work of other teammates. At one point, there was a [duplicate project folder](https://github.com/newongshea-wq/foreign_territory/commit/1a76240bcb1ec2db4279b3444ffe166e7b19745f) that could disrupt our entire project, so I made sure to remove it as fast as possible. Merging branches also allowed me to playtest the changes that other teammates made and control the assets around these changes.
 
#### Testing and Evaluation

After each merge from 'main' or another teammate's branch, I tested the project by running the game, playing through the rooms, and making sure that the player/enemies are interacting correctly. I also made sure to check the Debugger's Errors tab for any errors that I might've not caught, and playtested with my friends to get another pair of eyes for the project. For any visual bugs or glitches, I located the files that may have conflicted with another teammate's work and resolved the issues to ensure that the game was visually consistent.
 
#### Your Contribution

I was responsible for managing my 'game-assets' branch, merges into 'main' or other branches, and fixes related to merge conflicts and bugs. I also managed my pull requests and communicated to my teammates about important changes that I made

I used Claude to explain the best merge workflow for Github Desktop and to help explain any issues related to scene merges.
 
#### Supporting Evidence
 
- [Merge branch 'main' into game-assets](https://github.com/newongshea-wq/foreign_territory/commit/22087687ae62fa81500f5d5f10cda4b293219bf4) - Example of a standard procedure to merge 'main' into 'game-assets', then back to 'main' afterwards
 - [mistake on duplicating folder](https://github.com/newongshea-wq/foreign_territory/commit/1a76240bcb1ec2db4279b3444ffe166e7b19745f) - Catching duplicate folder mistake and fixing the problem immediately
 - [Implementing mob assets after merging](https://github.com/newongshea-wq/foreign_territory/commit/336a4a4d175405bf192013d706e8f1ee71d5c842) - Testing enemy mechanics and implementing mob assets

### Competency Claim: Interaction Design - Mastered
 
**GitHub Username:** [paulcnguyen12](https://github.com/paulcnguyen12)

**Relevant Game System(s):** Enemy animation, attack telegraphs
 
#### Claim
 
#### Technical Approach
 
#### Development and Iteration
 
#### Testing and Evaluation
 
#### Your Contribution
 
#### Supporting Evidence
 
- [Link] - Description of what this demonstrates.

### Competency Claim: Interaction Design - Mastered
 
**GitHub Username:** [paulcnguyen12](https://github.com/paulcnguyen12)

**Relevant Game System(s):** 
 
#### Claim
 
#### Technical Approach
 
#### Development and Iteration
 
#### Testing and Evaluation
 
#### Your Contribution
 
#### Supporting Evidence
 
- [Link] - Description of what this demonstrates.

### Competency Claim: Interaction Design - Mastered
 
**GitHub Username:** [paulcnguyen12](https://github.com/paulcnguyen12)

**Relevant Game System(s):** 
 
#### Claim
 
#### Technical Approach
 
#### Development and Iteration
 
#### Testing and Evaluation
 
#### Your Contribution
 
#### Supporting Evidence
 
- [Link] - Description of what this demonstrates.



### Competency Claim: Versioning and Team Development Mastered

**GitHub Username:** newongshea-wq  
**Relevant Game System(s):** Repository management, gameplay systems, asset integration, team development

#### Claim

I am claiming Mastered in Versioning and Team Development for my work maintaining and integrating gameplay systems with the contributions of my teammates. Throughout development, I used version control to manage individual features, resolve conflicting implementations, establish repository standards, and recover from integration problems without rewriting shared history.

#### Technical Approach

I separated specific updates into separated commits with descriptions explaining their purpose. This made changes easier to review, integrate, and revert independen changes.

When integrating branches, I considered how changes to individual files would affect systems that other team members had implemented. Simply accepting one version of a conflicting file could remove gameplay functionality, animations, sound effects, or other features.

I also established a [.gitattributes configuration](https://github.com/newongshea-wq/foreign_territory/commit/41bc6b769139de74baad92def3eae8b3c2048669) to standardize Godot text files to LF while retaining CRLF for Windows scripts. Rather than repeatedly addressing unnecessary differences caused by inconsistent line endings, this establishes a repository-wide standard.

#### Development and Iteration

- [Game assets integration](https://github.com/newongshea-wq/foreign_territory/commit/ddc988a590ff076c612696afc57c00a36f5875c3): Integrated player and enemy assets while resolving conflicts with existing gameplay functionality.
- [Aimed basic attacks](https://github.com/newongshea-wq/foreign_territory/commit/9d69bdbda42fcd85a6637be02b828b7c842891ea): Adapted the implementation to a newer version of main that introduced sound effects, custom testing settings, and HUD changes.
- [Improved dynamic window scaling](https://github.com/newongshea-wq/foreign_territory/commit/c96b5b9ea6ddf3e6b2abc64844f6d28d89eb9888): Revised a teammate's window sizing implementation while preserving the other gameplay and interface changes.

Another issue occurred when I accidentally merged a pull request into our original repository rather than our working fork. I [reverted the incorrect merge](https://github.com/hc-app/foreign_territory/commit/08a09702a60281f7463256629d85836d9a3d51cc) and corrected the pull request destination before [merging into the working repository](https://github.com/newongshea-wq/foreign_territory/commit/c5f37f3d60cffe727e7035e74791e39e4ea9a936).

I chose to revert the merge rather than reset the repository or force-push because those alternatives could interfere with shared development history.

#### Testing and Evaluation

I used GitHub Desktop's change comparisons and repository history to examine overlapping modifications and identify which implementations needed to be retained.

I confirmed that the incorrectly targeted pull request was reverted and that my feature branch was subsequently merged into the correct repository.

The resulting history demonstrates that I was able to manage development beyond simply committing individual features. I addressed conflicts between independently developed systems and introduced preventative measures to reduce future integration problems.

#### Your Contribution

I managed the branches and commits for my gameplay contributions, directed the integration of overlapping implementations, established line-ending standards, and resolved the incorrectly targeted pull request.

My teammates developed the assets, audio, enemy AI, and environments that needed to be integrated. I am not claiming authorship of those contributions.

I used generative AI in order to help debug unknown errors as well as to help solve solely experience based or godot knowledge issues.

#### Supporting Evidence

- [Repository commit history](https://github.com/newongshea-wq/foreign_territory/commits/main/) — Progression of individual gameplay updates and collaborative development.
- [Improved dash responsiveness](https://github.com/newongshea-wq/foreign_territory/commit/c6ccbb93dbdec09cf5a2b64e3bd63fe20f24c0fb) — Example of a focused gameplay adjustment involving both code and animation resources.
- [Working repository pull request #4](https://github.com/newongshea-wq/foreign_territory/pull/4) — Integration of cursor aiming and other gameplay improvements.

---

### Competency Claim: Interaction Loops Mastered

**GitHub Username:** newongshea-wq  
**Relevant Game System(s):** Combat, experience, upgrades, augmentations, archetype progression, room progression, permanent progression

#### Claim

I am claiming Mastered in Interaction Loops for my design and development of the interconnected combat and progression loops in Foreign Territory. I developed these systems from the initial gameplay prototype and revised them throughout development to improve reward consistency, player agency, and build variety.

#### Technical Approach

I designed the game around several interaction loops occurring at different timescales:

- Combat: Move, attack, dodge, observe combat feedback, and reposition.
- Character progression: Defeat enemies, gain experience and rewards, improve the player's abilities, and face increasingly difficult encounters.
- Room progression: Clear encounters, obtain rewards, unlock exits, and progress toward boss encounters and ship repair parts.
- Permanent progression: Earn currency, purchase permanent upgrades, and begin subsequent runs with improved capabilities.

These loops reinforce one another. Combat contributes toward progression, while progression changes how the player approaches subsequent combat.

The reward system uses randomized choices, rarity, augmentation levels, and archetype requirements to create different builds between runs. Archetype ranks influence reward eligibility and weighting, while hybrid augmentations and unrestricted reward choices allow players to experiment outside their primary archetype.

Relevant implementations include [run_progression.gd](foreign-territory/scripts/systems/run_progression.gd), [game_catalog.gd](foreign-territory/scripts/data/game_catalog.gd), [relic_controller.gd](foreign-territory/scripts/actors/relic_controller.gd), and [wave_director.gd](foreign-territory/scripts/systems/wave_director.gd).

#### Development and Iteration

My [initial progression implementation](https://github.com/newongshea-wq/foreign_territory/commit/93eb394e6f7526d7f5006af4bc05f561bf714d9d) established experience and reward acquisition. As the game expanded, I identified problems with relying too heavily on randomized rewards and abilities that were largely independent of one another.

I introduced several changes to address these problems:

- [Reward pity](https://github.com/newongshea-wq/foreign_territory/commit/9b1428384047658d1e600bdeb3f331d8fa1b2f0f): Increased reward chances following unsuccessful drops to reduce excessively long periods without progression.
- [Archetype progression and reward weighting](https://github.com/newongshea-wq/foreign_territory/commit/b43a11b5b51fe5d6f7eb9a183124c3f8e9bd3eea): Encouraged players to develop synergistic builds rather than accumulate unrelated abilities.
- [Guaranteed room augmentation progression](https://github.com/newongshea-wq/foreign_territory/commit/a46660e2899913a15546d704668e2a7098ab70dd): Ensured that clearing a combat room without an augmentation drop still provides an augmentation opportunity.
- [Better level rewards](https://github.com/newongshea-wq/foreign_territory/commit/9339e1b7dc21797aaf0aad04a840c84b1de5f4ca): Introduced a stat upgrade selection on each level-up so that experience consistently leads to meaningful player decisions.

I considered converting several automatic augmentations into manually activated abilities to increase player involvement. However, this would introduce additional input and cooldown management to a game that allows players to accumulate numerous augmentations.

I instead introduced [optional cursor aiming](https://github.com/newongshea-wq/foreign_territory/commit/9d69bdbda42fcd85a6637be02b828b7c842891ea), allowing greater offensive control without removing automatic targeting or fundamentally changing the existing progression loops. Cursor aim was also implemented with the goal of giving players a way to target enemies that are higher priority to them specifically, rather than just the closest enemy.

#### Testing and Evaluation

During development, I identified issues with reward frequency, enemy difficulty, and the pacing of character progression. These observations informed the revisions described above.

I also introduced [debug reward keybinds](https://github.com/newongshea-wq/foreign_territory/commit/58544b0158282f2f12bb728ffaa9737a36a73b3e), a [single-room wave testing mode](https://github.com/newongshea-wq/foreign_territory/commit/068dd269e0b554dfd9ad5a6d2e1fab8f5cf99ff9), and a [keybind to advance waves](https://github.com/newongshea-wq/foreign_territory/commit/40e4cc8bd6e6a31928395fdffe1bc7b5187efe14). These allow progression and combat interactions to be examined without repeatedly completing entire runs.

The resulting progression structure reduces dependence on any single source of randomized rewards while retaining the variability expected from a roguelite.

One remaining limitation is that the number of possible augmentation combinations makes comprehensive balancing difficult. Reward weighting and difficulty scaling would benefit from further playtesting across different builds.

#### Your Contribution

I directed the design and development of the combat and progression framework, including experience, reward selection, rarity, augmentation leveling, archetypes, pity mechanics, and room progression.

My teammates contributed enemy behaviors, environment layouts, animations, audio, and other content that interacts with these systems.

I used generative AI in order to help debug unknown errors as well as to help solve solely experience based or godot knowledge issues.

#### Supporting Evidence

- [Room entrances and five-floor progression](https://github.com/newongshea-wq/foreign_territory/commit/121f8c577f0b71b217334897051e27c4d0b85a52) — Establishment of the larger encounter and run progression loop.
- [Archetype combat effects and hybrid augmentations](https://github.com/newongshea-wq/foreign_territory/commit/7ea768941d1e078a533888742478525012ec460d) — Interactions between character progression and combat.
- [Archetype progression, reward UI, and inventory](https://github.com/newongshea-wq/foreign_territory/commit/b9deca74b569dd136db100409de54e21df90faa0) — Presentation of progression decisions and feedback to the player.

---

### Competency Claim: Code Standards and Review Developed

**GitHub Username:** newongshea-wq  
**Relevant Game System(s):** Gameplay architecture, augmentation systems, enemy types, documentation, code integration

#### Claim

I am claiming Developed in Code Standards and Review for my work maintaining understandable and extensible gameplay code, reviewing implementations from other team members, and adapting existing systems as the project increased in complexity.

#### Technical Approach

I separated gameplay configuration, progression rules, and runtime effects into distinct components.

- [game_catalog.gd](foreign-territory/scripts/data/game_catalog.gd) contains definitions for augmentations, upgrades, rarity, and enemy pools.
- [run_progression.gd](foreign-territory/scripts/systems/run_progression.gd) handles reward eligibility, selection, and progression.
- [relic_controller.gd](foreign-territory/scripts/actors/relic_controller.gd) handles augmentation effects and their interactions with combat.
- [game_hud.gd](foreign-territory/scripts/ui/game_hud.gd) handles the presentation of rewards and player information.

This separation became particularly important when expanding the original collection of relics into archetypes and hybrid augmentations. It allowed reward definitions and eligibility rules to be expanded without duplicating the entire reward selection process for each ability.

I also maintained descriptive identifiers and short explanatory comments above functions. When modifying existing code, I attempted to preserve the comment structure unless the functionality being described had changed.

#### Development and Iteration

The [initial game data and progression configuration](https://github.com/newongshea-wq/foreign_territory/commit/b3c7f0809eb4fc8fe982b488b5464c4f17f7f1de) established a centralized location for gameplay definitions that could be expanded throughout development.

I later introduced [enemy type scaffolding](https://github.com/newongshea-wq/foreign_territory/commit/566118e4733999698a96202a50c592e1c47c8ebb) so that teammates could introduce thematic enemy types without needing to redesign the spawning framework.

While reviewing the sound and procedural branch, I identified several structural and behavioral concerns:

- Charging could potentially be represented as an enemy state rather than an independent enemy type.
- Enemy movement prediction could be circumvented by rapidly alternating movement directions.
- Repeated counting in the `should_stop` logic could potentially be replaced by tracking the relevant information more efficiently.
- An unnecessary nested project directory complicated the repository structure.

These were review observations and proposed improvements, rather than fixes that I necessarily implemented myself.

I also applied code review practices during [asset integration](https://github.com/newongshea-wq/foreign_territory/commit/ddc988a590ff076c612696afc57c00a36f5875c3), examining how changes to actor scenes and animations interacted with existing gameplay logic.

#### Testing and Evaluation

The expansion of the augmentation system provides evidence that the original code organization could be adapted to significantly more complex requirements.

The [archetype and hybrid augmentation implementation](https://github.com/newongshea-wq/foreign_territory/commit/7ea768941d1e078a533888742478525012ec460d) extends the existing gameplay framework rather than replacing it with separate progression implementations.

I also examined file differences when integrating branches to identify unintended changes to existing functionality and documentation.

A remaining limitation is that the augmentation controller has grown considerably as more effects have been introduced. Separating individual effects into additional components or resources could improve maintainability in future development.

#### Your Contribution

I directed the organization and maintenance of the gameplay systems I contributed, established their configuration structure, documented their functionality, and reviewed how other implementations interacted with them.

I am not claiming authorship of my teammates' enemy AI, procedural generation, audio, or asset implementations.

I used generative AI in order to help debug unknown errors as well as to help solve solely experience based or godot knowledge issues.

#### Supporting Evidence

- [Archetype progression and reward weighting](https://github.com/newongshea-wq/foreign_territory/commit/b43a11b5b51fe5d6f7eb9a183124c3f8e9bd3eea) — Adaptation of the existing data-driven progression structure.
- [Repository line-ending standards](https://github.com/newongshea-wq/foreign_territory/commit/41bc6b769139de74baad92def3eae8b3c2048669) — Consistent formatting across development environments.
- [Updated README documentation](https://github.com/newongshea-wq/foreign_territory/commit/659cc679b648b64b1efeffd246026eebcfbc277d) — Documentation of gameplay functionality and project structure.

---

### Competency Claim: Design Context Developed

**GitHub Username:** newongshea-wq  
**Relevant Game System(s):** Archetype design, augmentations, reward interface, combat controls, display scaling

#### Claim

I am claiming Developed in Design Context for adapting existing survival roguelite conventions, interface designs, and progression mechanics to the setting, platform, and intended player experience of Foreign Territory.

#### Technical Approach

Foreign Territory is a top-down survival roguelite about an alien attempting to survive an unfamiliar environment and recover the components necessary to repair its ship.

I drew upon established survival roguelite conventions, including automatic combat, randomized rewards, increasing enemy difficulty, and permanent progression. However, I wanted the mechanics to reflect the setting and establish distinct approaches to gameplay.

I reorganized the augmentation system around four thematic archetypes:

- Scrap: Salvaged materials, armor, physical damage, and projectile modification.
- Engineering: Automated weapons, drones, precision, and cooldown interactions.
- Bio: Regeneration, infection, adaptation, and survival.
- Energy: Plasma, electrical effects, shields, and burst damage.

These archetypes connect mechanical progression with the premise of an alien surviving through salvage, technological integration, and adaptation. Their different mechanical identities also give players recognizable directions when developing a build.

The archetypes and their interactions are defined in [game_catalog.gd](foreign-territory/scripts/data/game_catalog.gd) and [relic_controller.gd](foreign-territory/scripts/actors/relic_controller.gd).

#### Development and Iteration

The initial relic system consisted of largely independent abilities. I revised this through [archetype progression and reward weighting](https://github.com/newongshea-wq/foreign_territory/commit/b43a11b5b51fe5d6f7eb9a183124c3f8e9bd3eea) and [hybrid augmentations](https://github.com/newongshea-wq/foreign_territory/commit/7ea768941d1e078a533888742478525012ec460d) to establish stronger thematic and mechanical relationships.

For the reward interface, I drew inspiration from League of Legends' ARAM Mayhem augmentation selection screen. I adapted its presentation of tall selectable cards, rarity indicators, and reroll functionality to our game's progression system. Our implementation also accommodates additional reward choices obtained through permanent upgrades.

I also considered the amount of input expected from players in the survival roguelite genre. Automatic combat allows players to concentrate on movement and survival, but provides less direct offensive control. I introduced [toggleable cursor aiming](https://github.com/newongshea-wq/foreign_territory/commit/9d69bdbda42fcd85a6637be02b828b7c842891ea) to accommodate both approaches.

The intended platform also influenced implementation decisions. Because the game needed to accommodate different computers and a browser build, I worked on [separating physical window dimensions from the gameplay viewport](https://github.com/newongshea-wq/foreign_territory/commit/c96b5b9ea6ddf3e6b2abc64844f6d28d89eb9888) so that monitor resolution would not unnecessarily alter the player's experience.

#### Testing and Evaluation

I evaluated the game's controls and presentation through development and adjusted them when changes to camera zoom and window sizing negatively affected readability and gameplay.

For example, increased camera zoom made enemy nametags disproportionately large. I reduced their size, adjusted their positioning relative to health and armor bars, and subsequently addressed blurry text rendering.

These revisions demonstrate that the visual presentation needed to be adapted to the actual gameplay context rather than treated independently from the camera and display systems.

The resulting game retains recognizable survival roguelite conventions while adapting its progression, presentation, and controls to its own setting and intended experience.

Further testing with different players and browser configurations would help establish whether these adaptations consistently achieve their intended effects.

#### Your Contribution

My original responsibilities included gameplay systems and art direction. I directed the thematic archetypes, augmentation design, reward interface, progression structure, and several revisions to combat controls and visual feedback.

My teammates produced the final sprites, environments, animations, audio, and enemy content that contributed to the game's overall setting.

I used generative AI in order to help debug unknown errors as well as to help solve solely experience based or godot knowledge issues.

#### Supporting Evidence

- [Reward interface and augmentation inventory](https://github.com/newongshea-wq/foreign_territory/commit/b9deca74b569dd136db100409de54e21df90faa0) — Adaptation of existing reward interface conventions.
- [Reduced enemy nametag size](https://github.com/newongshea-wq/foreign_territory/commit/70c5bc2) — Adaptation of combat information to increased camera zoom.
- [Adjusted enemy nametag positioning](https://github.com/newongshea-wq/foreign_territory/commit/2f47d0c) — Improved presentation based on visible combat information.
- [Overhead text clarity fix](https://github.com/newongshea-wq/foreign_territory/commit/4f1d751) — Improved font rendering under camera scaling.

## Kevin Jia

### Main Role - Enemy AI

I was responsible for how enemies behaved(movement, attacks, thinking). I tried creating data files that describe an enemy's health, movement, and attacks, so a new enemy is a resource instead of another branch in enemy.gd. However, that task proved to be quite difficult so I implemented it in primarily the bosses(executioner and rat_king). The other enemies run on a traditional string-driven build.

### Sub-Role - Narrative

I wrote and implemented the story framing. These consisted on three primarily cutscenes: intro(crash landing on Earth), outro(win), and death screen. 

### Contributions outside of roles - Game Trailer

I recorded and edited the trailer of the game using DaVinci Resolve and non-copyrighted epic battle music online.

### Joint contributions - Character and Sound Design and Game Direction

I took part in making decisions on how characters looked, and the overall pivot from a suburban neighborhood to a medieval earth design style. I also took a role in the initial idea of the game, its gameplay framekwork, and overall direction. Additionally, I contributed to implementing some of the sounds, such as, cutscene typing, and main menu music(non copyright).

### Competency Claim: 

**GitHub Username:** [lavatoken](https://github.com/lavatoken)

**Relevant Game System(s):** Enemy data framework, enemy brain, boss resources, cutscenes, music

#### Claim

I am claiming Developed in Engine Usage because I used Godot's own architecture(custom Resources, .tres files, node composition, and autoload audio) to make enemies and cutscenes data driven instead of being hardcoded(albeit there's a mix so not mastered), then applied that to a second different boss without writing new behavior code.

#### Technical Approach

- Custom Resource classes(EnemyData, AttackData, BossPhase) with @export_group, @export_range and typed arrays(Array[AttackData], Array[BossPhase]) so every enemy state is editable in the .tres file.
- EnemyRegistry maps a catalog id to a .tres path and caches the load resource. If there's no data per ID, the enemy will use the old code
- EnemyBrain is a child Node to EnemyActor, composing new behavior onto existing actor
- Signals: spawned_minion allows wave director to count minions/non-boss enemies.
- Cutscenes are CanvasLayers that use Label.visible_characters with VC_CHARS_AFTER_SHAPING(no need for recentering!), Tweens for crash landing/white flashbang, and await based timing
- Menu music uses AudioStreamPlayer in AudioManager, so it keeps playing

#### Development and Iteration

Initially I creaated many Resource subclasses(projectile, charge, melee, etc). However, I soon came to realize that it was too large to finish. That's when I thought about implementing for Boss first, then enemy if there was time, so I downsized to just one AttackData(instead of multiple). This gave certain bosses, like the Executioner with their own custom attacks(sweep, charge, multi-axe throw[sick right]) and the Rat King with their own moves. As for the cutscenes, I spent a majority of the time trying to understand and create an intro cutscene, but once that was complete, I was able to copy and alter it to create the outro and death screen.

#### Testing and Evaluation

I ran each boss primarily in the regular campaign mode rather than test modes. This is because I actually had a lot of fun playing the game. These tests were primarily to test whether or not the bosses were running on the new enemy brain or the old enemy file. I also tested the cutscenes' skip(ESC), advance paths(any key), and returning to menu after a run rather than replaying the intro.

#### Your Contribution

I used an LLM to help understand certain game systems and with pseudocode. I then wrote the enemy framework files, the boss .tres files, the brain hookup in enemy.gd and wave_director.gd, the cutscene scripts, and the music and sfx hookup for the title screen and cutscenes respectively.

#### Supporting Evidence

- [enemy_data + attack_data progress](https://github.com/newongshea-wq/foreign_territory/commit/059daaa0d563815a258169a98ee2d66aa8bd7e2c) - First pass of typed Resource data.
- [Downsized for simplicity](https://github.com/newongshea-wq/foreign_territory/commit/502062e) - Collapsing Resource subclasses into one AttackData.
- [EnemyData export groups](https://github.com/newongshea-wq/foreign_territory/blob/9eab6c5e2b9a1cf2f089943038b44021951fd334/foreign-territory/scripts/enemies/data/enemy_data.gd#L6-L53) - Inspector tracked enemy data.
- [EnemyRegistry lookup and fallback](https://github.com/newongshea-wq/foreign_territory/blob/9eab6c5e2b9a1cf2f089943038b44021951fd334/foreign-territory/scripts/enemies/data/enemy_registry.gd#L5-L20) - id to .tres with caching, null means old AI.
- [Brain composed onto EnemyActor](https://github.com/newongshea-wq/foreign_territory/blob/9eab6c5e2b9a1cf2f089943038b44021951fd334/foreign-territory/scripts/actors/enemy.gd#L169-L211) - Data or legacy stats chosen in _ready
- [brain done](https://github.com/newongshea-wq/foreign_territory/commit/cacad902592b96705331295c12fddd13ba665f21) - EnemyBrain state machine landed.
- [executioner](https://github.com/newongshea-wq/foreign_territory/commit/78f1f9ecd05387211b4c4ece00af9b4cb3cd03a6) and [rat king](https://github.com/newongshea-wq/foreign_territory/commit/f54db24f781660236a81b1a4d6b017452d6246df) - Two different bosses from data.
- [intro complete](https://github.com/newongshea-wq/foreign_territory/commit/223f5128724053db4f5685a0ce43b150089bc07e) and [typewriter line](https://github.com/newongshea-wq/foreign_territory/blob/9eab6c5e2b9a1cf2f089943038b44021951fd334/foreign-territory/scripts/ui/intro.gd#L86-L106) - CanvasLayer cutscene using visible_characters and await.
- [Music + Outro](https://github.com/newongshea-wq/foreign_territory/commit/458d199677646b3d60e671e08f082fe76a56563a) - Autoload music player that ignores pause, plus the outro.

---

### Competency Claim: Debugging and Testing - Developed

**GitHub Username:** [lavatoken](https://github.com/lavatoken)

**Relevant Game System(s):** Enemy brain / registry integration, Executioner boss, cutscenes

I am claiming Developed in Debugging and Testing because I diagnosed a failure: Executioner acts like before.

#### Technical Approach

- In debug builds, each boss' name label shows the brain's current state (i.e. "Executioner [Move]").
- EnemyData.validate() lists authoring mistakes(empty id, split settings, pack size min > max)
- The registry treats "no data" as legacy AI, so even on failure, there's a backup

#### Development and Iteration

After connecting the Executioner, it moved exactly like before. My first thought(fortunately) was: "is the new AI even running?" The label had no state tag, so the brain was not running, but path was pointing in the wrong direction thus returning null and the enemy would fallback to the old AI. 

#### Testing and Evaluation

After each fix I reran the boss room and checked the label state cycle. It should be showing MOVE to WINDUP to ATTACK to RECOVER, and that each attack should be damaging the player. Each time it didn't work, I'd go back to the drawing board.

#### Your Contribution

I used an LLM to help debug any annoying errors, then fixed these bugs in our repo.

#### Supporting Evidence

- [executioner](https://github.com/newongshea-wq/foreign_territory/commit/78f1f9ecd05387211b4c4ece00af9b4cb3cd03a6) - Sprite null check indentation fix and first registry path.
- [Executioner typo fix](https://github.com/newongshea-wq/foreign_territory/commit/8e6f706146e0b6c706763820425db4af15ffe8aa) - Registry path corrected to real .tres location.
- [Debug state label](https://github.com/newongshea-wq/foreign_territory/blob/9eab6c5e2b9a1cf2f089943038b44021951fd334/foreign-territory/scripts/actors/enemy.gd#L633-L634) - Exposure
- [EnemyData.validate()](https://github.com/newongshea-wq/foreign_territory/blob/9eab6c5e2b9a1cf2f089943038b44021951fd334/foreign-territory/scripts/enemies/data/enemy_data.gd#L80-L90) - Authoring mistake checks.

---

### Competency Claim: Versioning and Team Development - Developed

**GitHub Username:** [lavatoken](https://github.com/lavatoken)

**Relevant Game System(s):** enemy-ai feature branch, shared enemy.gd /
wave_director.gd / main.gd

#### Claim

I am claiming Developed in Versioning and Team Development because I developed the enemy AI on its own feature branch, regularly merged main into it(informing my teammates) into staying compatbiel with teammates' changes, resolved conflicts in shared files without removing their features, and delivered work through, and also approving other, pull requests.

#### Technical Approach

- Worked on enemy-ai from the start
- Merged origin/main into enemy-ai repeatedly before merging back so conflicts were resolved on my branch and not messing up anybody else
- Used git stash to set aside editor UID churn in main.tscn when switching branches, and updating .gitignore

#### Development and Iteration

The biggest conflict was enemy.gd which my teammates kept changing(sprite scenes, charger/sniper states, pixel shadows, etc) at the same time as my brain wiring. Early on, my function replacements removed teammate code, but I was able to restore it in follow up commits. Later on, I deleted my teammate's frame_change connection which I then caught while debugging the Executioner. I merged my enemy.gd against origin/main function by function before comitting, instead of trusting an auto merger.

#### Testing and Evaluation

After each merge I ran the game in the regular campaign mode. I checked debugger error tabs and confirmed that old enemies still behaved as on main and that boss enemies showed state labels.

#### Your Contribution

I managed the enemy-ai branch, every merge from main into it. I also assisted in another teammate's git conflicts.

#### Supporting Evidence

- [Pull request #8 (enemy-ai → main)](https://github.com/newongshea-wq/foreign_territory/pull/8) / [merge commit](https://github.com/newongshea-wq/foreign_territory/commit/378b2121cd44db7113617854f574e72ea24ca6b5) - Delivering the branch through a PullRequest.
- [Merge origin/main into enemy-ai (Dec 5)](https://github.com/newongshea-wq/foreign_territory/commit/5a54f9c295317318391a9c554587677d9c71b120)
- [Merge origin/main into enemy-ai (Dec 10)](https://github.com/newongshea-wq/foreign_territory/commit/ec19a2c35ad2c031b4cec2ede9fe1eb7e40aae40) 
- [Merge main into enemy-ai](https://github.com/newongshea-wq/foreign_territory/commit/ad928d4d486b81d435f8ead3c0d10fbd32802169) and [merge and _draw_pixel_shadow base](https://github.com/newongshea-wq/foreign_territory/commit/3f38f72b8ce347d2f71861e852e4bf02152a1663) - Fix enemy.gd against teammate shadow and sprite work.
- [Restoring teammate code](https://github.com/newongshea-wq/foreign_territory/commit/6222ed6136a09188e5d251831e4c9d4646ce8a5e) - Sprite block, sniper health, and spawn cap restored after my mistake.

---

### Competency Claim: System Interrelations - Developed

**GitHub Username:** [lavatoken](https://github.com/lavatoken)

**Relevant Game System(s):** Enemy brain ↔ wave director ↔ relic/weapon
systems ↔ player health

#### Claim

I am claiming Developed in System Interrelations because the enemy AI had to work alongside systems owned by my teammates.

#### Technical Approach

- Attack tokens vs horde size handled by the wave director(MAX_ATTACKERS = 3) caps how many can attack at once.
- Token leaks: tokens are released on RECOVER, on death
- Split/summons vs. room clear: Rat King minions are created by the brain not the wave director. Each minion is announced through spawned_minion, yet the room doesn't unlock while rats are still alive.

#### Development and Iteration

Adding packs changed the wave director's calculations: a pack of 3 dogs count as 3 spawns. So I subtracted extras from remaining spawn count and reserve last slow for a boss wave if needed. I also exposed a double spawn timer issue, keeping reset outside of batch loop so they don't fire twice.

#### Testing and Evaluation

I tested room clears with the Rat King(room must stay locked until every enemy is defeated), watched debug labels to confirm that no more than 3 token-using enemies were in an ATTACK state at once(this one was difficult).

#### Your Contribution

I designed and implemented the token system, minion registration, hidden state guards, packs and spawn cap. I used Claude to help design these interactions and generate Pseudocode. I integrated it and adjusted for teammates' changes.

#### Supporting Evidence

- [Token take/release](https://github.com/newongshea-wq/foreign_territory/blob/9eab6c5e2b9a1cf2f089943038b44021951fd334/foreign-territory/scripts/enemies/enemy_brain.gd#L358-L372) - Shared attacker cap.
- [Token released on death](https://github.com/newongshea-wq/foreign_territory/blob/9eab6c5e2b9a1cf2f089943038b44021951fd334/foreign-territory/scripts/actors/enemy.gd#L777-L778) and [reset per room](https://github.com/newongshea-wq/foreign_territory/blob/9eab6c5e2b9a1cf2f089943038b44021951fd334/foreign-territory/scripts/systems/wave_director.gd#L133) - Preventing token leaks.
- [Minions emitted via signal](https://github.com/newongshea-wq/foreign_territory/blob/9eab6c5e2b9a1cf2f089943038b44021951fd334/foreign-territory/scripts/enemies/enemy_brain.gd#L385-L401) and [registered by the director](https://github.com/newongshea-wq/foreign_territory/blob/9eab6c5e2b9a1cf2f089943038b44021951fd334/foreign-territory/scripts/systems/wave_director.gd#L199-L202) - Room clear correctness.
- [Split thresholds](https://github.com/newongshea-wq/foreign_territory/blob/9eab6c5e2b9a1cf2f089943038b44021951fd334/foreign-territory/scripts/enemies/enemy_brain.gd#L427-L433) - Rat King 66%/33% swarms.
- [Hidden guard in take_damage](https://github.com/newongshea-wq/foreign_territory/blob/9eab6c5e2b9a1cf2f089943038b44021951fd334/foreign-territory/scripts/actors/enemy.gd#L684-L685) - Relics vs. burrowed enemies.
- [Separation](https://github.com/newongshea-wq/foreign_territory/blob/9eab6c5e2b9a1cf2f089943038b44021951fd334/foreign-territory/scripts/enemies/enemy_brain.gd#L266-L282) - Soft push between enemies.
- [Spawn with packs](https://github.com/newongshea-wq/foreign_territory/blob/9eab6c5e2b9a1cf2f089943038b44021951fd334/foreign-territory/scripts/systems/wave_director.gd#L161-L196) - Registry lookup, pack math, boss slot reserved.