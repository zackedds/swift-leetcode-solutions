import Foundation

/// LeetCode #2 • Medium • Linked Lists
public struct AddTwoNumbers {
    
    /// Solves the Add Two Numbers problem.
    /// - Complexity:
    ///   - Time: `O(max(m, n))`
    ///   - Space: `O(max(m, n))`
    // Definition for singly-linked list.
public class ListNode {
    public var val: Int
    public var next: ListNode?
    public init() { self.val = 0; self.next = nil; }
    public init(_ val: Int) { self.val = val; self.next = nil; }
    public init(_ val: Int, _ next: ListNode?) { self.val = val; self.next = next; }
}

public static func solve(_ l1: ListNode?, _ l2: ListNode?) -> ListNode? {
    var list1: ListNode? = l1
    var list2: ListNode? = l2

    var current: ListNode? = ListNode()
    let head: ListNode? = current

    var carry: Int = 0

    while list1 != nil || list2 != nil || carry != 0 {
        let val1 = list1?.val ?? 0
        let val2 = list2?.val ?? 0

        let totalSum = val1 + val2 + carry
        let currentSum = totalSum % 10
        carry = totalSum / 10

        current?.next = ListNode(currentSum)
        current = current?.next

        list1 = list1?.next
        list2 = list2?.next
    }

    return head?.next
}
}
