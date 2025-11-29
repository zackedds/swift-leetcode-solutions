# ``LongestSubstringWithoutRepeatingCharacters``

Longest Substring Without Repeating Characters

@Metadata {
    @PageColor(orange)
}

## Intuition

We use a **Sliding Window** technique with `left` and `right` pointers. We expand `right` to include characters, but if we encounter a duplicate (checked via a Set), we increment `left` and remove characters until the window is valid again.

---

## Complexity Analysis

- **Time Complexity**: `O(n)`
- **Space Complexity**: `O(k) where k is the size of the charset`

---

## Solution

```swift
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
```
