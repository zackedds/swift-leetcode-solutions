# ``ReverseInteger``

Reverse Integer

@Metadata {
    @PageColor(orange)
}

## Intuition

We can peel off the last digit of the number using modulo `10` and append it to a result variable. We must carefully check for 32-bit integer overflow. In Swift, we handle the sign logic manually and check bounds at the end.

---

## Complexity Analysis

- **Time Complexity**: `O(log(x))`
- **Space Complexity**: `O(1)`

---

## Solution

```swift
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
```
