extends Node3D

const WEAPONS = [
    {"name": "AKMS", "cat": "ASSAULT RIFLE - 7.62x39mm", "mode": "AUTO", "rpm": 600, "mag": 30, "style": "ak", "barrel_len": 1.15, "metal_color": Color(0.15, 0.16, 0.18), "accent_color": Color(0.52, 0.24, 0.09), "is_wood": true, "recoil": 0.14, "base_freq": 105.0, "punch": 1.3, "sound_len": 0.28, "shell_color": Color(0.88, 0.68, 0.2)},
    {"name": "M4A1 GOLD", "cat": "ASSAULT RIFLE - 5.56x45mm", "mode": "AUTO", "rpm": 750, "mag": 30, "style": "rifle", "barrel_len": 1.1, "metal_color": Color(0.14, 0.14, 0.16), "accent_color": Color(0.82, 0.68, 0.35), "is_wood": false, "recoil": 0.09, "base_freq": 135.0, "punch": 1.0, "sound_len": 0.22, "shell_color": Color(0.9, 0.72, 0.22)},
    {"name": "AK-12 TACTICAL", "cat": "ASSAULT RIFLE - 5.45x39mm", "mode": "AUTO", "rpm": 700, "mag": 30, "style": "ak", "barrel_len": 1.2, "metal_color": Color(0.12, 0.13, 0.14), "accent_color": Color(0.22, 0.24, 0.26), "is_wood": false, "recoil": 0.11, "base_freq": 120.0, "punch": 1.15, "sound_len": 0.24, "shell_color": Color(0.88, 0.68, 0.2)},
    {"name": "PULSE RIFLE X9", "cat": "SCI-FI PLASMA - ENERGY CELL", "mode": "AUTO", "rpm": 680, "mag": 40, "style": "rifle", "has_scope": true, "sci_fi": true, "barrel_len": 1.05, "metal_color": Color(0.25, 0.28, 0.26), "accent_color": Color(0.36, 0.44, 0.32), "is_wood": false, "recoil": 0.08, "base_freq": 220.0, "punch": 0.9, "sound_len": 0.22, "shell_color": Color(0.2, 0.95, 0.75)},
    {"name": "AWM SNIPER", "cat": "BOLT-ACTION - .338 LAPUA", "mode": "SEMI", "rpm": 55, "mag": 5, "style": "rifle", "has_scope": true, "barrel_len": 1.65, "metal_color": Color(0.16, 0.17, 0.18), "accent_color": Color(0.33, 0.42, 0.26), "is_wood": false, "recoil": 0.28, "base_freq": 68.0, "punch": 1.8, "sound_len": 0.55, "shell_color": Color(0.92, 0.74, 0.22)},
    {"name": "KAR98K CLASSIC", "cat": "BOLT-ACTION - 7.92x57mm", "mode": "SEMI", "rpm": 60, "mag": 5, "style": "classic_rifle", "barrel_len": 1.5, "metal_color": Color(0.75, 0.78, 0.82), "accent_color": Color(0.45, 0.23, 0.11), "is_wood": true, "recoil": 0.24, "base_freq": 80.0, "punch": 1.6, "sound_len": 0.48, "shell_color": Color(0.9, 0.7, 0.2)},
    {"name": "HUNTING RIFLE", "cat": "MARKSMAN - .308 WINCHESTER", "mode": "SEMI", "rpm": 70, "mag": 6, "style": "classic_rifle", "has_scope": true, "barrel_len": 1.45, "metal_color": Color(0.18, 0.19, 0.2), "accent_color": Color(0.55, 0.3, 0.14), "is_wood": true, "recoil": 0.22, "base_freq": 75.0, "punch": 1.5, "sound_len": 0.45, "shell_color": Color(0.9, 0.7, 0.2)},
    {"name": "MP5 TACTICAL", "cat": "SUBMACHINE GUN - 9x19mm", "mode": "AUTO", "rpm": 850, "mag": 30, "style": "smg", "barrel_len": 0.85, "metal_color": Color(0.13, 0.14, 0.15), "accent_color": Color(0.2, 0.21, 0.23), "is_wood": false, "recoil": 0.06, "base_freq": 175.0, "punch": 0.8, "sound_len": 0.16, "shell_color": Color(0.92, 0.75, 0.28)},
    {"name": "BULLPUP SMG", "cat": "FUTURISTIC SMG - 5.7x28mm", "mode": "AUTO", "rpm": 1000, "mag": 50, "style": "smg", "barrel_len": 0.75, "metal_color": Color(0.62, 0.64, 0.66), "accent_color": Color(0.32, 0.34, 0.36), "is_wood": false, "recoil": 0.05, "base_freq": 200.0, "punch": 0.75, "sound_len": 0.14, "shell_color": Color(0.92, 0.75, 0.28)},
    {"name": "PUMP SHOTGUN", "cat": "COMBAT SHOTGUN - 12 GAUGE", "mode": "SEMI", "rpm": 80, "mag": 8, "style": "shotgun", "barrel_len": 1.35, "metal_color": Color(0.14, 0.15, 0.16), "accent_color": Color(0.56, 0.28, 0.12), "is_wood": true, "recoil": 0.32, "base_freq": 62.0, "punch": 1.9, "sound_len": 0.45, "shell_color": Color(0.85, 0.15, 0.12)},
    {"name": "DESERT EAGLE .50", "cat": "HEAVY PISTOL - .50 AE", "mode": "SEMI", "rpm": 240, "mag": 7, "style": "pistol", "barrel_len": 0.55, "metal_color": Color(0.76, 0.78, 0.8), "accent_color": Color(0.15, 0.15, 0.16), "is_wood": false, "recoil": 0.22, "base_freq": 95.0, "punch": 1.5, "sound_len": 0.32, "shell_color": Color(0.92, 0.74, 0.22)},
    {"name": "GLOCK 18C AUTO", "cat": "MACHINE PISTOL - 9x19mm", "mode": "AUTO", "rpm": 1100, "mag": 19, "style": "pistol", "barrel_len": 0.45, "metal_color": Color(0.16, 0.17, 0.18), "accent_color": Color(0.24, 0.25, 0.26), "is_wood": false, "recoil": 0.08, "base_freq": 185.0, "punch": 0.8, "sound_len": 0.14, "shell_color": Color(0.92, 0.75, 0.28)},
    {"name": "M134 MINIGUN", "cat": "ROTARY HEAVY - 7.62x51mm", "mode": "AUTO", "rpm": 1500, "mag": 200, "style": "minigun", "barrel_len": 1.35, "metal_color": Color(0.18, 0.19, 0.21), "accent_color": Color(0.28, 0.3, 0.32), "is_wood": false, "recoil": 0.09, "base_freq": 115.0, "punch": 1.25, "sound_len": 0.2, "shell_color": Color(0.9, 0.7, 0.2)},
    {"name": "RPG-7 LAUNCHER", "cat": "ROCKET LAUNCHER - 85mm HEAT", "mode": "SEMI", "rpm": 35, "mag": 1, "style": "rpg", "no_shell": true, "barrel_len": 1.45, "metal_color": Color(0.22, 0.24, 0.2), "accent_color": Color(0.32, 0.38, 0.22), "is_wood": false, "recoil": 0.4, "base_freq": 48.0, "punch": 2.0, "sound_len": 0.75}
]

