class Solution {
    func twoSum(_ nums: [Int], _ target: Int) -> [Int] {

    var dictionary:[Int: Int] = [Int: Int]()
    for (index,digit) in nums.enumerated() {
        let reminder = target - digit
        if let previousIndex = dictionary[reminder] {
            return [previousIndex, index]
        }else{
            dictionary[digit] = index
        }
    }
    return []
}
}
