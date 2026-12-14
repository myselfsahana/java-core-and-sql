## StringBuilder vs StringBuffer

### Why we need them
- String is **immutable** → every change creates a **new object**
- In loops this creates many objects → **slow**
- StringBuilder & StringBuffer are **mutable** → change the **same object** → **fast**
- Example: String = printed paper (print new one to change), StringBuilder = whiteboard (just erase and write)

```java
String s = "";
for (int i = 0; i < 5; i++) {
    s = s + i;          // 5 new objects ❌
}

StringBuilder sb = new StringBuilder();
for (int i = 0; i < 5; i++) {
    sb.append(i);       // same object ✅
}
```

---

### The only difference – Lock 🔒
- Both are **99% same** → same methods, same use
- **StringBuffer = StringBuilder + lock**
- Lock = only **one thread (worker)** can change it at a time

| Point       | StringBuilder          | StringBuffer           |
|-------------|------------------------|------------------------|
| Mutable     | Yes                    | Yes                    |
| Lock        | No                     | Yes (synchronized)     |
| Thread-safe | No                     | Yes                    |
| Speed       | Faster                 | Slower (checks lock)   |
| Added in    | Java 5                 | Java 1.0               |
| Use when    | One thread (most code) | Many threads share it  |

**Story – one notebook, two people**
- **StringBuffer** (with lock) → Amit writes, then Priya writes → correct result, but Priya waits → slower
- **StringBuilder** (no lock) → both write at same time → letters get mixed/lost → wrong result, but faster when only one person uses it

**In real projects → use StringBuilder** (most programs use one thread)

---

### Common methods (same for both)
| Method               | Result for "Hello" |
|----------------------|--------------------|
| `append(" World")`   | Hello World        |
| `insert(0, "Hi ")`   | Hi Hello           |
| `reverse()`          | olleH              |
| `delete(0, 2)`       | llo                |
| `deleteCharAt(0)`    | ello               |
| `replace(0, 1, "J")` | Jello              |
| `setCharAt(0, 'Y')`  | Yello              |
| `length()`           | 5                  |
| `toString()`         | "Hello" (String)   |

- Methods change the **same object** → no need to save result
```java
StringBuilder sb = new StringBuilder("java");
sb.reverse();
System.out.println(sb);   // avaj (changed)
```
- Compare text → `sb1.toString().equals(sb2.toString())` (not `sb1.equals(sb2)`)

---

### Example 1 – Same use, same result (one thread)
```java
StringBuilder sb = new StringBuilder("Java");
sb.append(" Program");
System.out.println(sb);   // Java Program

StringBuffer sf = new StringBuffer("Java");
sf.append(" Program");
System.out.println(sf);   // Java Program
```
- With one thread → no difference in result

---

### Example 2 – Two threads (shows the lock difference)
```java
StringBuilder sb = new StringBuilder();

Thread worker1 = new Thread(() -> {
    for (int i = 0; i < 10000; i++) sb.append("A");
});
Thread worker2 = new Thread(() -> {
    for (int i = 0; i < 10000; i++) sb.append("A");
});

worker1.start();   // both start together
worker2.start();
worker1.join();    // wait for both to finish
worker2.join();

System.out.println(sb.length());   // expected 20000
```

| Used          | Result                          | Why                          |
|---------------|---------------------------------|------------------------------|
| StringBuilder | Less than 20000 (changes each run) | No lock → workers clash   |
| StringBuffer  | Always 20000                    | Lock → one at a time         |

- `Thread` = worker, `start()` = begin work, `join()` = wait to finish
- `() -> { }` = the work to do (learn later)

---

### String vs StringBuilder vs StringBuffer
| Point       | String              | StringBuilder | StringBuffer           |
|-------------|---------------------|---------------|------------------------|
| Mutable     | No                  | Yes           | Yes                    |
| Thread-safe | Yes (immutable)     | No            | Yes                    |
| Speed       | Slow for changes    | Fastest       | Medium                 |
| Use when    | Text doesn't change | Many changes  | Many changes + threads |

---

### Interview questions
- String vs StringBuilder vs StringBuffer? → Immutable / mutable & fast / mutable & thread-safe
- Difference between StringBuilder and StringBuffer? → StringBuffer is synchronized (thread-safe), StringBuilder is not
- Which is faster? → StringBuilder (no lock)
- When to use StringBuffer? → When many threads change the same text
- Why StringBuilder in loops? → String creates a new object every time
- Does String have reverse()? → No → `new StringBuilder(s).reverse().toString()`

### Interview answer
> "Both StringBuilder and StringBuffer are mutable, so they change the same object instead of creating new ones like String. The difference is that StringBuffer is synchronized, so it's thread-safe but slower. StringBuilder is not synchronized, so it's faster. In most programs we use StringBuilder; StringBuffer is used only when multiple threads modify the same object."