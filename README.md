# Foreign Territory 

**A 2D top-down sci-fi survival roguelite** · Godot · GDScript  
**Development status:** Gameplay prototype / work in progress

## Summary

Foreign Territory follows an alien who crash-lands in an unfamiliar world and must recover the parts needed to repair their ship and escape. Starting at a suburban crash site, the player travels through increasingly hostile environments, facing local wildlife, humans, automated defenses, and experimental technology.

With limited equipment and no easy way home, the player must survive by salvaging materials, adapting to the environment, and integrating new technology into their arsenal. The game combines automatic combat and randomized roguelite upgrades with a more thematic, skill-tree-inspired progression system. Each run gives the player opportunities to develop a different build, specialize in certain abilities, or combine multiple archetypes.

## Project Resources
 
- [Web-playable version of our game](https://midnightnixs.itch.io/foreign-territory)
- [Trailer](https://www.youtube.com/watch?v=vVIDZzZ7h5w)
- [Press Kit](https://app.notion.com/p/ForeignTerritory-Press-Kit-56c8032671b48287910301d916588ce9?source=copy_link)
- [Proposal](https://docs.google.com/document/d/1zNerCjyT2BCe7K0iUATEweij3GEUXgYMAHrn7VlxhLo/edit?usp=sharing)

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
 
**GitHub Username:** [paulnguyendesigns](https://github.com/paulnguyendesigns)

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
 
**GitHub Username:** [paulnguyendesigns](https://github.com/paulnguyendesigns)

**Relevant Game System(s):** HUD, level design, UI, room exits
 
#### Claim

I am claiming Mastery in Interaction Design for making significant adjustments to the HUD and UI, laying out the structure for 'level.template.tscn' and room scenes, and adjusting room exits to enhance the user experience. I also made sure that the pixel art and text stayed consistent for various screen sizes.
 
#### Technical Approach

##### HUD Changes

Health was previously shown as a bar, but now it is shown as hearts that fill in quarter steps. This way, the health status can be noticeable without reading [LINK: game_hub.gd](foreign-territory/scripts/ui/game_hud.gd). The XP and dash cooldown still uses bars, but they have short labels next to them so players are aware of the information that is laid out in front of them.

<img width="703" height="413" alt="Screenshot 2026-12-11 at 12 14 02 PM" src="https://github.com/user-attachments/assets/e60ea2b9-74e9-4f4e-b69d-af9ae4a15690" />

<img width="703" height="394" alt="Screenshot 2026-12-11 at 12 14 22 PM" src="https://github.com/user-attachments/assets/26d4b60e-3f1d-4b1d-b2c0-14adcac69666" />


##### UI Changes

The game has been visually improved to implement the assets from **Ninja Adventure - Asset Pack**, which includes the UI, skill icons, and enemy drops. Each reward card includes a skill icon from 'skill_icons.png', which splits the sprite sheet into squares and can be retrieved as a pair value. The UI assets include the theme and font, which is placed in 'main_theme.tres' and 'ui_font.tres'. These resource files are applied to the whole game, and I've adjusted specific texts and frames many times to make the game more visually pleasing.

<img width="613" height="342" alt="Screenshot 2026-12-11 at 12 10 10 PM" src="https://github.com/user-attachments/assets/cc317fc8-fd01-4b50-85fb-ed4b85bbcd8a" /> 

<img width="613" height="351" alt="Screenshot 2026-12-11 at 12 13 06 PM" src="https://github.com/user-attachments/assets/0cf60f37-b7e3-4dc3-b0af-b229bae8d654" />

<img width="420" height="416" alt="Screenshot 2026-12-11 at 12 14 36 PM" src="https://github.com/user-attachments/assets/e99e8c39-3939-4ff7-a47c-bbf8902d38e8" />

<img width="613" height="416" alt="Screenshot 2026-12-11 at 12 14 55 PM" src="https://github.com/user-attachments/assets/46910679-fc20-472a-adbc-6b0676a9d72b" />

<img width="1192" height="495" alt="Screenshot 2026-12-11 at 12 39 06 PM" src="https://github.com/user-attachments/assets/ec09cd53-4c05-4eb1-a5d4-28fc808df05a" />

I've also added major changes to 'level_template.tscn', which includes the use of inherited scenes and guides to create the levels. The entire map is built in 'level_template.tscn', and each room inherits from this scene tree so that the background and details look the same. In every room, the 'BoundsGuide', 'ExitGuide', and 'PlayerSpawn' nodes shift according to the position of the room in the map. The room exits also use an animated portal with a closed, red state to indicate the room's clear status. After leaving the room, the gates close to lock the player within the next room.

Additionally, the UI, HUD, and menus use ZOOMS and font sizes in multiple of 9 to make the pixels more clear. The font is also given a black border to make some of the text easier to read.

#### Development and Iteration

Adjusting the HUD and UI took a lot of trial and error to create a visually pleasing game. Similarly to web development, a lot of adjustments have to be made to get the right frames, palettes, and font sizes to avoid creating a messy screen. In particular, the hearts and reward icons took a lot of time to implement, as they had unique sprite sheets that needed to be implemented in a specific way.

Decorating the room exits also took some time because I wanted to implement different portal colors to indicate whether a room was cleared. I would have loved to design different room exits for each room, but under the time constraints of the final project, I chose the portals because they looked visually appealing.

#### Testing and Evaluation

I verified each visual design implementation by playing the game and putting myself in the shoes of a new player. I made sure that I could see the HUD during gameplay, that the skills icons match the actual upgrade/augmentation, and that the room exit states can be easily understood. I also asked my other teammates to play the game without telling them about the changes to see if their gameplay experience actually improved.
 
#### Your Contribution

I integrated all of the HUD, UI, portal, drops, icons, and tile art into the game. I also build the first 'level_template.tscn' and floor 1 rooms, and integrated them into 'main.tscn'. Most of the UI and art assets came from free resources listed in the asset credits, but I created the checkerboard tileset and brick wall pattern.

Our Gameplay Systems Programmer set up the UI and 'level_template.tscn' placeholders, but I eventually replaced them with assets.

I used Claude to help find where specific UI elements and to ask how to use .tres files. I also asked it to create a rough implementation for the health hearts, given the asset that I used.
 
#### Supporting Evidence
 
- [Implemented 3 rooms + UI assets](https://github.com/newongshea-wq/foreign_territory/commit/5cf2593ee8934488b3d690cbf0a7a07878a2f1a4) - Details the implementation of the rooms and main UI assets
- [UI Zoom](https://github.com/newongshea-wq/foreign_territory/commit/3a6019a36380adfbb71249c15b18fd5fa2d05a09) - Shows the addition of ZOOMS for UI
- [Changes to enemies, skills UI, and projectiles](https://github.com/newongshea-wq/foreign_territory/commit/d4aa4f964066befd9e02bd00c2eab608ec87ab39) - Integration of skill icons for upgrades/augmentations

### Competency Claim: Evaluation and Iteration - Mastered
 
**GitHub Username:** [paulnguyendesigns](https://github.com/paulnguyendesigns)

**Relevant Game System(s):** Enemy animations, attack telegraphs
 
#### Claim

I am claiming Mastery in Evaluation and Iteration for playtesting enemy animations and interactions. I made many small tweaks that affected animations and attacks to make the gameplay smoother and fairer for the player.
 
#### Technical Approach

To improve the quality of the game, I would often run through the game campaign and list out small details that affected the player gameplay. For example:
- Players could not see when the Charger would start charging towards the player.
- The Executioner's axes were delayed in comparison to the attack animation.
- Enemy attacks kept getting cancelled because of animation cutoffs.

To improve these bugs, I considered adjusting the animations so that the enemies would act relative to their attack mechanics. This also meant that I would need to change parts of the code in 'enemy.gd' to fit the animations better.
 
#### Development and Iteration

During the first few runs with sprites and animations, the hurt animation played every time an enemy was hit. For some enemies, the hurt animation would cancel their attack animation, which was visible with the Executioner, Mages, and ArchMage. To combat this problem, I adjusted the animation for the Executioner to remove the axe during their last few frames and start the animation earlier, and added cooldowns so that the hurt animation won't continuously activate during gameplay. This also improved the visual presentation of the attack mechanics because you can see the enemy without their animations interfering with each other.

I added a new feature to the charger, which is a 'prepare' animation before charging. This  allows the player to finally react to the charger and dodge its attacks on time. I created the 'prepare' animation by using the first two frames in one of their attacks, which makes them look like they are about to jump and charge towards the player.
 
#### Testing and Evaluation
 
 I checked the new implementations by replaying the same situation during battle, where the player is attacking the ranged mobs while they are throwing projectiles. The hurt animation still plays every 2 seconds, but it no longer affects the attack animation and throwing projectiles. The Executioner, Mage, and ArchMage can now freely attack without being interrupted. The Executioner also throws the axe in time relative to its animation.

 The charge also has a clear warning now because of the 'prepare' animation. I was able to dodge the charges in time instead of getting hit and losing a lot of damage. Some of my friends also playtested the charger, and they also like the new feature because they can finally dodge the chargers as well.

#### Your Contribution

 I integrated the enemy sprites and animations that are included in the asset credits section of the README.md file, including the Charger's 'prepare' animation (which comes from one of their attacks), and the new attack animation for the Executioner.

 The original enemy AI in 'enemy.gd' was written by our AI and Behavior Designer.

 I used Claude to help find the files responsible for these issues and draft the pseudocode for the changes. I was then able to implement these changes in the correct files.

#### Supporting Evidence
 
- [Link] - Description of what this demonstrates.

### Competency Claim: Engine Usage - Mastered
 
**GitHub Username:** [paulnguyendesigns](https://github.com/paulnguyendesigns)

**Relevant Game System(s):** Tilemaps, TimeMapLayer nodes, Tile collisions, Inherited level Scenes
 
#### Claim

I am claiming Mastery in Engine Usage for developing the game's levels for 'level_template.tscn' with Godot's TileMapLayer nodes, TileSet resources, and inherited scenes for each room. The tilemaps are organized into separate tile layers and built with collision so that players and enemies don't fall out of the room. I also used inherited scenes to create consistent rooms with the level template.
 
#### Technical Approach

Similarly to drawing, I wanted to create a tilemap where I can paint layers that start from the background to the details of the map. I split the tiles into seperate TileMapLayer nodes in 'level_template.tscn', which included Ground, Grass, Details, Fence, Buildings, and Level_Objects. Each layer has its own tiles and stacks on top of each other, so I can select and drag specific objects without it overlapping.
 
#### Development and Iteration

Initially, I thought that each room needed to be built seperately because of how the rooms were built by our Gameplay Systems Programmer. However, I realized that the Level Designer and I would have to redraw the entire map for every room, and it would be difficult to sync the same map designs. Using inherited scenes worked like a charm because we only needed to create one map and build off from it.

There were also problems that occurred when some rooms would stop updating when I changed 'level_template.tscn', but this was quickly fixed by closing Godot once in a while to update all the room scenes.
 
#### Testing and Evaluation

I tested the tile layers and collision by entering the game and walking to every side and corner to make sure that the collisions were working well and that every room has the same level of detail.

I also made sure that the inherited scenes worked by making changes in 'level_template.tscn' and checking if the changes showed up in other rooms.
 
#### Your Contribution

I manually set up the TileMapLayer nodes, the TileSet and physics collision layer, the level template, and the tilemap asset to build the map.

The original 'level.gd' and room code were written by our Gameplay Systems Programmer.

I used Claude to help explain how inherited scenes work in Godot and to help with rooms that stopped syncing. 
 
#### Supporting Evidence
- [Implemented 3 rooms + UI assets](https://github.com/newongshea-wq/foreign_territory/commit/5cf2593ee8934488b3d690cbf0a7a07878a2f1a4) - First version of the level template and floor 1 rooms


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

## Leonardo Redivo
 
### Main Role - Level and World Designer

As a Level and World Designer, I created the rooms and levels used throughout the game. My position also entailed working closely with our Technical Artist, Paul, to create assets to be used in the levels.
 
### Sub-Role - Player Onboarding and Tutorial Design

I helped create messages to guide the player with controls and gameplay systems and design the HUD interface which the player interacts with.
 
### Contributions outside of roles

Outside of my role, I helped on the creation and implementation of assets for player and enemy projectiles. I, along with the entire team, also contributed to the design of the HUD and the player menu.
 
### Joint contributions

I worked alongside Paul Nguyen, our technical artist, on the creation and iteration of level scenes and assets for world design.

I worked alongside Kevin Jia, our AI and Behavior designer, on tutorial and world narrative design, as well as HUD and player menu.

 
### Competency Claim: Versioning and Team Development - Developed
 
**GitHub Username:** [leoredivo](https://github.com/leoredivo)
**Relevant Game System(s):** Git, Communication, Versioning

#### Claim

I am claiming Developed on Versioning and Team Development as I worked with git throughout the entire length of the project to synchronize and coordinate progress and changes with my teammates. I have created a separate branched 'level-design' and have both merged changes to and from it to update the project and keep the version I was working on up to date. 

#### Technical Approach

Since my work was mostly aesthetic, it didn't directly conflict with the rest of the game, of which my teammates were working on, so most of my work was done in a branch that was isolated from other changes. Then, once my changes were ready to be shared with my teammates, I would push them to the branch, update the branch to the latest version of the game, and merge it with the main branch.

#### Development and Iteration

Over the course of the project, I utilized git to share my work and receive feedback from my teammates on the scenes for the level design. I used git as a tool to help the iterative process of creating scenes for the rooms in the levels.

#### Testing and Evaluation

I attempted to only commit and push changes that had already been tested, or resolved conflicts, however, there were times where changes had unexpected behavior. Two examples are when I pushed a conflict I thought was resolved and when I had to add collision to one of the assets of a level. In both cases, I had to push a commit to fix the issues.
 
#### Your Contribution

I have extensive experience with git and GitHub throughout both my Undergrad and Graduate School, therefore I was able to utilize the tool without any assistance from team members.

#### Supporting Evidence
 
- [First Commit](https://github.com/newongshea-wq/foreign_territory/commit/729ff249f489aa22557e82ec4193ac548fc6e492) - The first level I designed and showed my groupmates. Note, the commit was done much after I received feedback, since the level was originally shared in a discord call instead of via git
- [Fixing Conflict Error](https://github.com/newongshea-wq/foreign_territory/commit/c76e7b964d7248dd4ea6626a69710d649eb2ea7f) - The previous commit had conflicts that were poorly resolved, so in this commit I fixed the conflict errors.
- [Merge](https://github.com/newongshea-wq/foreign_territory/commit/15daecfed077674fdf45bcb0db7c868c6ce5727a) - Merging main into my branch to update my stale local repository.

### Competency Claim: Interaction Design - Mastered
 
**GitHub Username:** [leoredivo](https://github.com/leoredivo)

**Relevant Game System(s):** Level Design, Attack Animation
 
#### Claim

I claim Mastery on Interaction Design based on my work on designing scenes for the levels, as well as my small contribution to tutorial design and projectile animation. The levels are how we set up the environment and world building for the game, and one of the ways to show the player's progress through the narrative. I am claiming to be able to create pixel-art assets and to be able to build a scene with said assets to create a game level. I am also claiming to have mastery over Godot's scene building tools and over LibreSprite's asset creation tools.
 
#### Technical Approach

 To create each scene, which was what each room that the game took place in was, we decided to create one scene as a template, where all room scenes inherit that template, and create all rooms in a level in that template. This way, there is continuity between rooms and it makes it simple to edit rooms, since one edit in this template affects all rooms automatically. 
#### Development and Iteration

First we needed a base prototype from which to start designing the level and the other aesthetic decisions from. Before we even started on working on the level, my group had a meeting where we discussed the theme of each level and where each level would take place. Originally, we decided to go with a suburban first level, where our protagonist would be placed in a city's suburbs. However, our technical artist was in charge of creating the assets for this level. To parallelize this process, I proceeded to use AI to generate place holder assets and created a scene that would be where one room of the level would take place.

After this was created, I showed my progress in another meeting with my groupmates. We came to a decision that while the scene was a good proof of concept, it needed to contain more empty space for the player model to move in. At this point, Paul had generated the assets, therefore I could take advantage of that and create a scene with the new assets. After creating the new scene and meeting with Paul, we agreed that the scene I had created wasn't utilizing the checkerboard style grass as Paul had originally envisioned. To prevent this from happening again, we traded tasks for a brief period of time. This is when I became in charge of setting projectile and impact assets for the enemies and the player.

The process of setting these projectiles was fairly simple, it only required small code changes to the foreign-territory/scripts/actors/enemy.gd and foreign-territory/scripts/actors/projectile.gd files, and picking a projectile and impact asset from the Pixel Projectiles assets. Once Paul finished implementing level 1, I was able to draw on it to create levels 2 and 3. During this period I also learned how to create assets in LibreSprite to use for the second level rooms. One issue we faced with these rooms was that the collision was not originally set for the walls in the room, allowing the player and enemies to phase through it. Once the collision was set, another problem appeared where enemies would get stuck in the corners of the room. To fix this issue, I chose to remove some of the elements in the scene that were causing the enemies to get stuck.
#### Testing and Evaluation

Most of the testing for the scenes was done in-game rather then in debug mode, since I needed to test for any shortcomings like phasing, whether or not the player was able to see where the tiles ended, and how the level looked with the respective zoom level. At first, we needed to test a lot of different iterations of the same room with different scales since the Zoom changed based on the assets, however, it also affected the room scene. 

#### Your Contribution

I created and designed the prototype levels and all of the rooms for levels 2 and 3. I received help from Paul for implementing level 1 and teaching me how to use LibreSprite. I used generative AI as a tutorial tool to teach me how to use the Godot Scene editor.
#### Supporting Evidence
 
-  [First Commit](https://github.com/newongshea-wq/foreign_territory/commit/729ff249f489aa22557e82ec4193ac548fc6e492) - The first level I designed and showed my groupmates. Note, the commit was done much after I received feedback, since the level was originally shared in a discord call instead of via git
- [Prototype Scene](https://github.com/newongshea-wq/foreign_territory/commit/f132165fd7d9f6483657264a2d437dddadbc1697) - The first room designed with the assets designed by Paul
- [Projectiles](https://github.com/newongshea-wq/foreign_territory/commit/f66a2dbe65f77aa3dd43ec841c594bac1619166f) - Adding projectiles for first level.
- [New Levels](https://github.com/newongshea-wq/foreign_territory/commit/465a8ceb8ef8c48bfe65d2a8bba0d4d0cb9272b6) - My work for levels 2 and 3 including new assets.
- [Fixing Collisions](https://github.com/newongshea-wq/foreign_territory/commit/76ca132f0731ce26c54ae8ea8d8b9ca1736bca66) - Removing elements from the scene to prevent enemies from getting stuck



### Competency Claim: Evaluation and Iteration - Developed
 
**GitHub Username:** [leoredivo](https://github.com/leoredivo)

**Relevant Game System(s):** Tutorial Design, User Interface
 
#### Claim

I claim Developed on Evaluation and Iteration based on my work on the tutorial messages. The tutorial messages are how the game teaches the player its controls and mechanics while they play, instead of in a separate tutorial level. When I built the first version, my teammates had already added some instructions to the HUD. So, my goal was to either make those instructions more visible or add information that had yet to be added. To do that I took an iterative process where I built different versions and played the game to see how the messages actually behaved, and changed the system to fix them. I was also responsible for gathering feedback during the game festival event on Monday, so I was able to observe player onboarding and what each player struggled with. I am claiming to be able observe and evaluate the information the game is providing a player and change that process so that it is clearer.
 
#### Technical Approach

The tutorial system lives in the HUD. Any part of the game can ask for a message by calling [`show_tutorial()`](https://github.com/newongshea-wq/foreign_territory/blob/main/foreign-territory/scripts/ui/game_hud.gd#L282-L290) with an id, the text, and an optional input action. Messages go into a queue and are shown one at a time for 7 seconds each by [`_show_next_tutorial()`](https://github.com/newongshea-wq/foreign_territory/blob/main/foreign-territory/scripts/ui/game_hud.gd#L294-L303). Messages, so far, appear in three different scenarios: when a player reaches certain rooms, like controls in the starting room; when certain events happen, like when ship parts are dropped; and when certain enemies appear, like bosses. I also made a [`TutorialTrigger`](https://github.com/newongshea-wq/foreign_territory/blob/main/foreign-territory/scripts/world/tutorial_trigger.gd) area that can be placed directly in a room scene in the editor. It shows its message when the player walks into it, which is how the welcome message in [level0](https://github.com/newongshea-wq/foreign_territory/blob/main/foreign-territory/scenes/world_environment/level0.tscn) works.

#### Development and Iteration

My first iteration of the tutorial had four separate messages in the starting room: one for moving, one for dashing, one for switching aim, and one for using the doors. When I played through the game to test it, I noticed three problems. The first problem was that the messages were showing up in the wrong room. Four messages at 7 seconds each meant almost 30 seconds of text. In a normal playthrough, a player would be well into the second room before the all the messages would finish appearing. To fix this I combined these messages into one single message, so the player can receive all of the information quickly. The second problem was that messages were easy to miss since the message box was at the top of the screen. To fix this, I repositioned the box lower so that it is better located for the player. The third problem was that once a player understood a message, it still stayed on screen for its full time, covering part of the game. To fix this, once the player pressed the button the message was about, the message would go away. 
#### Testing and Evaluation

Most of the testing was done by playing the game from the start of a run, the same way a new player would. I checked that each message appeared in the right room and that it was visible while I was focused on combat. I also checked that it disappeared at the right time. I used the debug key to reset the messages between runs, and the team's debug keys for advancing waves to quickly reach bosses and later rooms to check those messages. I also tested some edge cases like opening a menu while a message was showing, triggering the same message twice, and leaving a room in the middle of a message. One shortcoming is that the message text is written by hand. If the controls were ever changed, the text would need to be updated manually. 

#### Your Contribution

I designed and implemented the tutorial message system, including the message box in the HUD, the message queue, saving which messages were seen, the `TutorialTrigger` area, and the messages themselves. The HUD, save system and enemy code that I added the messages to were written by my groupmates. I used generative AI to help me write the code for the tutorial system, and then tested and revised it myself based on how it played.
#### Supporting Evidence
 
-  [Tutorial Commit](https://github.com/newongshea-wq/foreign_territory/commit/44d0bd4fb08e3fbdf3c59d04bee91d1c9591da0d) - All of the changes to create the tutorial system.

## Xunye Nian
 https://github.com/newongshea-wq/foreign_territory.git The branch I worked on is game_sound_procedural_content-design, I uploaded with sound implementation, hard mode, new shooting algorithm, new enemy type, and enemy behavior modifiaction, later new boss ability design, more sounds. 
### Procedural Content Designer
    My main responsibility was developing enemy spawning systems, enemy behaviors, difficulty progression, and boss mechanics. I focused on increasing gameplay variety and creating challenging combat encounters through different enemy types and difficulty-dependent behaviors.
### Audio Programmer
    My secondary responsibility was implementing the game's audio system, including sound effects for player and enemy abilities, background music, and automatic music transitions between the main menu, regular combat, and boss encounters.
### Contributions outside of roles.
    I implemented the testing mode that allowed us to test out the functionality of the enemies.
### Enemy Behaviors and Enemy type. 
    I adjusted the enemy spawn algorithm, implemented 2 additional enemy that spawns later in the game


### Competency Claim: [Enemy AI, predictive shooting, difficult system, testing mode, sound implementation]

**GitHub Username:xynian-bot**   
 https://github.com/newongshea-wq/foreign_territory.git
**Relevant Game System(s):Enemy AI, Predictive Shooting, dashing enemies, enemy skill design, Difficulty System**  

#### Claim
I am claiming partial competency in Artificial Intelligence through my development of enemy decision-making systems, predictive shooting, and state-based enemy behaviors in Foreign Territory.

I designed and implemented two additional enemy types, the Hound(may have name change)-that dashes toward the player when they are in range, forcing the player to pay more attention to potential quick damage, and the Hunter(may have name change)-a extra long ranged sniping enemy that deals massive damage and have high precision, and expanded the behaviors of existing enemies to create more challenging and diverse combat encounters. 

I also designed some abilities for the bosses, but some didn't make it in to the final version. 

I also Claim competency in sound implementation, I simply downloaded sounds from the internet and added to the game. 
#### Technical Approach


Initially, enemies primarily followed the player or fired projectiles directly toward the player's current position. This made enemy attacks relatively predictable and allowed players to avoid projectiles by continuously moving in circles. 

To address this problem, I implemented predictive shooting using the player's current velocity, distance from the enemy, and projectile speed to estimate the player's future position. This is implemented in the hard mode so player can both experience the difference in enemy AI. 

The estimated projectile travel time is calculated by dividing the distance between the enemy and the player by the projectile speed. The player's velocity is then multiplied by this travel time and a prediction-strength parameter to estimate the target position.

I used different prediction strengths for normal, elite, and boss enemies to provide different levels of accuracy. I also limited the prediction time to prevent excessive prediction at long distances.

Enemy AI: 
For the Hound(dasher) and Hunter(Arc Mage), I used finite state machines to organize their behaviors:

The dasher approaches the player, prepares its attack, charges toward the player, and enters a recovery period, we once have a problem where the dasher would go out the map, but that was an easy fix by limiting the dasher inside the map and forcing it to move along the wall when dash into it. Hard mode would have a faster dash speed and lesser dash reload time

The Arc Mage approaches its attack range, aims at the player, fires a high-speed projectile, and recovers before attacking again. they would aim at the player for a brief moment from a further distance and lauch a high speed projectile dealing massive damage

Separating these behaviors into states allowed me to control attack timing, movement, and transitions independently.

Difficulty and Game Settings:

I also implemented difficulty-dependent behavior through the game's difficulty system, allowing Hard Mode enemies to have faster attacks, shorter preparation periods, and higher projectile speeds without requiring separate enemy classes.

Relevant code:
For the predictive attacks I have in enemy.gd, we have made multiple edits so I cant guarantee it would stay in the exact location, but the code is this
var predicted_position: Vector2 = (
    player.global_position
    + player_velocity * travel_time * prediction_strength
)
and it would take effect in the hard mode
if bool(GameData.setting("predict", GameData.is_hard_mode())):
    _fire_projectile(_get_predictive_direction(bullet_speed), bullet_speed)

Predictive Shooting, enemy.gd, line 275-394, focusing on claculating the potential location of the player in the next few second by the players speed and position. And fire a projectile that will meet the player if they stayed in the same movement style.  

For the Charger, it is located in enemy.gd, the code ranges from 127-140, which is chargers speed, preparation time, hitbox, and cooldown. and on line 341-505, they are responsible for the chargers Ai, direction, charge execution, preventing going out the map, player hit, and animation. But I think the animation is implemented by our art designer. 

For the ArcMage, the code ranges from 143-153, 346-347, and 512-584. 143-153 is responsible for the aiming time, travel speed, and the cooldown of the projectile, it can be modified, 

Enemy Spawning
I only build on top of this one, someone already has a enemy spawning system so I simply edited to be more reasonable difficulty, ofcourse the easy mode and hard mode have a slightly different spawning ratio. 

For the sound part, I looked up some sites on google that offers free soundtracks to download, I simple searched the ones I could use and implemented in the game, for example the shooting sound would trigger whenever player shoots, and misic would play when player is at certain part of the game eg.main menu, or start game. 

The sound tracks, either MP5 or WAV, it would need to be in a specific folder under audio files. I named it a specific name so the program can find it and run it. In Audio_manager.gd is where I implement the general code for the game, for example main menu music and in game background musics. For the sound effects, I simply implemented whenever that action is performed. 

#### Development and Iteration

We started of with only 1 mode, which is easy mode, only 2 type of common enemy, the ranged and melee, as time progresses we wanted to add more content into the game by adding 2 addition type of enemy that would make things difficult, which is dasher ther that would charge at the player at high speed dealing damage, and arcmage, sniper at the initial implementation, that would aim at the player before making a high speed projectile attack. And still it is too easy to beat, so I added a predictive shooting algorithm that forces the player to constantly make changes to their movement instead of just running in circles, and also increasing the stats of the enemy, this would become the hard mode.


I encountered a problem where the dasher would go outside the map when the player is near the wall when it made the dash, its a interesting bug because all other characters cannot go beyond the map border, charger can and it can simply walk back into the map. Its a simple solution, I just added a algorithm where the dasher would continuously moving along side the wall until the dashing duration expires. 

Other problems include background music not playing correctly, so I would have to look through the files and find the code that causes the problem and make a simple adjustment to have it play correctly. 

#### Testing and Evaluation

I know the implementation works when the game runs and the things I implemented appeared in the game. Considering my main role is content design and sound implementation, It worked reasonbly smooth.

For testing I also added a mode in the game where we can pick a certain mob from a level and spawin it in a room, this we we don't have to spend time beating the game until reaching certain level to see if the changes we made take effect. 

I confirmed that both new enemy types could spawn successfully. The testing mode also provides a controlled environment for evaluating the charger's charging behavior, the ArcMage's aiming behavior, and differences between difficulty modes.

One limitation of my predictive shooting implementation is that it assumes the player's current velocity remains approximately constant. Sudden changes in movement direction can therefore cause enemies to miss their predicted targets. This is what I actually wanted, to force the player constantly changing movement to dodge the projectiles, thats the biggest difference between easy and hard mode

Another Problem is where my laptop would experience a huge lagg as I progress in game, but that is the early stage of the game where the room is overwhelmed with mobs, I haven't had that problem in our latest version. 

### Your Contribution

My contribution focused on designing enemy behaviors, determining attack patterns, configuring difficulty-dependent parameters, integrating the behaviors with existing enemy systems, and testing gameplay.

I used existing Godot functionality, including CharacterBody2D, Vector2 calculations, collision detection, and physics processing.

I also used ChatGPT as a programming assistant for pseudo codes and debugging. My responsibilities included changing the enemy behavior, implementing new enemies, sound implementation, and  integrating the changes.

#### Supporting Evidence

In the github repository, under the branch game_sound_procedural_content-design is where I upload the files I changed. in the first upload I implemented 2 new enemies, a new shooting algorithm, and a hard mode with stronger enemies. On the second upload, I implemented some sounds for the game, a testing mode to test the mobs, some skill sets for the bosses, some made it into the final version. The Third upload I implemented more sounds.
