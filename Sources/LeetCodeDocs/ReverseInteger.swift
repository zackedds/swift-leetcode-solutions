import Foundation

/// LeetCode #7 • Medium • Math
public struct ReverseInteger {
    
    /// Solves the Reverse Integer problem.
    /// - Complexity:
    ///   - Time: `O(log(x))`
    ///   - Space: `O(1)`
    public static func solve(_ x: Int) -> Int {
    let negative: Bool = x < 0
    var val: Int = x
    if negative { val *= -1 }
    var result = 0

    while val >= 1 {
        let digit = val % 10 
        val /= 10
        result *= 10
        result += digit
    }
    
    if negative { result *= -1 }
    
    if Int32.min <= result && result <= Int32.max {
        return result
    } else { return 0 }
}
}
