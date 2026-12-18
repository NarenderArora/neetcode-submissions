class Solution {
    func groupAnagrams(_ strs: [String]) -> [[String]] {
   var  groupAnagram = [String: [String]]()

   for word in strs {
       let sortedWord = String(word.sorted())
       groupAnagram[sortedWord, default: []].append(word)
   }
  
    return Array(groupAnagram.values)
}
}
