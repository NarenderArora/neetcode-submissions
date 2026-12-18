class Solution {
    func topKFrequent(_ nums: [Int], _ k: Int) -> [Int] {
    var frequency = [Int: Int]()
    var topkFrequency = [Int]()
    for digit in nums {
        frequency[digit, default: 0] += 1
    }
    let sortedfreq = frequency.sorted {$0.value > $1.value}
    
    for item in sortedfreq {
        if topkFrequency.count < k {
            topkFrequency.append(item.key)
        } else {
            break
        }
    }
    return topkFrequency
    }
}