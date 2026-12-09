import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame_forge2d/body_component.dart';
import 'package:flame_forge2d/flame_forge2d.dart';

class Ball extends BodyComponent{

  Ball({Vector2? initialPosition, required BodyType bType, required double restitution}){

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
    );


  }

}
