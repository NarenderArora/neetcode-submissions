class Solution {
    func getConcatenation(_ nums: [Int]) -> [Int] {
        var output = nums
        for digit in nums {
            output.append(digit)
        }
        return output
    }
}
