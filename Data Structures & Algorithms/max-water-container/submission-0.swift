class Solution {
 func maxArea(_ heights: [Int]) -> Int {
    var left: Int = 0
    var right: Int = heights.count - 1
    var maxWaterTotal: Int = 0
    
    for index in stride(from: 0, to: heights.count - 1, by: 1) {
        let width = right - left
        let currentHeight = min(heights[left], heights[right])
        maxWaterTotal = max(maxWaterTotal,currentHeight * width)
        
        if heights[left] < heights[right] {
            left += 1
        }else {
            right -= 1
        }
 
    }
    
 return maxWaterTotal
}
    
}
