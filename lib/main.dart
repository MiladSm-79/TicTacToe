import 'package:flutter/material.dart';
import 'package:tictactoe/Defaults.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: TicTacToeGame(),
  ));
}

class TicTacToeGame extends StatefulWidget {
  const TicTacToeGame({super.key});

  @override
  State<TicTacToeGame> createState() => _TicTacToeGameState();
}

class _TicTacToeGameState extends State<TicTacToeGame> {
  List<String> board = List.filled(9, '');
  List<Icon?> icons = List.filled(9, null);
  int playedRounds = 0;
  String winner = '';
  int player1Score =0;
  int player2Score =0;

  final List<List<int>> winConditions = [
    [0, 1, 2],
    [3, 4, 5],
    [6, 7, 8],
    [0, 3, 6],
    [1, 4, 7],
    [2, 5, 8],
    [0, 4, 8],
    [2, 4, 6],
  ];

  void handleTap(int index) {
    if (board[index] != '' || winner != '') return;

    setState(() {
      int player = playedRounds % 2 == 0 ? 1 : 2;
      board[index] = player.toString();
      icons[index] =
          player == 1 ? const Icon(Icons.circle,size: 50) : const Icon(Icons.close,size: 50,);
      playedRounds++;
    });

    checkGameState();
  }

  void checkGameState() {
    for (var condition in winConditions) {
      String a = board[condition[0]];
      String b = board[condition[1]];
      String c = board[condition[2]];

      if (a != '' && a == b && b == c) {
        winner = a;
        winner == "1" ? player1Score++ : player2Score++;
        showEndDialog("Player $winner Won!");
        return;
      }
    }

    if (playedRounds == 9 && winner == '') {
      showEndDialog("It's a Draw!");
    }
  }

  void showEndDialog(String message) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(message),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              resetGame();
            },
            child: const Text("Play Again"),
          ),
        ],
      ),
    );
  }

  void resetGame() {
    setState(() {
      board = List.filled(9, '');
      icons = List.filled(9, null);
      playedRounds = 0;
      winner = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 24),
            Text("Tic Tac Toe Game ! ",
                style: TextStyle(
                    color: const Color.fromARGB(255, 196, 196, 195),
                    fontFamily: Defaults.DefaultFont,
                    fontSize: 30,
                    fontWeight: FontWeight.bold)),
            const SizedBox(height: 80),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: 9,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () => handleTap(index),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.blueAccent,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Center(
                        child: icons[index],
                      ),
                    ),
                  );
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    children: [
                      Text("Player 1 Score : $player1Score",
                          style: TextStyle(
                              color: const Color.fromARGB(255, 196, 196, 195),
                              fontFamily: Defaults.DefaultFont,
                              fontSize: 18)),
                       Text("Player 2 Score : $player2Score",
                          style: TextStyle(
                              color: const Color.fromARGB(255, 196, 196, 195),
                              fontFamily: Defaults.DefaultFont,
                              fontSize: 18)),
                    ],
                  ),
                ),
                TextButton(
                    onPressed: resetGame,
                    child: Text(
                      "Restart Game ",
                      style: TextStyle(
                          color: const Color.fromARGB(255, 196, 196, 195),
                          fontFamily: Defaults.DefaultFont,
                          fontSize: 24),
                    )),
              ],
            )
          ],
        ),
      ),
    );
  }
}
