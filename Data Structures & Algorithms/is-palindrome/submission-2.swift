class Solution {
    func isPalindrome(_ s: String) -> Bool {
    let result = s.lowercased().filter { $0.isLetter || $0.isNumber }
    return result == String(result.reversed())
}
}
