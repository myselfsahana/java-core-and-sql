## String

- Stores **text** (sequence of characters) → `String name = "Sahana";`
- It is a **class**, not a primitive (that's why capital **S**)
- Present in `java.lang` package → no import needed

### Two ways to create
```java
String s1 = "Hello";               // literal → stored in String pool
String s2 = new String("Hello");   // new → new object in heap
```

### Common methods
| Method              | Result for "Sahana" |
|---------------------|---------------------|
| `length()`          | 6                   |
| `charAt(0)`         | 'S'                 |
| `toUpperCase()`     | "SAHANA"            |
| `toLowerCase()`     | "sahana"            |
| `contains("han")`   | true                |
| `indexOf('h')`      | 2                   |
| `substring(0, 3)`   | "Sah"               |
| `replace('a', 'o')` | "Sohono"            |
| `equals("Sahana")`  | true                |

---

## String Pool

- A **special memory area inside the heap** for string literals
- If the same text already exists → **reused** (no new object)
- If not → **created** in the pool
- `new String()` → **skips the pool**, always creates a new object
- **Why:** to save memory (one copy shared by many variables)
- Example: like a library – if the book is there, everyone shares the same copy

### Step by step
```java
String a = "Java";               // not in pool → created
String b = "Java";               // already in pool → reused
String c = new String("Java");   // new object outside pool
```
```
String Pool:  [ "Java" ] ◀── a, b   (same object)
Heap:         [ "Java" ] ◀── c      (separate copy)
```

| Code                 | What happens         | Where             |
|----------------------|----------------------|-------------------|
| `"Java"` (1st time)  | New object created   | Pool              |
| `"Java"` (again)     | Reused, no new one   | Pool              |
| `new String("Java")` | Always new object    | Heap (not pool)   |

---

## == vs equals()

| Operator    | Compares        | Question       |
|-------------|-----------------|----------------|
| `==`        | Memory address  | Same object?   |
| `.equals()` | Content (text)  | Same text?     |

```java
a == b        // true  (same pool object)
a == c        // false (different objects)
a.equals(c)   // true  (same text)
```

- Always use `.equals()` to compare String text
- Ignore case → `equalsIgnoreCase()`

---

## Immutability

- **Immutable** = cannot be changed after creation
- Any "change" creates a **new String object**
- Original String stays the same
- Example: printed certificate – can't edit, must print a new one

### Step by step
```java
String s = "Hello";
s = s + " World";
```
```
Before:  s ──▶ [ "Hello" ]

After:         [ "Hello" ]          ← unchanged, still exists
         s ──▶ [ "Hello World" ]    ← new object
```

### Methods return a new String
```java
String s = "java";
s.toUpperCase();          // new object created, not saved
System.out.println(s);    // java (unchanged)

s = s.toUpperCase();      // save the new object
System.out.println(s);    // JAVA
```

### Why String is immutable
| Reason       | Meaning                                             |
|--------------|-----------------------------------------------------|
| Pool safety  | Shared strings can't be changed by one variable     |
| Security     | Passwords, URLs, file paths can't be changed        |
| Thread-safe  | Many threads can use the same String safely         |
| HashMap keys | Hash code calculated once and reused (fast)         |

### Downside
- Each change creates a new object → slow in loops
```java
String s = "";
for (int i = 1; i <= 5; i++) {
    s = s + i;   // creates 5 objects
}
```
- Use **StringBuilder** for many changes (mutable – changes same object)

| Point        | String               | StringBuilder          |
|--------------|----------------------|------------------------|
| Changeable?  | No (immutable)       | Yes (mutable)          |
| On change    | Creates new object   | Changes same object    |
| Use when     | Text rarely changes  | Text changes many times|

---

## Interview questions
- Is String primitive? → No, it's a class
- What is String pool? → Memory area in heap that stores and reuses literals
- Literal vs `new String()`? → Literal reused from pool, `new` always creates new object
- `==` vs `equals()`? → Compares reference vs compares content
- What is immutable? → Can't be changed after creation
- Why is String immutable? → Pool safety, security, thread-safe, hash caching
- How many objects in `new String("Hello")`? → Up to 2 (one in pool, one in heap)
- Output of `s.toUpperCase(); print(s)`? → Original value (result not saved)

### Interview answer
> "String is immutable in Java – once created, its value can't be changed. Any change like concat or toUpperCase creates a new object. String literals are stored in the String pool and reused to save memory, while `new String()` always creates a new object. Immutability makes sharing in the pool safe, and also gives security, thread safety and hash code caching. For frequent changes, we use StringBuilder."