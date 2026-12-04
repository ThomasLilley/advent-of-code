import 'dart:io';

List<List<String>> input = [];

void main() {
  readFile();
  solution();
}

void readFile() {
  input = File('2026/day-3/input.txt').readAsStringSync().split('\n').toList().map((e) => e.split('')).toList();
}

void solution() {
  int inputSquareSize = input.first.length;
  int squareTotal = 0;
  int rotatedSquareTotal = 0;

  for (int kernel = 1; kernel < inputSquareSize; kernel++) {
    for (int row = 0; row < inputSquareSize - kernel; row++) {
      for (int column = 0; column < inputSquareSize - kernel; column++) {
        if (checkForSquare(row, column, kernel)) {
          squareTotal++;
        }
        for (int rotationOffset = 1; rotationOffset < kernel; rotationOffset++) {
          if (checkForRotatedSquare(row, column, kernel, rotationOffset)) {
            rotatedSquareTotal++;
          }
        }
      }
    }
  }
  print('Part 1: $squareTotal');
  print('Part 2: ${squareTotal + rotatedSquareTotal}');
}

bool checkForSquare(int row, int column, int kernel) {
  //x,y
  if (input[row][column] != '#') return false;
  //x, y+k
  if (input[row][column + kernel] != '#') return false;
  //x+k, y
  if (input[row + kernel][column] != '#') return false;
  //x+k, y+k
  if (input[row + kernel][column + kernel] != '#') return false;
  return true;
}

bool checkForRotatedSquare(int row, int column, int kernel, int rotationOffset) {
  //x,y+r
  if (input[row][column + rotationOffset] != '#') return false;
  //x+r, y+k
  if (input[row + rotationOffset][column + kernel] != '#') return false;
  //x+k-r, y
  if (input[row + kernel - rotationOffset][column] != '#') return false;
  //x+k, y+k-r
  if (input[row + kernel][column + kernel - rotationOffset] != '#') return false;
  return true;
}