var current_idx: int = 0
var current_ammo: int = 30
var current_mode: String = "AUTO"
var is_firing: bool = false
var fire_timer: float = 0.0
var flash_timer: float = 0.0
var recoil_offset: Vector3 = Vector3.ZERO
var recoil_rot: float = 0.0
var inspect_mode: bool = false
var shells: Array[Dictionary] = []

var builder: Node3D
var sound_bank: Node
var lbl_title: Label
var lbl_cat: Label
var lbl_ammo: Label
var btn_mode: Button
var btn_fire: Button

func _ready() -> void:
    _setup_environment()
    sound_bank = load("res://scripts/sound_bank.gd").new()
    add_child(sound_bank)
    builder = load("res://scripts/weapon_builder.gd").new()
    add_child(builder)
    _build_ui()
    _select_weapon(0)

func _setup_environment() -> void:
    var cam = Camera3D.new()
    cam.position = Vector3(0.2, 0.15, 2.75)
    cam.fov = 45.0
    add_child(cam)

    var key_light = DirectionalLight3D.new()
    key_light.rotation_degrees = Vector3(-35, 35, 0)
    key_light.light_energy = 1.6
    add_child(key_light)

    var rim_light = DirectionalLight3D.new()
    rim_light.rotation_degrees = Vector3(25, -140, 0)
    rim_light.light_energy = 0.9
    rim_light.light_color = Color(0.75, 0.85, 1.0)
    add_child(rim_light)

