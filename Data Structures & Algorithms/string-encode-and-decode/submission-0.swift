class Solution {

    func encode(_ strs: [String]) -> String {
        var encoded = ""
        for str in strs {
            encoded += "\(str.count)#\(str)"
        }
        return encoded
    }

    func decode(_ str: String) -> [String] {
        var res = [String]()
        var i = str.startIndex
        
        while i < str.endIndex {
            if let delimiterIndex = str[i...].firstIndex(of: "#") {
                let lenStr = str[i..<delimiterIndex]
                let len = Int(lenStr)!
                let strStart = str.index(after: delimiterIndex)
                let strEnd = str.index(strStart, offsetBy: len)
                res.append(String(str[strStart..<strEnd]))
                i = strEnd
            }
        }
        return res
    }
}