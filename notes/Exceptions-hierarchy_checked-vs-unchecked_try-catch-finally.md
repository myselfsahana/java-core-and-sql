# Exceptions: Hierarchy, Checked vs Unchecked, try-catch-finally

---

## 1. What is an Exception?

- A **problem** that happens **while the program is running** (runtime)
- Stops the program suddenly → remaining code does **not** run
- **Exception handling** → catch the problem so the program **doesn't crash**
- Example: flat tyre while driving → no spare = trip stops, spare tyre = fix & continue

### Without handling → program crashes

```java
// File: NoHandlingDemo.java

public class NoHandlingDemo {
    public static void main(String[] args) {
        System.out.println("Start");

        int a = 10;
        int b = 0;
        int result = a / b;            // problem: divide by zero

        System.out.println(result);    // never runs
        System.out.println("End");     // never runs
    }
}
```
**Output**
```
Start
Exception in thread "main" java.lang.ArithmeticException: / by zero
    at NoHandlingDemo.main(NoHandlingDemo.java:9)
```
- Program **stopped** at the error line → "End" never printed
- The red message = **stack trace** → exception name, message and line number

### With handling → program continues

```java
// File: WithHandlingDemo.java

public class WithHandlingDemo {
    public static void main(String[] args) {
        System.out.println("Start");

        try {
            int result = 10 / 0;
            System.out.println(result);        // skipped
        } catch (ArithmeticException e) {
            System.out.println("Cannot divide by zero");
        }

        System.out.println("End");             // ✅ runs
    }
}
```
**Output**
```
Start
Cannot divide by zero
End
```

---

## 2. Exception Hierarchy

```
                    Object
                      │
                  Throwable
              ┌───────┴────────┐
            Error           Exception
     (serious, can't fix)      │
     - OutOfMemoryError        ├── RuntimeException  ← UNCHECKED
     - StackOverflowError      │     - ArithmeticException
                               │     - NullPointerException
                               │     - ArrayIndexOutOfBoundsException
                               │     - NumberFormatException
                               │     - ClassCastException
                               │
                               └── Others            ← CHECKED
                                     - IOException
                                     - FileNotFoundException
                                     - SQLException
                                     - ClassNotFoundException
                                     - InterruptedException
```

