class Solution {
    func twoSum(_ numbers: [Int], _ target: Int) -> [Int] {
   var dictionary: [Int: Int] = [Int:Int]()
    for (index,digit) in numbers.enumerated() {
        var remainingNumber = target - digit
        if let previousIndex =  dictionary[remainingNumber]{
            return[previousIndex+1, index+1]
        }else{
            dictionary[digit] = index
        }
        
    }
    return []
}
}
