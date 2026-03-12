import 'package:flutter/material.dart';
import 'package:kuis_123230058/models/game_data.dart';
import 'package:kuis_123230058/screen/detail_page.dart';

List<GameStore> savedGames = [];

class HomePage extends StatefulWidget {
  final String username;

  const HomePage({super.key, required this.username});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Welcome, ${widget.username}!',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        automaticallyImplyLeading: false,
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black,
        
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: gameList.length,
        itemBuilder: (context, index) {
          final game = gameList[index];
          final isSaved = savedGames.contains(game);

          return Card(
            margin: const EdgeInsets.only(bottom: 16.0),
            shape: RoundedRectangleBorder(
              side: BorderSide(color: Colors.grey.shade300, width: 1),
              borderRadius: BorderRadius.circular(4.0),
            ),
            elevation: 0,
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        DetailPage(game: game, username: widget.username),
                  ),
                );
              },
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 80,
                      height: 110,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        image: DecorationImage(
                          image: NetworkImage(game.imageUrls[0]),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    // Detail Film
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${game.name} ',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${game.price} ',
                            style: const TextStyle(fontSize: 14),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: Icon(
                        isSaved ? Icons.star : Icons.star_border,
                        color: isSaved ? Colors.yellow : Colors.grey,
                      ),
                      onPressed: () {
                        setState(() {
                          if (isSaved) {
                            savedGames.remove(game);
                          } else {
                            savedGames.add(game);
                            // SnackBar(
                            //   content: Text('Berhasil disimpan'),
                            //   backgroundColor: Colors.green,
                            // );
                          }
                        });
                        // SnackBar(
                        //   content: Text(isSaved ? 'Berhasil!' : 'Gagal!'),
                        //   backgroundColor: isSaved ? Colors.green : Colors.red,
                        // );
                      },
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
