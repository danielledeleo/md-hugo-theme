---
title: Code Examples
description: Code highlighting shortcode examples
---

## Highlighted Code Blocks

The highlight shortcode converts to standard fenced code blocks.

{{<highlight go>}}
package main

import "fmt"

func main() {
    fmt.Println("Hello, World!")
}
{{</highlight>}}

{{<highlight python>}}
def greet(name: str) -> str:
    """Return a greeting message."""
    return f"Hello, {name}!"

if __name__ == "__main__":
    print(greet("World"))
{{</highlight>}}

{{<highlight bash>}}
#!/bin/bash
echo "Building site..."
hugo --theme md-hugo-theme --destination output
{{</highlight>}}

## Standard Markdown Code

Standard fenced code blocks pass through unchanged:

```javascript
const greet = (name) => `Hello, ${name}!`;
console.log(greet("World"));
```
