import Foundation

/// LeetCode #3 • Medium • Sliding Window
public struct LongestSubstringWithoutRepeatingCharacters {
    
    /// Solves the Longest Substring Without Repeating Characters problem.
    /// - Complexity:
    ///   - Time: `O(n)`
    ///   - Space: `O(k) where k is the size of the charset`
    public static func solve(_ s: String) -> Int {
    let sArray: [Character] = Array(s)
    var maxSubstring = 0
    var left = 0
    var window: Set<Character> = Set()
    for (right, char) in s.enumerated() {
        if window.contains(char) {
            while window.contains(char) {
                let leftChar: Character = sArray[left]
                window.remove(leftChar)
                left += 1
            }
        }
        window.insert(char)
        maxSubstring = max(maxSubstring, right-left+1)
    }
    return maxSubstring
}
}
