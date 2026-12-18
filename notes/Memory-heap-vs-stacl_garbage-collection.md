# Memory: Heap vs Stack, Garbage Collection

---

## 1. Stack and Heap – Overview

- Java keeps data in **two main memory areas** while the program runs → **Stack** and **Heap**
- Story: an **office**
    - **Stack** → your **desk** → small, fast, personal → papers for the task you are doing **now** → cleared when task finishes
    - **Heap** → big **storage room** → large, **shared by everyone** → **real things** are kept here
    - On your desk you keep only a **slip with the location** ("Rack 5") → that slip = **reference**

### What goes where?
| Stored in **Stack**                          | Stored in **Heap**                          |
|----------------------------------------------|---------------------------------------------|
| **Method calls** (each call → a frame)       | **Objects** (`new Employee()`)              |
| **Local variables** (inside a method)        | **Instance variables** (fields inside object) |
| Primitive values of local variables (`int x = 10`) | **Arrays**                            |
| **References** (address slip, like `e`)      | **String pool**                             |

- **Easy rule**
    - `new` → creates the **object in heap**
    - The **variable** that points to it → lives in **stack**

---

## 2. Example – What Goes Where

```java
// File: MemoryDemo.java

class Employee {
    int id;          // instance variable → inside object (heap)
    String name;

    Employee(int id, String name) {
        this.id = id;
        this.name = name;
    }
}

public class MemoryDemo {
    public static void main(String[] args) {
        int x = 10;                              // stack: x = 10
        Employee e = new Employee(1, "Amit");    // stack: e (reference) → heap: object
        print(e);
        System.out.println("Back in main");
    }

    static void print(Employee emp) {            // new frame in stack
        int y = 20;                              // stack: y = 20
        System.out.println(emp.name + " " + y);
    }                                            // frame removed when method ends
}
```
**Output**
```
Amit 20
Back in main
```

### Picture while `print()` is running
```
        STACK                                 HEAP
┌──────────────────────┐
│ print() frame        │
│   y   = 20           │
│   emp ───────────────┼──────┐
├──────────────────────┤      │      ┌────────────────────────┐
│ main() frame         │      ├────► │ Employee object        │
│   x = 10             │      │      │   id = 1               │
│   e  ────────────────┼──────┘      │   name ──► "Amit"      │
└──────────────────────┘             └────────────────────────┘
```
- `e` and `emp` → two references in stack → both point to the **same object** in heap
- That's why a method can change an object's data → it gets a **copy of the reference** (pass-by-value)

### Step by step
1. `main()` starts → **frame for main** pushed onto stack
2. `x = 10` → stored in main's frame
3. `new Employee(...)` → object created in **heap** → `e` (stack) holds its reference
4. `print(e)` called → **new frame** pushed on top → `emp`, `y`
5. `print()` ends → **its frame removed** (y, emp gone)
6. `main()` ends → its frame removed → stack empty

- **Stack = LIFO** (Last In, First Out) → like a **stack of plates** → last method called finishes first

---

## 3. Stack vs Heap – Differences

| Point             | Stack                                      | Heap                                    |
|-------------------|--------------------------------------------|-----------------------------------------|
| Stores            | Method frames, local variables, references | Objects, arrays, instance variables     |
| Size              | **Small**                                  | **Large**                               |
| Speed             | **Faster**                                 | Slower                                  |
| Shared?           | **Each thread has its own** stack          | **Shared** by all threads               |
| Cleaned by        | **Automatically when method ends**         | **Garbage Collector**                   |
| Order             | LIFO                                       | No order                                |
| Error when full   | **StackOverflowError**                     | **OutOfMemoryError**                    |

---

## 4. The Two Errors

### StackOverflowError → stack full
- Usually from **recursion without a stop condition**
- Method keeps calling itself → frames keep piling up → stack full

```java
// File: StackOverflowDemo.java

public class StackOverflowDemo {
    static void call() {
        call();          // never stops → StackOverflowError
    }

    public static void main(String[] args) {
        call();
    }
}
```

### OutOfMemoryError → heap full
- **Too many objects** → heap full

```java
// File: OutOfMemoryDemo.java

import java.util.ArrayList;
import java.util.List;

public class OutOfMemoryDemo {
    public static void main(String[] args) {
        List<int[]> list = new ArrayList<>();
        while (true) {
            list.add(new int[1000000]);   // keeps creating big arrays → OutOfMemoryError
        }
    }
}
```

---

## 5. Garbage Collection (GC)

### What is it?
- Stack **cleans itself** when a method ends
- But **objects in heap stay** → who removes them?
- **Garbage Collector (GC)** → part of JVM that **automatically deletes objects no one is using** → frees heap memory
- Story: storage room has a **cleaner** → if **no slip (reference) anywhere** points to an item → nobody can ever reach it → cleaner **throws it away**
- C/C++ → you free memory yourself; **Java → GC does it for you**

