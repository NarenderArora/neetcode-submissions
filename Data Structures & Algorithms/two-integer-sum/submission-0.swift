class Solution {
    func twoSum(_ nums: [Int], _ target: Int) -> [Int] {
    var dictionary = [Int: Int]()
    for (index,digit) in nums.enumerated() {
        var reminder = target - digit
        
        if let previousIndex = dictionary[reminder]{
            return [previousIndex,index]
        }
        dictionary[digit] = index
    }
    return []
}
}
