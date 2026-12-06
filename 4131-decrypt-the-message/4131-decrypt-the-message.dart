/*
Brute Force

class Solution {
  String decryptMessage(String s) {
    final words = <String>[];
    for (final token in s.split(' ')) {
      final parts = token.split('#');
      final key = int.parse(parts[1]) % 26;
      final letters = parts[0].codeUnits.toList();
      for (var i = 0; i < letters.length; i++) {
        for (var step = 0; step < key; step++) {
          letters[i] = letters[i] == 97 ? 122 : letters[i] - 1;
        }
      }
      words.add(String.fromCharCodes(letters));
    }
    return words.join(' ');
  }
}
*/

/*
Better Approach

class Solution {
  String decryptMessage(String s) {
    return s.split(' ').map((token) {
      final parts = token.split('#');
      final shift = int.parse(parts[1]) % 26;
      return String.fromCharCodes(parts[0].codeUnits.map((c) => 97 + (c - 97 - shift + 26) % 26));
    }).join(' ');
  }
}
*/

class Solution {
  String decryptMessage(String s) {
    final result = StringBuffer();
    final n = s.length;
    var i = 0;
    var first = true;
    while (i < n) {
      final start = i;
      while (s.codeUnitAt(i) != 35) i++;
      final end = i++;
      var shift = 0;
      while (i < n && s.codeUnitAt(i) != 32) {
        shift = (shift * 10 + s.codeUnitAt(i) - 48) % 26;
        i++;
      }
      if (!first) result.write(' ');
      first = false;
      for (var j = start; j < end; j++) {
        result.writeCharCode(97 + (s.codeUnitAt(j) - 97 - shift + 26) % 26);
      }
      i++;
    }
    return result.toString();
  }
}
