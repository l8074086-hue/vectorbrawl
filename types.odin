package main
import rl "vendor:raylib"

menuChoices :: enum {
	START,
	TRAINING,
	SETTINGS,
	QUIT,
}

gameState :: enum {
	MAIN_MENU,
	PLAYING,
	TRAINING,
	SETTINGS_MENU,
	CHARACTER_CHOICE_MENU,
}

platform :: struct {
	pos: rl.Vector2,
	size: rl.Vector2,
	color: rl.Color,
	moving: bool,
	moveKeyframe1: rl.Vector2,
	moveKeyframe2: rl.Vector2,
}

baseMap :: struct {
	mainPlatform: platform
}

character :: struct {
	pos: rl.Vector2,
	size: rl.Vector2,
	input_direction: rl.Vector2,
	velocity: rl.Vector2,
	speed: f32,
	grounded: bool,
	color: rl.Color,
}
