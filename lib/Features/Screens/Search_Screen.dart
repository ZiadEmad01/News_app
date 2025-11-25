import 'package:flutter/material.dart';
import 'package:news/Api/Api_Service/Api_service.dart';

import '../../Api/models/Article_Response/Article.dart';
import '../../Api/models/Sourcess_respones/Source.dart';
import '../../Core/Bottom_sheet/Bottom_sheet.dart';


class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  TextEditingController controller = TextEditingController();

  List<Article> articles = [];
  bool loading = false;
  String? errorMessage;
  Source defaultSource = Source(id: "bbc-news", name: "BBC News");

  void searchNow(String key) async {
    if (key.trim().isEmpty) return;

    setState(() {
      loading = true;
      errorMessage = null;
    });

    final result = await ApiService.getArticles(defaultSource, key);

    result.fold((error) {
      setState(() {
        loading = false;
        errorMessage = error;
      });
    }, (data) {
      setState(() {
        loading = false;
        articles = data;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff1f1f1f),

      appBar: AppBar(
        backgroundColor: Colors.black,
        title: TextField(
          controller: controller,
          autofocus: true,
          style: const TextStyle(color: Colors.white),
          decoration: const InputDecoration(
            hintText: "Search...",
            hintStyle: TextStyle(color: Colors.white54),
            border: InputBorder.none,
          ),
          onChanged: searchNow,
        ),
      ),

      body: loading
          ? const Center(child: CircularProgressIndicator(color: Colors.white))
          : errorMessage != null
          ? Center(
        child: Text(
          errorMessage!,
          style: const TextStyle(color: Colors.white, fontSize: 18),
        ),
      )
          : articles.isEmpty
          ? const Center(
        child: Text(
          "No results",
          style: TextStyle(color: Colors.white54, fontSize: 16),
        ),
      )
          : ListView.builder(
        itemCount: articles.length,
        itemBuilder: (context, index) {
          final item = articles[index];

          return Padding(
            padding: const EdgeInsets.all(12.0),
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xff2b2b2b),
                borderRadius: BorderRadius.circular(16),
              ),
              child: InkWell(
                onTap: (){
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    backgroundColor: Colors.transparent,
                    builder: (context) {
                      return FractionallySizedBox(
                        heightFactor:1.5,
                        child: ArticleBottomSheet(article: articles[index]),
                      );
                    },
                  );

                },
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (item.urlToImage != null)
                      ClipRRect(
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(16),
                          topRight: Radius.circular(16),
                        ),
                        child: Image.network(
                          item.urlToImage!,
                          height: 180,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                
                    Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.title ?? "",
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            item.author ?? "Unknown",
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
