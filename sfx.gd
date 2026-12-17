extends Node

const RATE := 22050

var _players: Array[AudioStreamPlayer] = []
var _next := 0
var _streams := {}

func _ready() -> void:
	for i in 4:
		var player := AudioStreamPlayer.new()
		player.bus = "Master"
		add_child(player)
		_players.append(player)
	_streams["catch"] = _to_wav(_melody([740.0, 1180.0], 0.07, 0.42, 0.35))
	_streams["catch_b"] = _to_wav(_melody([880.0, 1400.0], 0.07, 0.4, 0.35))
	_streams["miss"] = _to_wav(_chirp(340.0, 120.0, 0.18, 0.28, 0.0))
	_streams["level"] = _to_wav(_melody([523.25, 659.25, 783.99], 0.11, 0.4, 0.2))
	_streams["win"] = _to_wav(_melody([523.25, 659.25, 783.99, 1046.5], 0.13, 0.42, 0.25))

func play(sound_name: String) -> void:
	if sound_name == "catch" and randi() % 2 == 1:
		sound_name = "catch_b"
	var stream: AudioStream = _streams.get(sound_name)
	if stream == null:
		return
	var player := _players[_next]
	_next = (_next + 1) % _players.size()
	player.stream = stream
	player.volume_db = -8.0 if sound_name == "miss" else -3.0
	player.play()

func _melody(notes: Array, note_len: float, volume: float, edge: float) -> PackedFloat32Array:
	var seq := PackedFloat32Array()
	for i in notes.size():
		seq.append_array(_chirp(notes[i], notes[i] * 1.02, note_len, volume, edge))
		if i < notes.size() - 1:
			seq.append_array(_silence(0.025))
	return seq

func _chirp(start_hz: float, end_hz: float, duration: float, volume: float, edge: float) -> PackedFloat32Array:
	var count := maxi(int(RATE * duration), 1)
	var out := PackedFloat32Array()
	out.resize(count)
	var phase := 0.0
	for i in count:
		var u := float(i) / float(count)
		var hz := lerpf(start_hz, end_hz, u)
		phase += TAU * hz / float(RATE)
		var env := sin(PI * u)
		var sine := sin(phase)
		var sample := lerpf(sine, signf(sine), edge)
		out[i] = sample * env * volume
	return out

func _silence(duration: float) -> PackedFloat32Array:
	var out := PackedFloat32Array()
	out.resize(maxi(int(RATE * duration), 1))
	return out

func _to_wav(samples: PackedFloat32Array) -> AudioStreamWAV:
	var data := PackedByteArray()
	data.resize(samples.size() * 2)
	for i in samples.size():
		var s := int(clampf(samples[i], -1.0, 1.0) * 32767.0)
		data.encode_s16(i * 2, s)
	var wav := AudioStreamWAV.new()
	wav.format = AudioStreamWAV.FORMAT_16_BITS
	wav.mix_rate = RATE
	wav.stereo = false
	wav.data = data
	return wav
