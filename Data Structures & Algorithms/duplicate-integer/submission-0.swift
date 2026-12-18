class Solution {
    func hasDuplicate(_ nums: [Int]) -> Bool {
      
    var numbers = [Int]()
    
    for digit in nums {
        if numbers.contains(digit) {
            return true
        }else{
            numbers.append(digit)
        }
    }
    
    return false
}
}
