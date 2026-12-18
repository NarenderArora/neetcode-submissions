class Solution {
    func groupAnagrams(_ strs: [String]) -> [[String]] {
        var anagramMap = [String: [String]]()
        
        for word in strs {
            let sortedWord = String(word.sorted())
            anagramMap[sortedWord, default: []].append(word)
        }
        
        return Array(anagramMap.values)
    }
}