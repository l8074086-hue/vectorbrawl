package main
import rl "vendor:raylib"
import "core:fmt"

WINDOW_W :: 1920
WINDOW_H :: 1080

TITLE_FONT_SIZE :: 100
MENU_ITEM_FONT_SIZE :: 60
MENU_ITEM_GAP :: 60

main :: proc() {
	rl.InitWindow(WINDOW_W, WINDOW_H, "Main")
	rl.SetTargetFPS(120)
	state: gameState = .MAIN_MENU
	selectedItem : int = 0

	menuItems : [4]cstring = {
    "Start",
    "Training",
    "Settings",
    "Quit",
	}

	menuActions : [4]menuChoices = {
    .START,
    .TRAINING,
    .SETTINGS,
    .QUIT,
	}

	mapW: f32 = 600
	mapH: f32 = 40
	mapX: f32 = WINDOW_W / 2 - mapW / 2
	mapY: f32 = 640
	mapPosition : rl.Vector2 = {mapX, mapY}
	mapSize: rl.Vector2 = {mapW, mapH}
    gameMap: baseMap = {{mapPosition, mapSize, rl.GRAY, false, {0,0}, {0,0}}}
	player1: character = {
	    LEFT_SPAWN_POSITION, // pos
		{50, 80}, // size
		{0,0}, // input dir
		{0,0}, // vel
		200, // speed
		true, // grounded
		rl.RED // color
	}
	player2: character = {RIGHT_SPAWN_POSITION,
		{50, 80},
		{0,0},
		{0,0},
		200,
		true,
		rl.BLUE,
	}

	for !rl.WindowShouldClose() {
		dT := rl.GetFrameTime()
		#partial switch state {
		    case .MAIN_MENU:
			    if rl.IsKeyPressed(rl.KeyboardKey.S) && selectedItem < len(menuItems) - 1 { selectedItem += 1}
			    if rl.IsKeyPressed(rl.KeyboardKey.W) && selectedItem > 0 { selectedItem -= 1}
				if rl.IsKeyPressed(rl.KeyboardKey.ENTER) {
					switch menuActions[selectedItem] {
					    case .START:
							state = .PLAYING
						case .TRAINING:
							state = .TRAINING
						case .SETTINGS:
							state = .SETTINGS_MENU
						case .QUIT:
			                rl.CloseWindow()
					}
				}
			case .PLAYING:
				player1.input_direction.x = 0
				if rl.IsKeyDown(rl.KeyboardKey.A) {player1.input_direction.x = -1.0}
				if rl.IsKeyDown(rl.KeyboardKey.D) {player1.input_direction.x = 1.0}
				if rl.IsKeyPressed(rl.KeyboardKey.W) && player1.grounded {
					player1.velocity.y = -JUMP_SPEED
					player1.grounded = false
				}
				player1.velocity.x = player1.input_direction.x * player1.speed
				platform_top := gameMap.mainPlatform.pos.y
				player1_previous_bottom := player1.pos.y + player1.size.y
				player1 = updatePlayerPos(player1, dT)
				player1_bottom := player1.pos.y + player1.size.y
				player1_horizontal_ok: bool
				if player1.pos.x <= gameMap.mainPlatform.pos.x + gameMap.mainPlatform.size.x && player1.pos.x + player1.size.x >= gameMap.mainPlatform.pos.x {player1_horizontal_ok = true}
				if player1_horizontal_ok == false {player1.grounded = false}
				if player1.velocity.y >= 0 && player1_previous_bottom <= platform_top && platform_top <= player1_bottom && player1_horizontal_ok == true {
					player1.grounded = true
					player1.velocity.y = 0
					player1.pos.y = platform_top - player1.size.y
				}
		}

		rl.BeginDrawing()
		#partial switch state {
			case .MAIN_MENU: draw_menus(menuItems, selectedItem)
			case .PLAYING:
				rl.ClearBackground(rl.SKYBLUE)
				rl.DrawRectangleV(gameMap.mainPlatform.pos, gameMap.mainPlatform.size, gameMap.mainPlatform.color)
				rl.DrawRectangleV(player1.pos, player1.size, player1.color)
				rl.DrawRectangleV(player2.pos, player2.size, player2.color)

		    case .TRAINING:
				rl.ClearBackground(rl.BLACK)
			    draw_text_center_x(
			        "TRAINING",
			        350,
			        TITLE_FONT_SIZE,
			        rl.WHITE,
				)
		}

		rl.EndDrawing()
	}
}
