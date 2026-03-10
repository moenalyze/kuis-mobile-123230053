import 'package:flutter/material.dart';
import 'package:kuis_123230053/model/newsmodel.dart';

class DetailPage extends StatefulWidget {
  final NewsModel news;
  const DetailPage({super.key, required this.news});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  bool pressedLike = false;

  void _addLikes() {
    if(pressedLike) {
      setState(() {
        widget.news.likes--;
        pressedLike = !pressedLike;
      });
    } else {
      setState(() {
        widget.news.likes++;
        pressedLike = !pressedLike;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "News Detail",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        // centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 181, 63, 116),
        foregroundColor: const Color.fromARGB(215, 255, 255, 255),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.network(
              widget.news.image,
              width: double.infinity,
              height: 400,
              fit: BoxFit.contain,
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Judul
                  Text(
                    widget.news.title,
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  
                  // Deskripsi
                  Text(
                    widget.news.description,
                    style: TextStyle(fontSize: 16, height: 1.5), 
                    textAlign: TextAlign.justify,
                  ),
                  SizedBox(height: 8),

                  // Jumlah likes
                  Row(
                    children: [
                      IconButton(
                        onPressed: _addLikes,
                        color: pressedLike ? Colors.red : Colors.grey,
                        icon: Icon(Icons.favorite),
                      ),
                      Text("${widget.news.likes} likes"),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}