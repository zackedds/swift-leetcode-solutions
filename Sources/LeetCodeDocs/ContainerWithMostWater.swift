import Foundation

/// LeetCode #11 • Medium • Two Pointers
public struct ContainerWithMostWater {
    
    /// Solves the Container With Most Water problem.
    /// - Complexity:
    ///   - Time: `O(n)`
    ///   - Space: `O(1)`
    public static func solve(_ height: [Int]) -> Int {
    var left = 0
    var right = height.count - 1
    var maxVolume = 0
    while left < right {
        maxVolume = max(maxVolume, min(height[left], height[right]) * (right - left))
        if height[left] > height[right] {
            right -= 1
        } else {
            left += 1
        }
    }
    return maxVolume
}
}
