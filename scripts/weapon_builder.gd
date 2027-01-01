extends Node3D

var gun_root: Node3D
var barrel_spinner: Node3D
var muzzle_point: Marker3D
var ejection_point: Marker3D
var muzzle_flash: MeshInstance3D
var muzzle_light: OmniLight3D

func build_weapon(data: Dictionary) -> void:
    if gun_root:
        gun_root.queue_free()
    barrel_spinner = null
    gun_root = Node3D.new()
    add_child(gun_root)

    var mat_metal = StandardMaterial3D.new()
    mat_metal.albedo_color = data.get("metal_color", Color(0.16, 0.17, 0.19))
    mat_metal.metallic = 0.85
    mat_metal.roughness = 0.28

    var mat_accent = StandardMaterial3D.new()
    mat_accent.albedo_color = data.get("accent_color", Color(0.45, 0.25, 0.12))
    mat_accent.metallic = 0.2 if data.get("is_wood", true) else 0.75
    mat_accent.roughness = 0.55 if data.get("is_wood", true) else 0.3

    var style = data.get("style", "rifle")
    var barrel_len = data.get("barrel_len", 1.3)

    _add_box(Vector3(0.95, 0.22, 0.14), Vector3(0, 0.05, 0), mat_metal)

    if style != "classic_rifle":
        var grip = _add_box(Vector3(0.14, 0.34, 0.11), Vector3(-0.22, -0.18, 0), mat_accent)
        grip.rotation_degrees.z = -18.0

    if style != "pistol":
        var stock_col = mat_accent if style in ["classic_rifle", "shotgun", "ak"] else mat_metal
        _add_box(Vector3(0.68, 0.22, 0.12), Vector3(-0.78, -0.02, 0), stock_col)

    if style == "minigun":
        barrel_spinner = Node3D.new()
        barrel_spinner.position = Vector3(0.5, 0.05, 0)
        gun_root.add_child(barrel_spinner)
        for i in range(6):
            var angle = i * TAU / 6.0
            var b = MeshInstance3D.new()
            var cyl = CylinderMesh.new()
            cyl.top_radius = 0.022
            cyl.bottom_radius = 0.022
            cyl.height = barrel_len
            b.mesh = cyl
            b.material_override = mat_metal
            b.rotation_degrees.z = 90
            b.position = Vector3(barrel_len * 0.5, sin(angle) * 0.07, cos(angle) * 0.07)
            barrel_spinner.add_child(b)
    else:
        _add_box(Vector3(barrel_len * 0.55, 0.16, 0.13), Vector3(0.65, 0.05, 0), mat_accent)
        var barrel = MeshInstance3D.new()
        var cyl = CylinderMesh.new()
        cyl.top_radius = 0.028 if style != "rpg" else 0.045
        cyl.bottom_radius = 0.032 if style != "rpg" else 0.045
        cyl.height = barrel_len
        barrel.mesh = cyl
        barrel.material_override = mat_metal
        barrel.rotation_degrees.z = 90
        barrel.position = Vector3(0.45 + barrel_len * 0.5, 0.08, 0)
        gun_root.add_child(barrel)

        if style == "rpg":
            var warhead = MeshInstance3D.new()
            var cone = CylinderMesh.new()
            cone.top_radius = 0.01
            cone.bottom_radius = 0.11
            cone.height = 0.38
            warhead.mesh = cone
            warhead.material_override = mat_accent
            warhead.rotation_degrees.z = -90
            warhead.position = Vector3(0.55 + barrel_len, 0.08, 0)
            gun_root.add_child(warhead)

    if style in ["rifle", "ak", "smg", "pistol"]:
        var mag_h = 0.46 if style in ["rifle", "ak", "smg"] else 0.25
        var mag = _add_box(Vector3(0.16, mag_h, 0.1), Vector3(0.18, -0.22, 0), mat_metal)
        mag.rotation_degrees.z = 16.0 if style == "ak" else 6.0

    if data.get("has_scope", false):
        var scope = MeshInstance3D.new()
        var sc_cyl = CylinderMesh.new()
        sc_cyl.top_radius = 0.055
        sc_cyl.bottom_radius = 0.05
        sc_cyl.height = 0.58
        scope.mesh = sc_cyl
        scope.material_override = mat_metal
        scope.rotation_degrees.z = 90
        scope.position = Vector3(0.05, 0.24, 0)
        gun_root.add_child(scope)
    else:
        _add_box(Vector3(0.06, 0.08, 0.04), Vector3(0.35 + barrel_len * 0.85, 0.14, 0), mat_metal)

    var tip_x = 0.5 + barrel_len + (0.25 if style == "rpg" else 0.05)
    muzzle_point = Marker3D.new()
    muzzle_point.position = Vector3(tip_x, 0.08, 0)
    gun_root.add_child(muzzle_point)

    muzzle_flash = MeshInstance3D.new()
    var flash_mesh = SphereMesh.new()
    flash_mesh.radius = 0.18
    flash_mesh.height = 0.45
    muzzle_flash.mesh = flash_mesh
    var mat_flash = StandardMaterial3D.new()
    var f_col = Color(0.2, 1.0, 0.7) if data.get("sci_fi", false) else Color(1.0, 0.65, 0.15)
    mat_flash.albedo_color = f_col
    mat_flash.emission_enabled = true
    mat_flash.emission = f_col
    mat_flash.emission_energy_multiplier = 6.0
    muzzle_flash.material_override = mat_flash
    muzzle_flash.rotation_degrees.z = 90
    muzzle_flash.position = Vector3(0.18, 0, 0)
    muzzle_flash.visible = false
    muzzle_point.add_child(muzzle_flash)

    muzzle_light = OmniLight3D.new()
    muzzle_light.light_color = f_col
    muzzle_light.light_energy = 4.0
    muzzle_light.omni_range = 4.5
    muzzle_light.visible = false
    muzzle_point.add_child(muzzle_light)

    ejection_point = Marker3D.new()
    ejection_point.position = Vector3(0.12, 0.14, 0.09)
    gun_root.add_child(ejection_point)

func _add_box(size: Vector3, pos: Vector3, mat: Material) -> MeshInstance3D:
    var mi = MeshInstance3D.new()
    var bm = BoxMesh.new()
    bm.size = size
    mi.mesh = bm
    mi.material_override = mat
    mi.position = pos
    gun_root.add_child(mi)
    return mi
