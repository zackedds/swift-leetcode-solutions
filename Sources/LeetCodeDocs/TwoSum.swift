import Foundation

/// LeetCode #1 • Easy • Arrays & Hashing
public struct TwoSum {
    
    /// Solves the Two Sum problem.
    /// - Complexity:
    ///   - Time: `O(n)`
    ///   - Space: `O(n)`
    public static func solve(_ nums: [Int], _ target: Int) -> [Int] {
    var indexLookup: [Int:Int] = [:]
    
    for (i, num) in nums.enumerated() {
        if let numPairIndex = indexLookup[target-num] {
            return [numPairIndex, i]
        } else {
            indexLookup[num] = i
        }
    }

    return []
}
}
