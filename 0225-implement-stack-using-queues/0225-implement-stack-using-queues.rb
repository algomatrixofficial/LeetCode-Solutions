=begin
Brute Force

class MyStack
    def initialize()
        @q1 = []
        @q2 = []
    end

    def push(x)
        @q1.push(x)
    end

    def pop()
        @q2.push(@q1.shift) while @q1.size > 1
        last = @q1.shift
        @q1, @q2 = @q2, @q1
        last
    end

    def top()
        @q2.push(@q1.shift) while @q1.size > 1
        last = @q1.shift
        @q2.push(last)
        @q1, @q2 = @q2, @q1
        last
    end

    def empty()
        @q1.empty?
    end
end
=end

=begin
Better Approach

class MyStack
    def initialize()
        @q1 = []
        @q2 = []
    end

    def push(x)
        @q2.push(x)
        @q2.push(@q1.shift) until @q1.empty?
        @q1, @q2 = @q2, @q1
    end

    def pop()
        @q1.shift
    end

    def top()
        @q1.first
    end

    def empty()
        @q1.empty?
    end
end
=end

class MyStack
    def initialize()
        @q = []
    end

    def push(x)
        @q.push(x)
        (@q.size - 1).times { @q.push(@q.shift) }
    end

    def pop()
        @q.shift
    end

    def top()
        @q.first
    end

    def empty()
        @q.empty?
    end
end
