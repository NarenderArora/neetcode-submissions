class Solution {
    func productExceptSelf(_ nums: [Int]) -> [Int] {
    let n = nums.count
    guard n > 0 else { return [] }
    
    var output = Array(repeating: 1, count: n)
    
    // 1. Prefix products: output[i] = product of nums[0..<i]
    var prefix = 1
    for i in 0..<n {
        output[i] = prefix
        prefix *= nums[i]
    }
    
    // 2. Suffix products: multiply by product of nums[(i + 1)..<n]
    var suffix = 1
    for i in stride(from: n - 1, through: 0, by: -1) {
        output[i] *= suffix
        suffix *= nums[i]
    }
    
    return output
}
}
