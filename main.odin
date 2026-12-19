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
	menu_items : [4]cstring = {"Start", "Training","Settings", "Quit"}
	state: gameState = .MAIN_MENU
	selected_item : int = 0
	for !rl.WindowShouldClose() {
		#partial switch state {
		    case .MAIN_MENU:
			    if rl.IsKeyPressed(rl.KeyboardKey.S) && selected_item < len(menu_items) - 1 { selected_item += 1}
			    if rl.IsKeyPressed(rl.KeyboardKey.W) && selected_item > 0 { selected_item -= 1}
				if rl.IsKeyPressed(rl.KeyboardKey.ENTER) {
					if menu_items[selected_item] == "Start" {state = .PLAYING}
					if menu_items[selected_item] == "Training" {state = .TRAINING}
					if menu_items[selected_item] == "Settings" {state = .SETTINGS_MENU}
					if menu_items[selected_item] == "Quit" {rl.CloseWindow()}
				}
			case .TRAINING:
			    

		}
		rl.BeginDrawing()
		#partial switch state {
			case .MAIN_MENU: draw_menus(menu_items, selected_item)
			case .PLAYING: fmt.println("Playing")
		}
		rl.EndDrawing()
	}
}
