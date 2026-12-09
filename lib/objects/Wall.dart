import 'package:flame/components.dart';
import 'package:flame_forge2d/body_component.dart';
import 'package:flame_forge2d/flame_forge2d.dart';

class Wall extends BodyComponent {
  Vector2 start;
  Vector2 end;

  Wall( this.start, this.end);

  @override
  Body createBody() {
    final shapeDef = ShapeDef(material: SurfaceMaterial(friction: 0.3));
    final bodyDef = BodyDef(
      position: Vector2.zero(),
    );

    return world.createBody(bodyDef)
      ..createShape(Segment(point1: start, point2: end), shapeDef);
  }
}

