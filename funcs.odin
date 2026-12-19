package main
import rl "vendor:raylib"

draw_text_center_x :: proc(
    text: cstring,
    y: f32,
    font_size: i32,
    color: rl.Color,
) {
    screen_width := f32(rl.GetScreenWidth())
    text_width := f32(rl.MeasureText(text, font_size))

    x := (screen_width - text_width) / 2.0

    rl.DrawText(text, i32(x), i32(y), font_size, color)
}

draw_menus :: proc(
	menu_items:[4]cstring,
	selected_item: int,
) {
	rl.ClearBackground(rl.BLACK)
	draw_y : f32 = 350
	draw_text_center_x("VECTORBRAWL", draw_y, TITLE_FONT_SIZE, rl.WHITE)
	draw_y += 160
	for item, i in menu_items {
		if i == selected_item {
			draw_text_center_x(item, draw_y, MENU_ITEM_FONT_SIZE, rl.WHITE)
		} else {
			draw_text_center_x(item, draw_y, MENU_ITEM_FONT_SIZE, rl.GRAY)
		}
		draw_y += MENU_ITEM_GAP
	}
}


updatePlayerPos :: proc(player: character, dt: f32) -> character {
    newPlayer := player

    if !newPlayer.grounded {
        newPlayer.velocity.y += GRAVITY * dt
    }
    newPlayer.pos.x += newPlayer.velocity.x * dt
    newPlayer.pos.y += newPlayer.velocity.y * dt

    return newPlayer
}
