import 'dart:io';

List<String> input = [];

void main() {
  readFile();
  solutionOne();
  solutionTwo();
}

void readFile() {
  input = File('2015/day-7/advent15-07-input.txt').readAsStringSync().split("\n");
}

void solutionOne() {
  Map<String, int> wires = {};

  for (String str in input) {
    List<String> instruction = str.split(' ');

    print('IN $wires\n-------');

    if (instruction.length == 3) {
      bool isInt = int.tryParse(instruction[0]) != null;
      if (isInt) {
        int result = int.parse(instruction[0]);
        if (result.isNegative) result = result + 65536;
        wires.putIfAbsent(instruction[2], () => result);
      } else {
        wires.putIfAbsent(instruction[0], () => 0);
        wires.putIfAbsent(instruction[2], () => 0);
        int result = wires[instruction[0]]!;
        if (result.isNegative) result = result + 65536;
        wires.putIfAbsent(instruction[2], () => result);
      }
    }

    if (instruction.length == 4) {
      if (instruction[0] == 'NOT') {
        wires.putIfAbsent(instruction[1], () => 0);
        wires.putIfAbsent(instruction[3], () => 0);
        int a = wires[instruction[1]]!;
        int result = ~a;
        if (result.isNegative) result = result + 65536;
        wires.update(instruction[3], (e) => result);
      }
    }

    if (instruction.length == 5) {
      if (instruction[1] == 'AND') {
        wires.putIfAbsent(instruction[0], () => 0);
        wires.putIfAbsent(instruction[2], () => 0);
        wires.putIfAbsent(instruction[4], () => 0);
        int a = wires[instruction[0]]!;
        int b = wires[instruction[2]]!;

        int result = a & b;
        if (result.isNegative) result = result + 65536;
        wires.update(instruction[4], (e) => result);
      }
      if (instruction[1] == 'OR') {
        wires.putIfAbsent(instruction[0], () => 0);
        wires.putIfAbsent(instruction[2], () => 0);
        wires.putIfAbsent(instruction[4], () => 0);
        int a = wires[instruction[0]]!;
        int b = wires[instruction[2]]!;

        int result = a | b;
        if (result.isNegative) result = result + 65536;
        wires.update(instruction[4], (e) => result);
      }
      if (instruction[1] == 'LSHIFT' || instruction[1] == 'RSHIFT') {
        print(instruction);
        wires.putIfAbsent(instruction[0], () => 0);
        wires.putIfAbsent(instruction[4], () => 0);
        int a = wires[instruction[0]]!;
        int shift = int.parse(instruction[2]);
        int result = instruction[1] == 'LSHIFT' ? a << shift : a >> shift;
        if (result.isNegative) result = result + 65536;
        wires.update(instruction[4], (e) => result);
      }
    }
    print('OUT $wires\n-------\n----------');
  }
  print(wires);
}

void solutionTwo() {}
