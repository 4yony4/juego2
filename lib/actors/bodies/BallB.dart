import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame_forge2d/body_component.dart';
import 'package:flame_forge2d/flame_forge2d.dart';

import '../../objects/Wall.dart';
import '../textures/BallT.dart';

class BallB extends BodyComponent with ContactCallbacks,TapCallbacks{
  late BallT textura;

  BallB({Vector2? initialPosition, required BodyType bType, required double restitution}){

    renderBody = false; // oculta el círculo de debug


    shapeSpecs=[
      ShapeSpec(
        Circle(radius: 0.5),
        ShapeDef(
          material: SurfaceMaterial(restitution: restitution, friction: 0.4),
        ),
      ),
    ];

    bodyDef=BodyDef(
      angularDamping: 0.8,
      position: initialPosition ?? Vector2.zero(),
      type: bType,
      linearVelocity: Vector2(6, 0),
      userData: this,
    );


  }
  
  @override
  Future<void> onLoad() {
    // TODO: implement onLoad
    textura=BallT(radius: 0.5);
    add(textura);
    return super.onLoad();
  }

  @override
  void beginContact(Object other, Contact contact) {


    if (other is Wall) {
      textura.colisionCon(other.sLado);
    }
  }

  @override
  void onTapDown(TapDownEvent event) {
    // TODO: implement onTapDown
    super.onTapDown(event);
    //print("LA MASA DEL OBJETO ES: "+body.mass.toString());
    body.applyLinearImpulse(Vector2(0, -8 * body.mass));

  }

}
