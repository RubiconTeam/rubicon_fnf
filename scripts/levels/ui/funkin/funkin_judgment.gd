@tool
extends RubiconJudgmentDisplay

@export var velocity_apply: Node2D

@export var velocity_range_min: Vector2 = Vector2(0, -262)
@export var velocity_range_max: Vector2 = Vector2(25, -52)
@export var gravity: float = 825.0

var velocity: Vector2 = Vector2.ZERO
var _enabled: bool = false

func spawn_judgment(result: RubiconLevelNoteHitResult.Judgment) -> void:
	super.spawn_judgment(result)
	_enabled = true

	velocity = Vector2(
		randf_range(velocity_range_min.x, velocity_range_max.x),
		randf_range(velocity_range_min.y, velocity_range_max.y)
		)

	func _process(delta: float) -> void:
		if !_enabled:
			return

			velocity_apply.position += velocity * delta
			velocity.y += gravity * delta
