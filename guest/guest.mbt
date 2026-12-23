///|
#export_name("move_player")
pub fn move_player(
  x : Int32,
  dx : Int32,
  min_x : Int32,
  max_x : Int32,
) -> Int32 {
  let moved = x + dx
  if moved < min_x {
    min_x
  } else if moved > max_x {
    max_x
  } else {
    moved
  }
}

///|
#export_name("fall_step")
pub fn fall_step(y : Int32, speed : Int32) -> Int32 {
  y + speed
}

///|
#export_name("is_collision")
pub fn is_collision(
  player_x : Int32,
  player_width : Int32,
  block_x : Int32,
  block_size : Int32,
  player_y : Int32,
  block_y : Int32,
  hit_margin : Int32,
) -> Int32 {
  let horizontal_overlap = player_x < block_x + block_size &&
    block_x < player_x + player_width
  let vertical_distance = if block_y > player_y {
    block_y - player_y
  } else {
    player_y - block_y
  }
  if horizontal_overlap && vertical_distance <= hit_margin {
    1
  } else {
    0
  }
}

///|
#export_name("is_off_screen")
pub fn is_off_screen(block_y : Int32, screen_height : Int32) -> Int32 {
  if block_y > screen_height {
    1
  } else {
    0
  }
}

///|
#export_name("should_spawn")
pub fn should_spawn(tick_count : Int32, interval : Int32) -> Int32 {
  if tick_count % interval == 0 {
    1
  } else {
    0
  }
}

///|
#export_name("increment_score")
pub fn increment_score(score : Int32) -> Int32 {
  score + 1
}

///|
fn advance_seed(seed : Int32) -> Int32 {
  (seed * 1103515245 + 12345) & 0x7fffffff
}

///|
#export_name("spawn_block")
pub fn spawn_block(
  seed : Int32,
  min_x : Int32,
  max_x : Int32,
) -> (Int32, Int32) {
  let next_seed = advance_seed(seed)
  let range = max_x - min_x + 1
  let x = min_x + next_seed % range
  (x, next_seed)
}
