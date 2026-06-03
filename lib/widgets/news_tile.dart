import 'package:flutter/material.dart';
import 'package:news_app/models/article_model.dart';

class NewsTile extends StatelessWidget {
  const NewsTile({super.key, required this.articleModel});
  final ArticleModel articleModel;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ClipRRect(
          //دي بستخدمها لما اكون هدي border بدل م احطها جوا كونتينر
          borderRadius: BorderRadius.circular(6),
          child: Image.network(
              articleModel.image ?? ' assets/images/images_1.jpg ',
              width: double.infinity,
              height: 200,
              fit: BoxFit.cover),
        ),
        const SizedBox(
          height: 12,
        ),
        Text(
          articleModel.title ?? '',
          maxLines: 2,
          overflow:
              TextOverflow.ellipsis, //دي عشان لو ال text كبير يظهر تلات نقط
          style: TextStyle(
              color: Colors.black, fontSize: 20, fontWeight: FontWeight.w200),
        ),
        const SizedBox(
          height: 8,
        ),
        Text(
          articleModel.subtitle ?? '',
          maxLines: 5,
          style: const TextStyle(
              color: Color.fromARGB(255, 92, 90, 90), fontSize: 14),
        )
      ],
    );
  }
}
