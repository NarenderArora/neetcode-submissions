class Solution {
    func isAnagram(_ s: String, _ t: String) -> Bool {
    guard s.count == t.count else {
        return false
    }
    var frequencyDict = [Character: Int]()
    
    for char in s {
        frequencyDict[char, default: 0] += 1
    }
    print(frequencyDict)
    
    for char in t {
        guard let currentCount = frequencyDict[char], currentCount > 0  else {
            return false
        }
        
        frequencyDict[char] = currentCount - 1
        
    }
    return true
}
}
