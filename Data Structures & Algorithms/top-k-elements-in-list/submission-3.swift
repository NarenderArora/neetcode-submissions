class Solution {
    func topKFrequent(_ nums: [Int], _ k: Int) -> [Int] {

    var freqDict = [Int: Int]()
    var output = [Int]()
    
    for digit in nums {
        freqDict[digit, default: 0] += 1
    }
    
    
    let sortedFreqDict = freqDict.sorted {$0.value > $1.value}
    
    for digit in sortedFreqDict {
        if output.count < k {
            output.append(digit.key)
        }
        else{
            break
        }
    }
    
    return output
}
}