### When is an object eligible for GC?
- When **no reference points to it**

| # | Way                                  | Example                                                    |
|---|--------------------------------------|------------------------------------------------------------|
| 1 | Set reference to **null**            | `e = null;`                                                |
| 2 | **Reassign** reference               | `e = new Employee(2, "Ravi");` → old object eligible       |
| 3 | Object created **inside a method**   | Method ends → local reference gone → object eligible       |
| 4 | **Anonymous** object                 | `new Employee(4, "Divya");` → never stored                 |

```java
// File: GCDemo.java

class Employee {
    int id;
    String name;

    Employee(int id, String name) {
        this.id = id;
        this.name = name;
    }
}

public class GCDemo {
    public static void main(String[] args) {

        Employee e1 = new Employee(1, "Amit");
        e1 = null;                               // 1. null → object eligible

        Employee e2 = new Employee(2, "Ravi");
        e2 = new Employee(3, "Kiran");           // 2. reassigned → Ravi object eligible

        work();                                  // 3. object inside method → eligible after return

        new Employee(5, "Divya");                // 4. anonymous → eligible

        Employee e3 = new Employee(6, "Arun");
        Employee e4 = e3;
        e3 = null;                               // NOT eligible → e4 still points to it

        System.gc();                             // only a REQUEST to run GC
        System.out.println("Done");
    }

    static void work() {
        Employee temp = new Employee(4, "Sita");
    }
}
```

### Important points
| Point                                  | Meaning                                          |
|----------------------------------------|--------------------------------------------------|
| **Eligible ≠ deleted immediately**     | GC decides **when** to run → you can't control it |
| `System.gc()`                          | Only **requests** JVM to run GC → may or may not run |
| Object with **any** reference left     | **Not** eligible (e3 / e4 example)               |
| `finalize()`                           | Deprecated → don't use                           |

### GC before deleting – object life cycle
```
1. Created         → new Employee()       object in heap
       ▼
2. Used            → e.getName()          reference points to it
       ▼
3. No reference    → e = null             nobody can reach it
       ▼
4. Eligible        → ready to be removed, but still in memory
       ▼
5. GC runs         → (unknown time) finds this object
       ▼
6. finalize()      → GC calls it: "any last clean-up?"   ← "before deleting"
       ▼
7. Deleted         → memory freed, object gone forever
```
- "Before deleting" = **step 6** → after GC finds the object, before memory is freed
- Story: old house → family moves out (no reference) → marked for **demolition** (eligible) → demolition team comes (GC runs) → before breaking they shout "anyone inside?" (finalize) → demolished (memory freed)

---

## 6. Heap Generations (for interviews)

| Area                          | Holds                                                           |
|-------------------------------|-----------------------------------------------------------------|
| **Young Generation**          | **New objects** → most die young (temporary) → GC runs here often |
| **Old Generation**            | Objects that **survived many GCs** (long-lived)                 |
| **Metaspace** (outside heap)  | **Class information**, methods, **static variables**            |

- Story: new joiners sit in the **trainee hall** (Young) → those who stay long move to a **permanent cabin** (Old)

---

## 7. finalize()

### What is it?
- A method of the **Object class**
- The **GC would call it just before deleting an object** → last chance to clean up
- Story: leaving a hostel room → warden says "before your room is cleared, switch off the fan and return the key"

```java
// File: FinalizeDemo.java

class FileHolder {
    String name;

    FileHolder(String name) {
        this.name = name;
    }

    @Override
    protected void finalize() {
        System.out.println(name + " → finalize called, cleaning up");
    }
}

public class FinalizeDemo {
    public static void main(String[] args) {
        FileHolder f = new FileHolder("Report");
        f = null;           // object eligible for GC

        System.gc();        // request GC
        System.out.println("End of main");
    }
}
```
**Possible output (not guaranteed)**
```
End of main
Report → finalize called, cleaning up
```
- Sometimes the finalize line **doesn't print at all**
- JDK 24 → IntelliJ shows it with **strikethrough** + warning "deprecated and marked for removal" → still runs

### Why deprecated?
| Problem               | Meaning                                                   |
|-----------------------|-----------------------------------------------------------|
| No guarantee it runs  | GC may never run, or program may end first                |
| No idea when          | Could run after 1 second or 1 hour                        |
| Slow                  | Makes garbage collection slower                           |
| Risky                 | Bugs inside can bring a "dead" object back to life        |

- Deprecated in **Java 9**, marked **for removal** in **Java 18**
- Use **try-with-resources** instead → closes resource **immediately and for sure**

```java
try (FileReader fr = new FileReader("data.txt")) {
    // use the file
}   // closed automatically here → guaranteed
```