func _build_ui() -> void:
    var canvas = CanvasLayer.new()
    add_child(canvas)

    var root = Control.new()
    root.set_anchors_preset(Control.PRESET_FULL_RECT)
    root.gui_input.connect(_on_screen_drag)
    canvas.add_child(root)

    var header = Label.new()
    header.text = "3D GUN SIMULATOR"
    header.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    header.add_theme_font_size_override("font_size", 26)
    header.set_anchors_preset(Control.PRESET_TOP_WIDE)
    header.offset_top = 36
    root.add_child(header)

    lbl_title = Label.new()
    lbl_title.add_theme_font_size_override("font_size", 42)
    lbl_title.position = Vector2(36, 95)
    root.add_child(lbl_title)

    lbl_cat = Label.new()
    lbl_cat.add_theme_font_size_override("font_size", 18)
    lbl_cat.modulate = Color(0.7, 0.75, 0.8)
    lbl_cat.position = Vector2(36, 148)
    root.add_child(lbl_cat)

    btn_mode = Button.new()
    btn_mode.position = Vector2(36, 195)
    btn_mode.custom_minimum_size = Vector2(210, 52)
    btn_mode.pressed.connect(_toggle_mode)
    root.add_child(btn_mode)

    lbl_ammo = Label.new()
    lbl_ammo.add_theme_font_size_override("font_size", 28)
    lbl_ammo.position = Vector2(520, 202)
    root.add_child(lbl_ammo)

    var scroll = ScrollContainer.new()
    scroll.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
    scroll.offset_top = -310
    scroll.offset_bottom = -205
    scroll.offset_left = 20
    scroll.offset_right = -20
    root.add_child(scroll)

    var hbox = HBoxContainer.new()
    hbox.add_theme_constant_override("separation", 12)
    scroll.add_child(hbox)

    for i in range(WEAPONS.size()):
        var b = Button.new()
        b.text = WEAPONS[i]["name"]
        b.custom_minimum_size = Vector2(155, 84)
        b.pressed.connect(_select_weapon.bind(i))
        hbox.add_child(b)

    btn_fire = Button.new()
    btn_fire.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
    btn_fire.offset_top = -185
    btn_fire.offset_bottom = -105
    btn_fire.offset_left = 30
    btn_fire.offset_right = -30
    btn_fire.add_theme_font_size_override("font_size", 24)
    btn_fire.button_down.connect(_on_fire_down)
    btn_fire.button_up.connect(_on_fire_up)
    root.add_child(btn_fire)

    var bottom_bar = HBoxContainer.new()
    bottom_bar.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
    bottom_bar.offset_top = -90
    bottom_bar.offset_bottom = -25
    bottom_bar.offset_left = 30
    bottom_bar.offset_right = -30
    bottom_bar.add_theme_constant_override("separation", 16)
    root.add_child(bottom_bar)

    var btn_reload = Button.new()
    btn_reload.text = "RELOAD"
    btn_reload.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    btn_reload.pressed.connect(_reload_weapon)
    bottom_bar.add_child(btn_reload)

    var btn_inspect = Button.new()
    btn_inspect.text = "INSPECT 360°"
    btn_inspect.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    btn_inspect.pressed.connect(func():
        inspect_mode = !inspect_mode
        if not inspect_mode:
            builder.rotation_degrees = Vector3(0, 15, 0)
    )
    bottom_bar.add_child(btn_inspect)

func _select_weapon(idx: int) -> void:
    current_idx = idx
    var w = WEAPONS[idx]
    builder.build_weapon(w)
    builder.rotation_degrees = Vector3(0, 15, 0)
    current_ammo = w["mag"]
    current_mode = w["mode"]
    is_firing = false
    _update_ui()
    sound_bank.play_click(true)

