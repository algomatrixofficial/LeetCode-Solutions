/*
Brute Force

class Solution {
  int candyDistribution(int numAdults, int numChildren) {
    final adults = List<int>.filled(numAdults, 0);
    final children = List<int>.filled(numChildren, 0) + [1];
    var a = 0, c = 0;
    for (var t = 0;; t += 5) {
      var forKids = 8, forAdults = 4;
      final leftKids = children.length - c, leftAdults = adults.length - a;
      if (leftKids < forKids) forAdults += forKids - leftKids;
      if (leftAdults < forAdults) forKids += forAdults - leftAdults;
      for (var i = 0; i < forAdults && a < adults.length; i++) a++;
      for (var i = 0; i < forKids && c < children.length; i++) {
        if (children[c++] == 1) return t;
      }
    }
  }
}
*/

/*
Better Approach

import 'dart:math';

class Solution {
  int candyDistribution(int numAdults, int numChildren) {
    var adults = numAdults, kids = numChildren + 1;
    for (var t = 0;; t += 5) {
      final kidsGet = min(kids, 8 + max(0, 4 - adults));
      final adultsGet = min(adults, 4 + max(0, 8 - kids));
      if (kidsGet >= kids) return t;
      kids -= kidsGet;
      adults -= adultsGet;
    }
  }
}
*/

import 'dart:math';

class Solution {
  int candyDistribution(int numAdults, int numChildren) {
    final kids = numChildren + 1;
    final bags = min((kids + 7) ~/ 8, (kids + numAdults + 11) ~/ 12);
    return 5 * (bags - 1);
  }
}
