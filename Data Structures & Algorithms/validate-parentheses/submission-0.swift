class Solution {
    func isValid(_ s: String) -> Bool {
        var stack: [Character] = [Character]()
    
    let bracketSet: [Character: Character] =  [
        "}": "{",
        ")": "(",
        "]": "["
    ]
    
    for char in s {
        if char == "(" || char == "{" || char == "[" {
            stack.append(char)
        }else {
            if stack.last != bracketSet[char] {
                return false
            }
            stack.removeLast()
        }
    }
    
    return stack.isEmpty

    }
}
