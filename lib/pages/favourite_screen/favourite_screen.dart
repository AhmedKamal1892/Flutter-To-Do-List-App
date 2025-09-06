import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:to_do_list/model/favourite_model.dart';

class FavouritesScreen extends StatelessWidget {
  const FavouritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text(
            'Favourites',
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),
        ),
        body: Consumer<FavouriteModel>(builder: (context, fav, _) {
          return (fav.favouriteList.isEmpty)
              ? Center(
                  child: Text('No Favourities to show'),
                )
              : ListView.builder(
                  itemCount: fav.favouriteList.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.all(12),
                      child: Card(
                        elevation: 2,
                        child: ListTile(
                          leading: Icon(
                            Icons.save,
                            color: Colors.teal,
                          ),
                          title: Text(fav.favouriteList[index]),
                          trailing: IconButton(
                              onPressed: () {
                                fav.removeFavourite(fav.favouriteList[index]);
                              },
                              icon: Icon(
                                Icons.delete,
                                color: Colors.red,
                              )),
                        ),
                      ),
                    );
                  });
        }));
  }
}
