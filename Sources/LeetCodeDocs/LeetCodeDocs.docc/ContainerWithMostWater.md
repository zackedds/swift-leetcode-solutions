# ``ContainerWithMostWater``

Container With Most Water

@Metadata {
    @PageColor(orange)
}

## Intuition

We place pointers at the beginning and end of the array. The area is limited by the shorter line. To potentially find a larger area, we must move the pointer of the shorter line inward, hoping to find a taller line to compensate for the reduced width.

---

## Complexity Analysis

- **Time Complexity**: `O(n)`
- **Space Complexity**: `O(1)`

---

## Solution

```swift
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
```