|          | `finalize()`     | try-with-resources               |
|----------|------------------|----------------------------------|
| Runs?    | Not guaranteed   | **Always**                       |
| When?    | Unknown          | **As soon as try block ends**    |
| Status   | Deprecated       | Recommended                      |

---

## 8. What to Clean Up?

- GC **already frees memory** automatically
- "Clean up" = releasing things **outside Java's memory** that the object was holding

| Kind                   | Example                                                     | Who cleans it?          |
|------------------------|-------------------------------------------------------------|-------------------------|
| Memory (heap)          | Object itself, its fields                                   | **GC** (automatic)      |
| Outside resources      | File, database connection, network connection, Scanner      | **You** must close them |

- GC knows only about **memory** → doesn't know a file is open or a DB connection is in use
- Story: library → cleaner removes your chair (memory, GC) → but the **locker key** must be returned **by you** → else locker stays locked forever

| Resource                         | Why close it?                                                        |
|----------------------------------|----------------------------------------------------------------------|
| File (`FileReader`, `FileWriter`) | File may stay locked, data may not be saved                         |
| Database connection (JDBC)       | DB allows **limited connections** → not closing → app stops working  |
| Network connection (socket)      | Stays open, wastes resources                                         |
| Scanner                          | Holds the input stream                                               |

- Example → DB allows 100 connections → 100 users never close → **user 101 can't connect**

```java
try (Connection con = DriverManager.getConnection(url, user, pass)) {
    // use con
}   // closed automatically
```

### How does finalize() match "clean up"? (simple)

**An object can have 2 things**
```
Employee object
 ├── its data (id, name)   → kept in Java memory (heap)
 └── an open file          → kept OUTSIDE Java (in Windows)
```

**GC can remove only the first one**
- GC → **removes the object's data** from Java memory
- GC → **can't close the file** → the file is in Windows, outside Java
- Nobody closes it → file **stays open** even after the object is gone

**So who closes the file?**
- **You** must write `file.close()` somewhere
- In old Java, that "somewhere" was `finalize()`

```java
protected void finalize() {
    file.close();     // you wrote this
}
```

**Simple picture**
```
GC comes
   │
   ├─ Step 1: runs finalize()  → file.close()     (your code closes the file)
   │
   └─ Step 2: removes object   → memory freed     (GC's own work)
```

**Two jobs when an object dies**
| Job                          | Who does it                  | What                                         |
|------------------------------|------------------------------|----------------------------------------------|
| Free memory                  | **GC** (automatic)           | Removes the object from heap                 |
| Close outside resources      | **Your code in finalize()**  | Closes the file / DB connection it was holding |

**finalize runs BEFORE deletion – why?**
- To close the file, the object must **still exist**
- Before deletion → object is there → can close its file
- After deletion → object is gone → nothing left to run code
- Story: tenant must **return keys and switch off power before leaving** the house → after leaving, can't do it
- Story: hotel staff **clean the room** (GC, memory) → guest must **return the locker key** (close file) → hotel asks "return the key **before** we clean the room" → that request = finalize()

**Why we don't use it now**
- GC might **never come** → finalize never runs → file **never closed**
- So now we close it **ourselves, right away** → try-with-resources

```java
try (FileReader file = new FileReader("data.txt")) {
    // use file
}   // file closed here
```

- **In one line** → GC cleans **Java memory**, not files. finalize() was where you wrote code to close files before GC removed the object. GC timing isn't guaranteed → use **try-with-resources**

---

## 9. final vs finally vs finalize

- Note → it's `finally` (a **block**), not `finally()`

| Keyword      | What it is   | Meaning                                                              |
|--------------|--------------|----------------------------------------------------------------------|
| `final`      | **Keyword**  | Can't change → variable can't be reassigned, method can't be overridden, class can't be extended |
| `finally`    | **Block**    | **Always runs** after try/catch → used for clean-up                  |
| `finalize()` | **Method**   | GC **may** call before deleting an object → **deprecated**           |

| Point            | `finally`                         | `finalize()`                                 |
|------------------|-----------------------------------|----------------------------------------------|
| What it is       | Block (with try-catch)            | Method (Object class)                        |
| Who runs it?     | JVM, after try/catch              | Garbage Collector, before deleting object    |
| When?            | **Always**, right after try/catch | **Maybe**, unknown time, or never            |
| Guaranteed?      | Yes                               | No                                           |
| Status           | Use it                            | Deprecated                                   |

- Memory trick
    - **final** = **fixed**
    - **finally** = **always runs**
    - **finalize** = **before garbage** (deprecated)
- Story
    - finally → **school bell** at end of class → always rings
    - finalize → a **cleaner who might come someday** → can't depend on it

