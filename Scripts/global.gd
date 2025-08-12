extends Node

const INITIAL_LIFES := 3
const INITIAL_SCORE := 0


enum AsteroidSize {
	SMALL,
	MEDIUM,
	LARGE
}

enum SaucerSize {
	BIG,
	SMALL
}

enum Shooter {
	PLAYER,
	ENEMY
}


signal play_asteroid_sound(size)
signal player_got_killed()
signal saucer_got_killed()
signal extra_life()
signal addScore(points)
signal score_changed(new_score)
signal lifes_changed(new_lifes)
signal saucer_shot(direction,position)
signal askinglocation()
signal givinglocation(location)
signal spawn_small_saucers_only()
