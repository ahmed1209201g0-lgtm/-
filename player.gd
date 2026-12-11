extends CharacterBody3D

const SPEED = 15.0
const LANE_DIST = 2.5
var current_lane = 0
const LANES = [-LANE_DIST, 0, LANE_DIST]

func _physics_process(delta):
    velocity.z = -SPEED
    
    if Input.is_action_just_pressed("ui_left") and current_lane > -1:
        current_lane -= 1
    elif Input.is_action_just_pressed("ui_right") and current_lane < 1:
        current_lane += 1
        
    var target_x = LANES[current_lane + 1]
    position.x = lerp(position.x, target_x, delta * 15)
    
    move_and_slide()
