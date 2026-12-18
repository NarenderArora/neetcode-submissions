class Solution {
    func trap(_ height: [Int]) -> Int {
    guard height.count >= 3 else { return 0 }
    
    var left = 0
    var right = height.count - 1
    var leftMax = height[left]
    var rightMax = height[right]
    var totalWater = 0
    
    // Pointers meet in exactly (count - 1) steps
    for _ in 0..<(height.count - 1) {
        if leftMax < rightMax {
            left += 1
            leftMax = max(leftMax, height[left])
            totalWater += leftMax - height[left]
        } else {
            right -= 1
            rightMax = max(rightMax, height[right])
            totalWater += rightMax - height[right]
        }
    }
    
    return totalWater
}
}
