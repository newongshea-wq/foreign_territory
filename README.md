# Foreign Territory 

**A 2D top-down sci-fi survival roguelite** · Godot · GDScript  
**Development status:** Gameplay prototype / work in progress

## Summary

Foreign Territory follows an alien who crash-lands in an unfamiliar world and must recover the parts needed to repair their ship and escape. Starting at a suburban crash site, the player travels through increasingly hostile environments, facing local wildlife, humans, automated defenses, and experimental technology.

With limited equipment and no easy way home, the player must survive by salvaging materials, adapting to the environment, and integrating new technology into their arsenal. The game combines automatic combat and randomized roguelite upgrades with a more thematic, skill-tree-inspired progression system. Each run gives the player opportunities to develop a different build, specialize in certain abilities, or combine multiple archetypes.

## Project Resources
 
- [Web-playable version of our game](https://midnightnixs.itch.io/foreign-territory)
- [Trailer](https://youtube.com/)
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
- [Changes to enemies, skills UI, and projectiles](https://github.com/newongshea-wq/foreign_territory/commit/d4aa4f964066befd9e02bd00c2eab608ec87ab39) - Update enemy animations and attack mechanics
 