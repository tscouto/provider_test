


import 'package:bloc_dart/page/layout.dart';
import 'package:bloc_dart/provider/model/favorites.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
class ProviderFavoritesPage extends StatelessWidget {

  static String tag = '/states/provider-favorites';

  @override
  Widget build(BuildContext context) {
    var favorites = Provider.of<ModelFavoriteList>(context);

    var content = Column(
        children: [
          Container(
            color: Colors.blue,
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Text('Itens favoritos',
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(color: Colors.white)),
                  Text('Total de ${favorites.count}',style: Theme.of(context).textTheme.titleSmall?.copyWith(color: Colors.white)),
                ],
              ),
            ),
            height: 75,
            width: double.infinity,
          ),
          Expanded(child: ListView.builder(
            shrinkWrap: true ,
            itemCount: favorites.count,
            itemBuilder: (BuildContext context, int index) {

              var item = favorites.items[index];
              return Container(
                color: Colors.white,
                margin: EdgeInsets.fromLTRB(10, (index == 0 ? 10 : 0),10,10),
                padding: EdgeInsets.only(top: 10, bottom: 10),
                child: ListTile(
                  leading: Container(
                   decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    color: item.color,

                   ),
                   height: 50,
                   width: 50,
                  ),
                  title:Text(item.nome) ,
                  trailing: IconButton(onPressed: () {
                    favorites.removebyIndex(index);
                  }, icon: Icon(Icons.favorite, color:Colors.red[300])),
                ),
              );
            }))
        ],
    );
    
    return Layout.render(
        context,
        content: content,
        title: 'Provide Sample',

    );
  }
}