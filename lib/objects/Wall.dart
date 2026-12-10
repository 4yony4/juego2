import 'package:flame/components.dart';
import 'package:flame_forge2d/body_component.dart';
import 'package:flame_forge2d/flame_forge2d.dart';

class Wall extends BodyComponent with ContactCallbacks{
  Vector2 start;
  Vector2 end;
  String sLado;

  Wall( this.start, this.end,this.sLado);

  @override
  Body createBody() {
    final shapeDef = ShapeDef(material: SurfaceMaterial(friction: 0.3));
    final bodyDef = BodyDef(
      position: Vector2.zero(),
      userData: this
    );

    return world.createBody(bodyDef)
      ..createShape(Segment(point1: start, point2: end), shapeDef);
  }
}

