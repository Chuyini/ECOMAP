import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';

class NewsWidget extends StatefulWidget {
  @override
  _NewsWidgetState createState() => _NewsWidgetState();
}

class _NewsWidgetState extends State<NewsWidget> {
  List<Map<String, dynamic>> _news = [];

  Future<void> _fetchNews() async {
    final response = await http.get(
      Uri.parse("https://api.thenewsapi.com/v1/news/all?api_token=F2DZnMiHdnCL8jb76FFd45gck2Qz6UMeiCFZXu2C&search=usd"),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final articles = data["data"] as List;

      setState(() {
        _news = articles.map((item) {
          return {
            "title": item["title"] ?? "",
            "link": item["url"] ?? "",
            "pubDate": item["published_at"] ?? "",
            "snippet": item["snippet"] ?? "",
            "image_url": item["image_url"] ?? "",
            "source": item["source"] ?? "",
          };
        }).toList();
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _fetchNews();
  }

  @override
  Widget build(BuildContext context) {
    return _news.isEmpty
        ? Center(child: CircularProgressIndicator())
        : ListView.builder(
      padding: EdgeInsets.all(12),
      itemCount: _news.length,
      itemBuilder: (context, index) {
        final item = _news[index];
        return Card(
          elevation: 5,
          margin: EdgeInsets.symmetric(vertical: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Imagen destacada
              if (item["image_url"]!.isNotEmpty)
                ClipRRect(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                  child: Image.network(
                    item["image_url"]!,
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Título en negritas y negro
                    Text(
                      item["title"] ?? "",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    SizedBox(height: 6),
                    // Snippet en gris oscuro
                    Text(
                      item["snippet"] ?? "",
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[800],
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 10),
                    // Fuente y fecha
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          item["source"] ?? "",
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                        Text(
                          item["pubDate"]?.substring(0, 10) ?? "",
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton.icon(
                        onPressed: () async {
                          final url = Uri.parse(item["link"] ?? "");
                          if (await canLaunchUrl(url)) {
                            await launchUrl(url);
                          }
                        },
                        icon: Icon(Icons.open_in_new, color: Colors.blue),
                        label: Text(
                          "Leer más",
                          style: TextStyle(color: Colors.blue),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
