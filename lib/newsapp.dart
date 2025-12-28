import 'dart:convert';

import 'package:api_practice/newmodel.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Newsapp extends StatefulWidget {
  const Newsapp({super.key});

  @override
  State<Newsapp> createState() => _NewsappState();
}

class _NewsappState extends State<Newsapp> {
  Future<newsmodel> fetchNews() async {
    final url =
        "https://newsapi.org/v2/everything?q=tesla&from=2025-10-08&sortBy=publishedAt&apiKey=775ff652838d4adfb2974ca8e4b6bf54";
    var response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      final result = jsonDecode(response.body);
      return newsmodel.fromJson(result);
    } else {
      return newsmodel();
    }
  }

  @override
  void initState(){
  super.initState();
  fetchNews();
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("newsapp"), centerTitle: true),
      body: FutureBuilder(
        future: fetchNews(),
        builder: (context, snapshot) {
          return ListView.builder(
            itemBuilder: (context, index) {
              return ListTile(
                leading: CircleAvatar(
                  backgroundImage: NetworkImage("${snapshot.data!.articles![index].urlToImage}"),
                ),
                title: Text("${snapshot.data!.articles![index].title}"),
                subtitle: Text("${snapshot.data!.articles![index].description}"),
              );
            },itemCount: snapshot.data!.articles!.length,
          );
        },
      ),
    );
  }
}
