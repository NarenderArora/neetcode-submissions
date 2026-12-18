class Solution {
    func isPalindrome(_ s: String) -> Bool {
   var result = ""
    for char in s {
        if char.isLetter || char.isNumber{
            result.append(char.lowercased())
        }
    }
  return result == String(result.reversed())
} 
}
