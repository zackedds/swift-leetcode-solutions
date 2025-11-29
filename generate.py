import json
import os

# CONFIGURATION
# Adjust these paths if your folders are named differently
SWIFT_OUTPUT_DIR = "Sources/LeetCodeDocs"
DOCC_OUTPUT_DIR = "Sources/LeetCodeDocs/LeetCodeDocs.docc"

# TEMPLATES
SWIFT_TEMPLATE = """import Foundation

/// LeetCode #{id} • {difficulty} • {topic}
public struct {struct_name} {{
    
    /// Solves the {title} problem.
    /// - Complexity:
    ///   - Time: `{time_complexity}`
    ///   - Space: `{space_complexity}`
    {code_snippet}
}}
"""

MARKDOWN_TEMPLATE = """# ``{struct_name}``

{title}

@Metadata {{
    @PageColor({color})
}}

## Intuition

{intuition}

---

## Complexity Analysis

- **Time Complexity**: `{time_complexity}`
- **Space Complexity**: `{space_complexity}`

---

## Solution

```swift
{code_snippet}
```
"""

def get_color(difficulty):
    """Returns the DocC page color based on difficulty."""
    if difficulty.lower() == "easy":
        return "green"
    if difficulty.lower() == "medium":
        return "orange"
    if difficulty.lower() == "hard":
        return "red"
    return "purple"  # Default


def to_pascal_case(text):
    """Removes special characters and spaces, capitalizes words.
    
    Example: "Valid Palindrome" -> "ValidPalindrome"
    """
    return "".join(x for x in text.title() if x.isalnum())


def main():
    # 1. Load Data
    with open("problems.json", "r") as f:
        problems = json.load(f)

    print(f"🚀 Found {len(problems)} problems to generate...")

    for p in problems:
        struct_name = to_pascal_case(p["title"])
        color = get_color(p["difficulty"])
        
        # Prepare Data Dictionary for Templates
        data = {
            "id": p["id"],
            "difficulty": p["difficulty"],
            "topic": p["topic"],
            "struct_name": struct_name,
            "title": p["title"],
            "time_complexity": p["time"],
            "space_complexity": p["space"],
            "code_snippet": p["code"],
            "intuition": p["intuition"],
            "color": color
        }

        # 2. Write Swift File
        swift_filename = f"{struct_name}.swift"
        swift_path = os.path.join(SWIFT_OUTPUT_DIR, swift_filename)
        
        os.makedirs(SWIFT_OUTPUT_DIR, exist_ok=True)
        with open(swift_path, "w") as f:
            f.write(SWIFT_TEMPLATE.format(**data))
        
        print(f"   ✅ Created Swift: {swift_filename}")

        # 3. Write Markdown File
        md_filename = f"{struct_name}.md"
        md_path = os.path.join(DOCC_OUTPUT_DIR, md_filename)
        
        os.makedirs(DOCC_OUTPUT_DIR, exist_ok=True)
        with open(md_path, "w") as f:
            f.write(MARKDOWN_TEMPLATE.format(**data))
            
        print(f"   ✅ Created DocC:  {md_filename}")

    print("\n🎉 Mass production complete! Don't forget to add the links to LeetCodeDocs.md!")


if __name__ == "__main__":
    main()