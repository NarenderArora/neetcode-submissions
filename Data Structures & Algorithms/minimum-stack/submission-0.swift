class MinStack {

    var stack: [Int] = [Int]()
    init() {
      
    }

    func push(_ val: Int) {
        stack.append(val)
    }

    func pop() {
        stack.popLast()
    }

    func top() -> Int {
        stack.isEmpty ? 0 : stack.last!
    }

    func getMin() -> Int {
        stack.isEmpty ? 0 : stack.min()!
    }
}
