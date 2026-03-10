import 'package:flutter/material.dart';
import 'package:kuis_123230053/model/newsmodel.dart';
import 'package:kuis_123230053/screen/detail_page.dart';
import 'package:kuis_123230053/screen/login_page.dart';
import 'package:kuis_123230053/screen/profile_page.dart';

class HomePage extends StatelessWidget {
  final String username;
  const HomePage({super.key, required this.username});
  // const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "News App",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            color: Colors.white,
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ProfilePage(username: username,),
              ),
            ),
            icon: Icon(Icons.person),
          ),
          IconButton(
            color: Colors.white,
            onPressed: () => Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => LoginPage(),
              ),
            ),
            icon: Icon(Icons.logout),
          )
        ],
        // centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 181, 63, 116),
        foregroundColor: const Color.fromARGB(215, 255, 255, 255),
      ),
      body: ListView.builder(
        itemCount: dummyNews.length,
        itemBuilder: (context, index) {
          final news = dummyNews[index];

          return NewsItemCard(news: news);
        },
      ),
    );
  }
}

class NewsItemCard extends StatefulWidget {
  final NewsModel news;
  const NewsItemCard({super.key, required this.news});

  @override
  State<NewsItemCard> createState() => _NewsItemCardState();
}

class _NewsItemCardState extends State<NewsItemCard> {
  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 4,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailPage(news: widget.news),
            ),
          );
          // ScaffoldMessenger.of(context).showSnackBar(
          //   SnackBar(content: Text('Kamu memilih: ${widget.news.title}')),
          // );
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Image.network(
              widget.news.image,
              width: 300,
              height: 250,
              fit: BoxFit.contain,
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Judul
                  Text(
                    widget.news.title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  
                  // Jumlah likes
                  Row(
                    children: [
                      Icon(Icons.favorite, color: Colors.grey),
                      Text("${widget.news.likes} likes"),
                    ],
                  ),
                  const SizedBox(height: 4),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}