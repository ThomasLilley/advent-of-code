void main() {
  List<String> program = ''.split('').toList();
  List<String> waypoints = 'roygbv'.split('').toList();

  int travelled = 0;
  int pointer = 0;

  for (String instruction in program) {
    int stepCounter = 0;

    if (waypoints[pointer] == instruction) {
      travelled += 6;
      continue;
    } else {
      while (waypoints[pointer] != instruction) {
        stepCounter++;
        if (stepCounter > 6) throw 'overflow';
        pointer = pointer.increment;
      }

      travelled += stepCounter;
    }
  }

  print('part 1: $travelled');

  /////////PART2

  List<String> sortOrder = 'rvbgyo'.split('').toList();
  List<String> sortedProgram = [];
  List<String> testProgram = 'groovyyoyo'.split('').toList();

  for (String letter in sortOrder) {
    for (String instruction in program) {
      if (instruction == letter) sortedProgram.add(instruction);
    }
  }

  travelled = 0;
  pointer = 0;

  for (String instruction in sortedProgram) {
    int stepCounter = 0;

    if (waypoints[pointer] == instruction) {
      travelled += 6;
      continue;
    } else {
      while (waypoints[pointer] != instruction) {
        stepCounter++;
        if (stepCounter > 6) throw 'overflow';
        pointer = pointer.increment;
      }

      travelled += stepCounter;
    }
  }

  print('part 2: $travelled');
}

extension IntExt on int {
  int get increment => this + 1 == 6 ? 0 : this + 1;
}