| Class            | Meaning                              | Handle it?         |
|------------------|--------------------------------------|--------------------|
| Throwable        | Parent of all errors & exceptions    | –                  |
| Error            | Serious system problem (memory full) | No (can't recover) |
| Exception        | Problem in program, can be handled   | Yes                |
| RuntimeException | Mostly programming mistakes          | Yes (not forced)   |

### Error vs Exception
| Point     | Error                                | Exception                           |
|-----------|--------------------------------------|-------------------------------------|
| Meaning   | Serious system problem               | Problem in program logic / input    |
| Recover?  | No                                   | Yes                                 |
| Caused by | JVM / system (memory full)           | Code or input                       |
| Example   | OutOfMemoryError, StackOverflowError | ArithmeticException, IOException    |
| Story     | Car engine completely broken         | Flat tyre (can fix)                 |

---

## 3. Checked vs Unchecked

### Unchecked exception
- Child of **RuntimeException**
- Compiler does **not** force you to handle it
- Happens at **runtime**, usually due to **programming mistakes**

```java
// File: UncheckedDemo.java

public class UncheckedDemo {
    public static void main(String[] args) {

        try {
            int x = 10 / 0;
        } catch (ArithmeticException e) {
            System.out.println("1. " + e);
        }

        try {
            String name = null;
            System.out.println(name.length());
        } catch (NullPointerException e) {
            System.out.println("2. " + e);
        }

        try {
            int[] arr = {10, 20, 30};
            System.out.println(arr[5]);
        } catch (ArrayIndexOutOfBoundsException e) {
            System.out.println("3. " + e);
        }

        try {
            int n = Integer.parseInt("abc");
        } catch (NumberFormatException e) {
            System.out.println("4. " + e);
        }
    }
}
```
**Output**
```
1. java.lang.ArithmeticException: / by zero
2. java.lang.NullPointerException: Cannot invoke "String.length()" because "name" is null
3. java.lang.ArrayIndexOutOfBoundsException: Index 5 out of bounds for length 3
4. java.lang.NumberFormatException: For input string: "abc"
```

### Common unchecked exceptions
| Exception                      | When it happens        | Example                        |
|--------------------------------|------------------------|--------------------------------|
| ArithmeticException            | Divide by zero         | `10 / 0`                       |
| NullPointerException           | Using a null object    | `String s = null; s.length()`  |
| ArrayIndexOutOfBoundsException | Wrong array index      | `arr[5]` on size 3             |
| NumberFormatException          | Text is not a number   | `Integer.parseInt("abc")`      |
| ClassCastException             | Wrong type conversion  | `(String) obj` when obj is Integer |
| IllegalArgumentException       | Wrong argument         | negative age                   |

### Checked exception
- **Not** a child of RuntimeException
- Compiler **forces** you to handle it → else **compile error**
- Happens due to **outside problems** (file missing, DB down, network)

```java
// File: CheckedDemo.java

public class CheckedDemo {
    public static void main(String[] args) {

        System.out.println("Waiting 2 seconds...");

        // Thread.sleep(2000);    ❌ compile error: unreported exception InterruptedException

        try {
            Thread.sleep(2000);   // ✅ handled
        } catch (InterruptedException e) {
            System.out.println("Sleep interrupted");
        }

        System.out.println("Done");
    }
}
```
**Output**
```
Waiting 2 seconds...
Done
```

```java
// File: FileCheckedDemo.java

import java.io.FileReader;
import java.io.FileNotFoundException;

public class FileCheckedDemo {
    public static void main(String[] args) {
        try {
            FileReader fr = new FileReader("abc.txt");
        } catch (FileNotFoundException e) {
            System.out.println("File not found: " + e.getMessage());
        }
    }
}
```
**Output**
```
File not found: abc.txt (The system cannot find the file specified)
```

### Common checked exceptions
| Exception              | When it happens                  |
|------------------------|----------------------------------|
| IOException            | Problem reading/writing files    |
| FileNotFoundException  | File doesn't exist               |
| SQLException           | Database problem (JDBC – Week 7) |
| ClassNotFoundException | Class not found while loading    |
| InterruptedException   | Thread sleep/wait interrupted    |

### Checked vs Unchecked
| Point                | Checked                          | Unchecked                          |
|----------------------|----------------------------------|------------------------------------|
| Parent               | Exception (not RuntimeException) | RuntimeException                   |
| Checked by compiler  | Yes → must handle                | No → not forced                    |
| If not handled       | Compile error                    | Program crashes at runtime         |
| Cause                | Outside problems (file, DB)      | Programming mistakes               |
| Example              | IOException, SQLException        | ArithmeticException, NullPointerException |
| Story                | Bank forces ID proof before loan | Spelling mistake in your own form  |

---

## 4. try – catch – finally

### Syntax
```java
try {
    // risky code
} catch (ExceptionType e) {
    // what to do if problem happens
} finally {
    // always runs (cleanup)
}
```

| Block   | Meaning                                    |
|---------|--------------------------------------------|
| try     | Code that **may** cause a problem          |
| catch   | Runs **only if** that problem happens      |
| finally | **Always** runs – problem or not (cleanup) |

- Example: **try** = cooking, **catch** = handle if food burns, **finally** = switch off gas (always)

### How try-catch works
```java
// File: TryCatchFlow.java

public class TryCatchFlow {
    public static void main(String[] args) {
        try {
            System.out.println("1. Before problem");
            int x = 10 / 0;                          // problem here
            System.out.println("2. After problem");  // skipped
        } catch (ArithmeticException e) {
            System.out.println("3. Caught: " + e.getMessage());
        }
        System.out.println("4. Program continues");
    }
}
```
**Output**
```
1. Before problem
3. Caught: / by zero
4. Program continues
```
- Exception happens → **rest of try is skipped** → jumps to catch
- After catch → program **continues** normally

### Useful methods of `e`
| Method                | Shows                              | Example output                             |
|-----------------------|------------------------------------|--------------------------------------------|
| `e.getMessage()`      | Only the message                   | `/ by zero`                                |
| `e.toString()` / `e`  | Exception name + message           | `java.lang.ArithmeticException: / by zero` |
| `e.printStackTrace()` | Full details with line numbers     | Full red stack trace                       |

---

### finally block

```java
// File: FinallyDemo.java

public class FinallyDemo {
    public static void main(String[] args) {

        try {
            int x = 10 / 0;
        } catch (ArithmeticException e) {
            System.out.println("Case 1: Caught exception");
        } finally {
            System.out.println("Case 1: Finally runs");
        }

        try {
            int x = 10 / 2;
            System.out.println("Case 2: Result = " + x);
        } catch (ArithmeticException e) {
            System.out.println("Case 2: Caught exception");
        } finally {
            System.out.println("Case 2: Finally runs");
        }
    }
}
```
**Output**
```
Case 1: Caught exception
Case 1: Finally runs
Case 2: Result = 5
Case 2: Finally runs
```
- **Why finally:** cleanup → close file, DB connection, Scanner

### finally runs even with return
```java
// File: FinallyReturnDemo.java

public class FinallyReturnDemo {

    static int test() {
        try {
            return 10;
        } finally {
            System.out.println("Finally runs before return");
        }
    }

    public static void main(String[] args) {
        System.out.println("Returned: " + test());
    }
}
```
**Output**
```
Finally runs before return
Returned: 10
```
- Step 1 → Java gets ready to return 10
- Step 2 → finally runs **first**
- Step 3 → then 10 is returned

### When finally does NOT run
- `System.exit(0)` → JVM stops immediately
- JVM crash / computer shuts down

---

### ❓ try + finally without catch – is it allowed?

- **Yes** → try needs **catch or finally** (or both)
- In the return example above → `return 10;` can't cause an exception → nothing to catch

**If an exception happens with no catch:**
```java
// File: NoCatchDemo.java

public class NoCatchDemo {
    public static void main(String[] args) {
        try {
            int x = 10 / 0;
        } finally {
            System.out.println("Finally runs");
        }
        System.out.println("End");     // ❌ never runs
    }
}
```
**Output**
```
Finally runs
Exception in thread "main" java.lang.ArithmeticException: / by zero
```
- finally still runs ✅ (cleanup done)
- No catch → exception not handled → program **crashes** ❌

| Combination           | Exception handled?         | finally runs? |
|-----------------------|----------------------------|---------------|
| try + catch           | Yes                        | No finally    |
| try + finally         | No (crashes after finally) | Yes           |
| try + catch + finally | Yes                        | Yes           |

- **Use try + finally when** → don't handle here, but must do cleanup

### Valid combinations
| Combination           | Allowed |
|-----------------------|---------|
| try + catch           | Yes     |
| try + finally         | Yes     |
| try + catch + finally | Yes     |
| try alone             | No      |
| catch / finally alone | No      |

---

### Multiple catch blocks

```java
// File: MultipleCatchDemo.java

public class MultipleCatchDemo {
    public static void main(String[] args) {
        try {
            int[] arr = {10, 20};
            System.out.println(arr[5]);     // ArrayIndexOutOfBoundsException
            int x = 10 / 0;                 // not reached
        } catch (ArithmeticException e) {
            System.out.println("Math problem");
        } catch (ArrayIndexOutOfBoundsException e) {
            System.out.println("Array index problem");
        } catch (Exception e) {
            System.out.println("Some other problem");
        }
        System.out.println("Program continues");
    }
}
```
**Output**
```
Array index problem
Program continues
```
- Java checks catch blocks **top to bottom** → runs the **first matching** one only
- Other catches are **skipped** → program **continues** (not terminated)

### ❓ Can catch blocks be in any order?

**Not related (siblings) → any order is fine ✅**
```
RuntimeException
   ├── ArithmeticException
   └── ArrayIndexOutOfBoundsException
```
```java
catch (ArithmeticException e) { }
catch (ArrayIndexOutOfBoundsException e) { }   // ✅ either order works
```

**Parent before child → compile error ❌**
```java
catch (Exception e) { }               // parent
catch (ArithmeticException e) { }     // ❌ already been caught
```

**Child before parent → correct ✅**
```java
catch (ArithmeticException e) { }     // child first
catch (Exception e) { }               // parent last
```

| Exceptions          | Any order allowed? | Why                                         |
|---------------------|--------------------|---------------------------------------------|
| Not related         | Yes                | Neither can catch the other's exceptions    |
| Parent before child | No (compile error) | Parent catches all → child unreachable      |
| Child before parent | Yes                | Correct order                               |

### ❓ Why child first, parent last?
- Parent exception catches **all its children** (ArithmeticException IS-A Exception)
- Example: post office → "Bengaluru letters" box first, "all letters" box last
    - If "all letters" box is first → Bengaluru box never gets any letter

### ❓ Why compile error, not just skip?
- Parent catch catches **every** child exception
- Child catch below it has **0% chance** to run → **unreachable code**
- Java doesn't allow unreachable code → compile error
- Same as code after `return` → "unreachable statement" error
```java
return 10;
System.out.println("Hello");   // ❌ unreachable statement
```
- Unreachable code = almost always a mistake → Java stops it early

### ❓ Exception catches everything – why write specific catch?
- `catch (Exception e)` alone → **works**, but same message for every problem
- Specific catches → **different message/action** for each problem

```java
// File: SpecificCatchDemo.java

import java.util.Scanner;

public class SpecificCatchDemo {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);

        try {
            System.out.print("Enter number 1: ");
            int a = Integer.parseInt(sc.nextLine());

            System.out.print("Enter number 2: ");
            int b = Integer.parseInt(sc.nextLine());

            System.out.println("Result: " + (a / b));

        } catch (ArithmeticException e) {
            System.out.println("Cannot divide by zero");
        } catch (NumberFormatException e) {
            System.out.println("Please enter only numbers");
        } catch (Exception e) {
            System.out.println("Something went wrong");    // safety net
        } finally {
            sc.close();
            System.out.println("Scanner closed");
        }
    }
}
```
**Sample outputs**
```
Enter number 1: 10
Enter number 2: 0
Cannot divide by zero
Scanner closed
```
```
Enter number 1: abc
Please enter only numbers
Scanner closed
```

| Option                              | Works? | Good practice?                 |
|-------------------------------------|--------|--------------------------------|
| Only `catch (Exception e)`          | Yes    | No – same message for all      |
| Specific catches + `Exception` last | Yes    | Yes – clear message for each   |

- Example: doctor says "you're sick" (Exception) vs "you have fever, take this" (specific)

### ❓ Does catch (Exception e) catch every problem?
- Catches **all exceptions** (checked + unchecked)
- Does **NOT** catch **Errors** → Error is not a child of Exception

```java
// File: ErrorDemo.java

public class ErrorDemo {

    static void repeat() {
        repeat();                   // calls itself forever
    }

    public static void main(String[] args) {
        try {
            repeat();
        } catch (Exception e) {
            System.out.println("Caught");      // ❌ never runs
        }
    }
}
```
**Output**
```
Exception in thread "main" java.lang.StackOverflowError
```

| Catch                           | Catches                                     |
|---------------------------------|---------------------------------------------|
| `catch (ArithmeticException e)` | Only ArithmeticException                    |
| `catch (Exception e)`           | All exceptions, **not Errors**              |
| `catch (Throwable t)`           | Everything incl. Errors (not recommended)   |

- Don't catch Errors → serious system problems, program can't fix them

---

### Multi-catch (Java 7) – one catch for many

```java
// File: MultiCatchDemo.java

public class MultiCatchDemo {
    public static void main(String[] args) {
        try {
            String s = null;
            System.out.println(s.length());
        } catch (ArithmeticException | NullPointerException e) {
            System.out.println("Caught: " + e);
        }
    }
}
```
**Output**
```
Caught: java.lang.NullPointerException: Cannot invoke "String.length()" because "s" is null
```
- Use `|` when **same handling** for different exceptions

### ❓ Why can't we combine parent & child in multi-catch?
```java
catch (Exception | ArithmeticException e)   // ❌ compile error
```
- Error → *Alternatives in a multi-catch statement cannot be related by subclassing*
- Parent already includes child → writing both is useless (repeated)
- Example: "Give me all fruits OR apples" → apples are already fruits
- Fix → just `catch (Exception e)`
- Multi-catch only for **unrelated** exceptions → `catch (ArithmeticException | NullPointerException e)` ✅

| Situation                           | Problem                          |
|-------------------------------------|----------------------------------|
| Separate catches – parent then child| Child catch can never run        |
| Multi-catch – parent \| child       | Child already covered by parent  |

---

## Rules to remember

### General
- Exception = problem at runtime → stops program if not handled
- Handled → program continues
- All exceptions & errors come from **Throwable**
- **Error** → serious, don't handle (OutOfMemoryError, StackOverflowError)
- **Exception** → can be handled

### Checked vs Unchecked
- Unchecked → child of RuntimeException → compiler doesn't force
- Checked → compiler **forces** handling → else compile error
- Checked = outside problems (file, DB), Unchecked = programming mistakes

### try-catch-finally
- `try` must have `catch` or `finally` (or both)
- Exception occurs → rest of `try` is **skipped**
- Only the **first matching** catch runs → rest skipped → program continues
- try + finally (no catch) → finally runs, then program crashes if exception
- `finally` → **always runs** (even with return)
- `finally` doesn't run → `System.exit(0)` or JVM crash
- Use `finally` for cleanup (close files, DB, Scanner)

### Catch order
- Not related exceptions → any order
- Parent before child → compile error (unreachable code)
- Always → **child first, parent last**
- `catch (Exception e)` → safety net at the bottom

### Exception vs Error catching
- `catch (Exception e)` → all exceptions, not Errors
- `catch (Throwable t)` → everything → avoid

### Multi-catch
- `catch (A | B e)` → same handling for both
- A and B must **not** be parent & child

### Best practice
- Catch **specific** exceptions → clear message for each problem
- Keep `Exception` last as safety net
- Don't catch Errors

---

## Interview questions
- Exception? → Problem at runtime that stops the program
- Exception handling? → Catch the problem so program continues
- Hierarchy? → Throwable → Error & Exception → RuntimeException (unchecked) + others (checked)
- Error vs Exception? → Serious system problem (can't recover) vs program problem (can handle)
- Checked vs unchecked? → Compiler forces handling vs not forced
- Examples checked? → IOException, SQLException, FileNotFoundException
- Examples unchecked? → ArithmeticException, NullPointerException, ArrayIndexOutOfBoundsException
- Does finally always run? → Yes, except System.exit() or JVM crash
- Finally with return? → Yes, finally runs before returning
- try without catch? → Yes, with finally
- After catch runs, does program stop? → No, it continues after try-catch
- Multiple catch order? → Child first, parent last (siblings any order)
- Why compile error for parent before child? → Child catch becomes unreachable code
- Does catch (Exception e) catch Errors? → No
- Multi-catch? → `catch (A | B e)` (Java 7), A and B can't be parent-child
- getMessage vs printStackTrace? → Only message vs full details with line numbers