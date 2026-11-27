extends Node3D

var jogador: CharacterBody3D
var bola: RigidBody3D

func _ready():
    criar_campo()
    criar_jogador()
    criar_bola()
    criar_camera()

func criar_campo():
    var campo = MeshInstance3D.new()
    var piso = PlaneMesh.new()
    piso.size = Vector2(40, 25)
    campo.mesh = piso

    var material = StandardMaterial3D.new()
    material.albedo_color = Color(0.05, 0.4, 0.1)
    campo.material_override = material
    add_child(campo)

func criar_jogador():
    jogador = CharacterBody3D.new()
    jogador.position = Vector3(0, 1, 4)

    var corpo = MeshInstance3D.new()
    var modelo = CapsuleMesh.new()
    corpo.mesh = modelo
    jogador.add_child(corpo)

    var colisao = CollisionShape3D.new()
    colisao.shape = CapsuleShape3D.new()
    jogador.add_child(colisao)

    add_child(jogador)

func criar_bola():
    bola = RigidBody3D.new()
    bola.position = Vector3(0, 0.5, 1)

    var visual = MeshInstance3D.new()
    visual.mesh = SphereMesh.new()
    bola.add_child(visual)

    var colisao = CollisionShape3D.new()
    colisao.shape = SphereShape3D.new()
    bola.add_child(colisao)

    add_child(bola)

func criar_camera():
    var camera = Camera3D.new()
    camera.position = Vector3(0, 10, 15)
    add_child(camera)
    camera.look_at(Vector3.ZERO)
    camera.current = true