```java
// File: FinalFinallyFinalize.java

class Demo {
    @Override
    protected void finalize() {                     // finalize → GC may call it (deprecated)
        System.out.println("finalize called (maybe)");
    }
}

public class FinalFinallyFinalize {
    public static void main(String[] args) {

        final int MAX = 100;                        // final → can't change
        // MAX = 200;                               // compile error

        try {
            int result = 10 / 0;                    // exception
        } catch (ArithmeticException e) {
            System.out.println("Caught: " + e.getMessage());
        } finally {
            System.out.println("finally always runs");   // finally → always runs
        }

        Demo d = new Demo();
        d = null;
        System.gc();                                // finalize MAY run, not guaranteed

        System.out.println("End of main");
    }
}
```
**Output**
```
Caught: / by zero
finally always runs
End of main
finalize called (maybe)     ← may or may not print
```

### Interview answer
> "**final** is a keyword to make something unchangeable — variable, method or class. **finally** is a block that always runs after try-catch, used for clean-up like closing resources. **finalize()** is an Object class method the garbage collector may call before deleting an object. It's not guaranteed and is deprecated, so we use finally or try-with-resources instead."

---

## 10. Questions I Asked (Q&A)

| # | Question                                   | Answer                                                                 |
|---|--------------------------------------------|------------------------------------------------------------------------|
| 1 | What does finalize mean?                   | Object class method the GC may call just before deleting an object → last clean-up → deprecated |
| 2 | What to clean up?                          | Outside resources (file, DB connection, network, Scanner) → GC frees only memory |
| 3 | finally vs finalize – difference?          | finally → block, always runs after try/catch. finalize → method, GC may call it, not guaranteed |
| 4 | "GC before deleting" means?                | After GC finds an unused object, it calls finalize just before freeing its memory |
| 5 | finalize runs before or after deletion?    | **Before** → object must still exist to close its file. Order: GC finds → finalize → delete |
| 6 | GC frees memory, then how does finalize fit? | GC frees **memory** only, can't close files. finalize = place where **you** wrote `file.close()`; GC ran it just before removing the object |

---

## 11. Rules to Remember

### Stack
- Stores method frames, local variables, primitive values of locals, references
- Each method call → new frame → removed when method ends
- LIFO → last called, first finished
- Each thread has its own stack
- Small and fast
- Full → **StackOverflowError** (infinite recursion)

### Heap
- Stores objects, arrays, instance variables, String pool
- `new` → object in heap
- Shared by all threads
- Large, slower than stack
- Cleaned by **GC**
- Full → **OutOfMemoryError**
- Young Generation (new objects) → Old Generation (long-lived)
- Static variables and class info → Metaspace (outside heap)

### Garbage Collection
- Automatically deletes objects with **no reference**
- Eligible → null, reassigned, method ended, anonymous object
- Any reference left → **not** eligible
- Eligible ≠ deleted immediately
- `System.gc()` → only a request
- GC frees **memory only** → close files / DB connections yourself
- Use **try-with-resources** for clean-up

### finalize / finally / final
- final → fixed (keyword)
- finally → always runs (block)
- finalize → before garbage, not guaranteed, **deprecated** (method)

---

## 12. Interview Questions

| #  | Question                                              | Short Answer                                                       |
|----|-------------------------------------------------------|--------------------------------------------------------------------|
| 1  | What is stored in stack and heap?                     | Stack → method frames, locals, references. Heap → objects, arrays, fields |
| 2  | Where is a reference stored? Where is the object?     | Reference → stack (if local). Object → heap                        |
| 3  | Where are instance variables stored?                  | Heap, inside the object                                            |
| 4  | Where are static variables stored?                    | Metaspace (class area), not stack                                  |
| 5  | Which is faster, stack or heap?                       | Stack                                                              |
| 6  | Is heap shared between threads?                       | Yes. Each thread has its own stack                                 |
| 7  | What causes StackOverflowError?                       | Deep / infinite recursion → stack full                             |
| 8  | What causes OutOfMemoryError?                         | Heap full → too many objects                                       |
| 9  | What is garbage collection?                           | JVM automatically deletes objects with no references               |
| 10 | When is an object eligible for GC?                    | No reference points to it (null, reassigned, method ended, anonymous) |
| 11 | Can we force GC?                                      | No. `System.gc()` is only a request                                |
| 12 | Is an object deleted as soon as it's eligible?        | No. GC decides when                                                |
| 13 | What are Young and Old Generation?                    | Young → new objects; Old → objects that survived many GCs           |
| 14 | What is finalize()?                                   | Method GC may call before deleting an object → deprecated          |
| 15 | Why is finalize deprecated?                           | Not guaranteed, unknown timing, slow, risky                        |
| 16 | final vs finally vs finalize?                         | Keyword (fixed) vs block (always runs) vs method (before GC, deprecated) |
| 17 | Does GC close files and DB connections?               | No → GC frees memory only → use try-with-resources                 |
| 18 | What replaced finalize for clean-up?                  | try-with-resources / finally                                       |