extends Node

var players: Array[AudioStreamPlayer] = []
var pool_index: int = 0

func _ready() -> void:
    for i in range(12):
        var p = AudioStreamPlayer.new()
        add_child(p)
        players.append(p)

func play_gunshot(weapon: Dictionary) -> void:
    var stream = AudioStreamWAV.new()
    stream.format = AudioStreamWAV.FORMAT_16_BITS
    stream.mix_rate = 22050
    var duration: float = weapon.get("sound_len", 0.25)
    var freq: float = weapon.get("base_freq", 110.0)
    var punch: float = weapon.get("punch", 1.0)
    var is_sci_fi: bool = weapon.get("sci_fi", false)
    var is_rocket: bool = weapon.get("no_shell", false)
    var sample_count = int(stream.mix_rate * duration)
    var data = PackedByteArray()
    data.resize(sample_count * 2)
    var rng = RandomNumberGenerator.new()
    rng.randomize()
    for i in range(sample_count):
        var t = float(i) / stream.mix_rate
        var env = exp(-t * (14.0 / duration))
        var noise = rng.randf_range(-1.0, 1.0) * env
        var boom = sin(TAU * (freq * exp(-t * 18.0)) * t) * exp(-t * 22.0) * punch
        var sample_val = (noise * 0.65 + boom * 0.85)
        if is_sci_fi:
            var laser = sin(TAU * (950.0 * exp(-t * 15.0)) * t) * env
            sample_val = (sample_val * 0.5) + (laser * 0.6)
        elif is_rocket:
            var rumble = rng.randf_range(-1.0, 1.0) * exp(-t * 4.5)
            sample_val = (sample_val * 0.6) + (rumble * 0.7)
        sample_val = clamp(sample_val, -1.0, 1.0)
        var int_val = int(sample_val * 32767.0)
        data[i * 2] = int_val & 0xFF
        data[i * 2 + 1] = (int_val >> 8) & 0xFF
    stream.data = data
    var player = players[pool_index]
    pool_index = (pool_index + 1) % players.size()
    player.stream = stream
    player.pitch_scale = randf_range(0.94, 1.06)
    player.play()

func play_click(is_reload: bool = false) -> void:
    var stream = AudioStreamWAV.new()
    stream.format = AudioStreamWAV.FORMAT_16_BITS
    stream.mix_rate = 22050
    var duration = 0.18 if is_reload else 0.06
    var sample_count = int(stream.mix_rate * duration)
    var data = PackedByteArray()
    data.resize(sample_count * 2)
    var rng = RandomNumberGenerator.new()
    for i in range(sample_count):
        var t = float(i) / stream.mix_rate
        var env = exp(-t * 45.0)
        if is_reload and t > 0.09:
            env = exp(-(t - 0.09) * 40.0)
        var metal = sin(TAU * 1800.0 * t) * 0.5 + rng.randf_range(-0.5, 0.5)
        var int_val = int(clamp(metal * env, -1.0, 1.0) * 32767.0)
        data[i * 2] = int_val & 0xFF
        data[i * 2 + 1] = (int_val >> 8) & 0xFF
    stream.data = data
    var player = players[pool_index]
    pool_index = (pool_index + 1) % players.size()
    player.stream = stream
    player.pitch_scale = 1.0
    player.play()
