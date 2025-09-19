class GameState {
  List<String> board = List.filled(9, '');
  String currentPlayer = 'X';
  String result = '';
  List<int> winningCells = [];

  bool makeMove(int index) {
    if (board[index].isEmpty && result.isEmpty) {
      board[index] = currentPlayer;
      if (checkWin()) {
        result = 'Player $currentPlayer Wins!';
        return true;
      }
      if (board.every((cell) => cell.isNotEmpty)) {
        result = 'Draw!';
        return true;
      }
      currentPlayer = currentPlayer == 'X' ? 'O' : 'X';
      return true;
    }
    return false;
  }

  bool checkWin() {
    const winningCombinations = [
      [0, 1, 2], [3, 4, 5], [6, 7, 8], // Rows
      [0, 3, 6], [1, 4, 7], [2, 5, 8], // Columns
      [0, 4, 8], [2, 4, 6], // Diagonals
    ];

    for (var combo in winningCombinations) {
      if (board[combo[0]].isNotEmpty &&
          board[combo[0]] == board[combo[1]] &&
          board[combo[1]] == board[combo[2]]) {
        winningCells = combo;
        return true;
      }
    }
    return false;
  }
}