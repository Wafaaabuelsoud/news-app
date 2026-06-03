import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:news_app/models/article_model.dart';
import 'package:news_app/services/news_service.dart';
import 'package:news_app/widgets/categories_listview.dart';
import 'package:news_app/widgets/category_card.dart';
import 'package:news_app/widgets/news_list_view.dart';
import 'package:news_app/widgets/news_list_view_bulider.dart';
import 'package:news_app/widgets/news_tile.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          elevation: 0, backgroundColor: Colors.transparent, //شفاف,
          centerTitle: true,
          title: const Row(
            mainAxisSize: MainAxisSize.min, //خد المساحه ع قد ال childern
            children: [
              Text(
                'News',
                style: TextStyle(color: Colors.black),
              ),
              Text(
                'cloud',
                style: TextStyle(color: Color.fromARGB(199, 240, 217, 14)),
              )
            ],
          ),
        ),
        body:
            //نفس ال height بتاع ال item
            Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(child: CategoriesListview()),
              SliverToBoxAdapter(
                //عشان نعمل اسكرول للشاشه كلها
                child: SizedBox(
                  height: 32,
                ),
              ),
              NewsListViewBuilder(
                category: 'general',
              ),
            ],
          ),
        ));
  }
}
