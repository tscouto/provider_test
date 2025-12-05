import 'package:bloc_dart/page/layout.dart';
import 'package:bloc_dart/provider/favorites.dart';
import 'package:bloc_dart/provider/model/favorite_item.dart';
import 'package:bloc_dart/provider/model/favorites.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ProviderPage extends StatelessWidget {
  final String? title;

  static String tag = '/provider';
  ProviderPage({this.title});

  @override
  Widget build(BuildContext context) {
    var favorites = Provider.of<ModelFavoriteList>(context);
    var itens = [
      {"color": const Color(0xffffb6496), "nome": "Control Flow"},
      {"color": const Color(0xfffdd6496), "nome": "Canequinha"},
      {"color": const Color(0xfffda6496), "nome": "Caneta azul"},
      {"color": const Color(0xfffa96496), "nome": "MC Deejay"},
      {"color": const Color(0xfffa16496), "nome": "Lombardino"},
      {"color": const Color(0xfff946496), "nome": "Ligatuno tumba"},
      {"color": const Color(0xfff7e6496), "nome": "Alagarto tunao"},
      {"color": const Color(0xfff3e6496), "nome": "Amondaiba nadura"},
      {"color": const Color(0xfff286496), "nome": "Spaghemi loste"},
      {"color": const Color(0xfff086496), "nome": "Heepom domtow"},
    ];

    var content = ListView.builder(
      itemCount: itens.length,
      itemBuilder: (BuildContext context, int index) {
        var item = favorites.getById(index);
        return Container(
          child: ListTile(
            leading: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                color: itens[index]['color'] as Color,
              ),
              height: 50,
              width: 50,
            ),
            title: Text(itens[index]['nome'] as String),
            trailing: IconButton(
              icon: Icon(
                (item == null) ? Icons.favorite_border : Icons.favorite,

                color: Colors.red[300],
              ),
              onPressed: () {
                if (item == null) {
                  favorites.add(
                    ModelFavoriteItem(
                      id: index,
                      nome: itens[index]['nome'] as String,
                      color: itens[index]['color'] as Color,
                    ),
                  );
                }else {
                  favorites.removeById(index);
                }
              },
            ),
          ),
        );
      },
    );
    // TODO: implement build
    return Layout.render(
      context,
      title: title ?? 'Provider Demo',

      content: content,
      appBarActions: <Widget>[
        Container(
          height: double.infinity,
          width: 60,
          color: Colors.blue[900],
          child: IconButton(
            onPressed: () {
              Navigator.of(context).pushNamed(ProviderFavoritesPage.tag);
            },
            icon: Icon(Icons.folder_special),
          ),
        ),
      ],
    );
  }
}
