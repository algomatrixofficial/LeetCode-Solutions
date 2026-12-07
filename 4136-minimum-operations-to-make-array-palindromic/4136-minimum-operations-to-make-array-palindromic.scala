/*
Brute Force

object Solution {
    def minOperations(nums: Array[Int]): Int = {
        var a = nums.clone()
        val n = a.length
        var ops = 0
        var i = 0
        while ({ i = 0; while (i < n / 2 && a(i) == a(n - 1 - i)) i += 1; i < n / 2 }) {
            val x = a(i)
            val y = a(n - 1 - i)
            a = a.map(v => if (v == x) y else v)
            ops += 1
        }
        ops
    }
}
*/

/*
Better Approach

object Solution {
    def minOperations(nums: Array[Int]): Int = {
        val n = nums.length
        val adj = scala.collection.mutable.HashMap[Int, List[Int]]()
        for (i <- 0 until n / 2) {
            val x = nums(i)
            val y = nums(n - 1 - i)
            if (x != y) {
                adj(x) = y :: adj.getOrElse(x, Nil)
                adj(y) = x :: adj.getOrElse(y, Nil)
            }
        }
        val seen = scala.collection.mutable.HashSet[Int]()
        var ops = 0
        for (start <- adj.keys if !seen.contains(start)) {
            seen += start
            var stack = List(start)
            var size = 0
            while (stack.nonEmpty) {
                val v = stack.head
                stack = stack.tail
                size += 1
                for (w <- adj(v) if !seen.contains(w)) {
                    seen += w
                    stack = w :: stack
                }
            }
            ops += size - 1
        }
        ops
    }
}
*/

object Solution {
    def minOperations(nums: Array[Int]): Int = {
        val parent = scala.collection.mutable.HashMap[Int, Int]()
        def find(start: Int): Int = {
            var x = start
            if (!parent.contains(x)) parent(x) = x
            while (parent(x) != x) {
                parent(x) = parent(parent(x))
                x = parent(x)
            }
            x
        }
        val n = nums.length
        var ops = 0
        for (i <- 0 until n / 2) {
            val a = find(nums(i))
            val b = find(nums(n - 1 - i))
            if (a != b) {
                parent(a) = b
                ops += 1
            }
        }
        ops
    }
}
