# ``TwoSum``

Two Sum

@Metadata {
    @PageColor(green)
}

## Intuition

The brute force approach takes `O(n^2)`. We optimize this by trading space for time using a Hash Map (Dictionary) to store values and their indices. This allows us to check for the complement (`target - current`) in `O(1)` time.

---

## Complexity Analysis

- **Time Complexity**: `O(n)`
- **Space Complexity**: `O(n)`

---

## Solution

```swift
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
```