func _update_ui() -> void:
    var w = WEAPONS[current_idx]
    lbl_title.text = w["name"]
    lbl_cat.text = w["cat"]
    lbl_ammo.text = "%02d / %02d" % [current_ammo, w["mag"]]
    btn_mode.text = "MODE: " + current_mode
    btn_fire.text = "HOLD TO FIRE (AUTO)" if current_mode == "AUTO" else "TAP TO FIRE (SINGLE)"

func _toggle_mode() -> void:
    current_mode = "SEMI" if current_mode == "AUTO" else "AUTO"
    _update_ui()
    sound_bank.play_click(false)

func _reload_weapon() -> void:
    current_ammo = WEAPONS[current_idx]["mag"]
    _update_ui()
    sound_bank.play_click(true)
    recoil_rot = -0.25

func _on_fire_down() -> void:
    is_firing = true
    if current_mode == "SEMI":
        _shoot()
        is_firing = false
    else:
        _shoot()
        fire_timer = 60.0 / WEAPONS[current_idx]["rpm"]

func _on_fire_up() -> void:
    is_firing = false

func _shoot() -> void:
    var w = WEAPONS[current_idx]
    if current_ammo <= 0:
        sound_bank.play_click(false)
        is_firing = false
        return
    current_ammo -= 1
    _update_ui()
    sound_bank.play_gunshot(w)
    Input.vibrate_handheld(35)
    builder.muzzle_flash.visible = true
    builder.muzzle_light.visible = true
    builder.muzzle_flash.scale = Vector3.ONE * randf_range(0.85, 1.35)
    flash_timer = 0.045
    var r = w["recoil"]
    recoil_offset = Vector3(-r, r * 0.35, 0)
    recoil_rot = r * 0.9
    if not w.get("no_shell", false):
        _spawn_shell(w)

func _spawn_shell(w: Dictionary) -> void:
    var mesh_inst = MeshInstance3D.new()
    var cyl = CylinderMesh.new()
    cyl.top_radius = 0.016
    cyl.bottom_radius = 0.018
    cyl.height = 0.075
    mesh_inst.mesh = cyl
    var mat = StandardMaterial3D.new()
    mat.albedo_color = w.get("shell_color", Color(0.9, 0.72, 0.2))
    mat.metallic = 0.9
    mat.roughness = 0.2
    mesh_inst.material_override = mat
    mesh_inst.global_position = builder.ejection_point.global_position
    add_child(mesh_inst)
    var vel = Vector3(randf_range(-0.4, 0.3), randf_range(1.6, 2.4), randf_range(1.2, 2.0))
    var spin = Vector3(randf_range(-18, 18), randf_range(-18, 18), randf_range(-18, 18))
    shells.append({"node": mesh_inst, "vel": vel, "spin": spin, "life": 1.2})

func _on_screen_drag(event: InputEvent) -> void:
    if event is InputEventScreenDrag:
        builder.rotate_y(event.relative.x * 0.012)
        if inspect_mode:
            builder.rotate_x(event.relative.y * 0.012)

func _process(delta: float) -> void:
    var w = WEAPONS[current_idx]
    if is_firing and current_mode == "AUTO":
        fire_timer -= delta
        if fire_timer <= 0.0:
            _shoot()
            fire_timer = 60.0 / w["rpm"]
    if is_firing and builder.barrel_spinner:
        builder.barrel_spinner.rotate_x(delta * 28.0)
    if flash_timer > 0.0:
        flash_timer -= delta
        if flash_timer <= 0.0:
            builder.muzzle_flash.visible = false
            builder.muzzle_light.visible = false
    recoil_offset = recoil_offset.lerp(Vector3.ZERO, delta * 16.0)
    recoil_rot = lerpf(recoil_rot, 0.0, delta * 14.0)
    builder.position = recoil_offset
    builder.rotation.z = recoil_rot
    for i in range(shells.size() - 1, -1, -1):
        var s = shells[i]
        s["vel"].y -= 9.8 * delta
        s["node"].position += s["vel"] * delta
        s["node"].rotation += s["spin"] * delta
        s["life"] -= delta
        if s["life"] <= 0.0:
            s["node"].queue_free()
            shells.remove_at(i)
