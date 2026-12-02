void main() {
  List<String> input = ''.split('\n').toList();

  Map<String, int> count = {};

  for (String item in input) {
    count.putIfAbsent(item, () => 0);
    count.update(item, (e) => e + 1);
  }

  final big = count.keys
      .where((e) => count[e]! > 5)
      .toList()
      .map<int>((e) => int.parse(e))
      .toList()
      .reduce((a, b) => a * b);

  final small = count.keys
      .where((e) => count[e]! < 3)
      .toList()
      .map<int>((e) => int.parse(e))
      .toList()
      .reduce((a, b) => a * b);

  print("Part 1: $big\nPart 2: $small");
}
