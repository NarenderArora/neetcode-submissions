class Solution {
    func hasDuplicate(_ nums: [Int]) -> Bool {

    var set = Set(nums)
    return set.count != nums.count
}
}
