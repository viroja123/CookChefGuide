import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import '../models/dummy_data.dart';
import '../providers/favorites_manager.dart';

class RecipeDetailScreen extends StatefulWidget {
  final Recipe recipe;

  const RecipeDetailScreen({super.key, required this.recipe});

  @override
  State<RecipeDetailScreen> createState() => _RecipeDetailScreenState();
}

class _RecipeDetailScreenState extends State<RecipeDetailScreen> {
  final FlutterTts flutterTts = FlutterTts();
  bool _isPlaying = false;

  @override
  void initState() {
    super.initState();
    initTts();
  }

  Future<void> initTts() async {
    await flutterTts.setLanguage("en-US");
    await flutterTts.setPitch(1.0);

    flutterTts.setCompletionHandler(() {
      if (mounted) {
        setState(() {
          _isPlaying = false;
        });
      }
    });
  }

  Future<void> _speakRecipe() async {
    setState(() => _isPlaying = true);

    String textToSpeak = 'Recipe for ${widget.recipe.title}. ';
    textToSpeak += 'Ingredients: ';
    for (var i in widget.recipe.ingredients) {
      textToSpeak += '$i, ';
    }
    textToSpeak += 'Steps: ';
    for (var i = 0; i < widget.recipe.steps.length; i++) {
      textToSpeak += 'Step ${i + 1}, ${widget.recipe.steps[i]}. ';
    }

    await flutterTts.speak(textToSpeak);
  }

  Future<void> _stopSpeaking() async {
    await flutterTts.stop();
    setState(() => _isPlaying = false);
  }

  @override
  void dispose() {
    flutterTts.stop();
    super.dispose();
  }

  Widget buildSectionTitle(BuildContext context, String title) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: Text(
        title,
        style: Theme.of(
          context,
        ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget buildContainer(Widget child) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(10),
      ),
      margin: const EdgeInsets.all(10),
      padding: const EdgeInsets.all(10),
      height: 200,
      width: double.infinity,
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.recipe.title),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: Icon(_isPlaying ? Icons.stop_circle : Icons.play_circle_fill),
            onPressed: _isPlaying ? _stopSpeaking : _speakRecipe,
            tooltip: 'Read Recipe Aloud',
          ),
          ValueListenableBuilder<List<String>>(
            valueListenable: favoritesManager.favoriteIdsNotifier,
            builder: (context, favoriteIds, _) {
              final isFavorite = favoriteIds.contains(widget.recipe.id);
              return IconButton(
                icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
                color: isFavorite ? Colors.red : null,
                onPressed: () {
                  favoritesManager.toggleFavorite(widget.recipe.id);
                },
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: 300,
              width: double.infinity,
              child: Image.asset(widget.recipe.imageUrl, fit: BoxFit.cover),
            ),
            buildSectionTitle(context, 'Ingredients'),
            buildContainer(
              ListView.builder(
                itemCount: widget.recipe.ingredients.length,
                itemBuilder: (ctx, index) => Card(
                  color: Colors.orangeAccent,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 5,
                      horizontal: 10,
                    ),
                    child: Text(
                      widget.recipe.ingredients[index],
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
            ),
            buildSectionTitle(context, 'Steps'),
            buildContainer(
              ListView.builder(
                itemCount: widget.recipe.steps.length,
                itemBuilder: (ctx, index) => Column(
                  children: [
                    ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.orange,
                        child: Text('# ${(index + 1)}'),
                      ),
                      title: Text(widget.recipe.steps[index]),
                    ),
                    const Divider(),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 50),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.orange.shade800,
        foregroundColor: Colors.white,
        onPressed: _isPlaying ? _stopSpeaking : _speakRecipe,
        icon: Icon(_isPlaying ? Icons.stop : Icons.volume_up),
        label: Text(_isPlaying ? 'Stop Reading' : 'Read Aloud'),
      ),
    );
  }
}
