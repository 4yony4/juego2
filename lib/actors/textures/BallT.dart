import 'package:flame/components.dart';
import 'package:juego2/games/football_game.dart';

class BallT extends SpriteComponent with HasGameRef<FootballGame>{
  double radius;
  late Sprite football,football_blue,football_green,football_red;


  BallT({required this.radius});

  @override
  void onLoad() async{
    football=await gameRef.loadSprite('assets/images/football.png');
    football_blue=await gameRef.loadSprite('assets/images/football_blue.png');
    football_green=await gameRef.loadSprite('assets/images/football_green.png');
    football_red=await gameRef.loadSprite('assets/images/football_red.png');

    sprite = football;
    size= Vector2.all(radius * 2); // en metros, no en píxeles
    anchor= Anchor.center;
  }

  void colisionCon(String sLado){
    if(sLado=="suelo"){
      sprite = football_red;
    }
    else if(sLado=="techo"){
      sprite = football;
    }
    else if(sLado=="izquierda"){
      sprite = football_blue;
    }
    else if(sLado=="derecha"){
      sprite = football_green;
    }
  }

}
