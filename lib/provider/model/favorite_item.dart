import 'package:flutter/widgets.dart';

@immutable
class ModelFavoriteItem {

   final int id;
   final Color color;
   final String nome;

  ModelFavoriteItem({required this.id, required this.color, required this.nome});

}