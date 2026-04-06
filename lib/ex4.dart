import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: Game()));

class Game extends StatefulWidget {
  const Game({super.key});

  @override
  State<Game> createState() => _GameState();
}

class _GameState extends State<Game> {
  final List<String> b = List.filled(9, '');
  bool xTurn = true;
  String res = '';

  void tap(int i) {
    if (b[i] != '' || res != '') return;

    setState(() {
      b[i] = xTurn ? 'X' : 'O';
      xTurn = !xTurn;
      check();
    });
  }

  void check() {
    final wins = [
      [0, 1, 2],
      [3, 4, 5],
      [6, 7, 8],
      [0, 3, 6],
      [1, 4, 7],
      [2, 5, 8],
      [0, 4, 8],
      [2, 4, 6],
    ];

    for (final p in wins) {
      if (b[p[0]] != '' && b[p[0]] == b[p[1]] && b[p[1]] == b[p[2]]) {
        res = '${b[p[0]]} Wins!';
        return;
      }
    }

    if (!b.contains('')) {
      res = 'Draw!';
    }
  }

  void reset() {
    setState(() {
      for (var i = 0; i < b.length; i++) {
        b[i] = '';
      }
      xTurn = true;
      res = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tic Tac Toe')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: GridView.builder(
                itemCount: 9,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3),
                itemBuilder: (_, i) => GestureDetector(
                  onTap: () => tap(i),
                  child: Card(
                    child: Center(
                      child: Text(
                        b[i],
                        style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Text(res.isEmpty ? (xTurn ? 'Turn: X' : 'Turn: O') : res, style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 8),
            ElevatedButton(onPressed: reset, child: const Text('Reset')),
          ],
        ),
      ),
    );
  }
}
