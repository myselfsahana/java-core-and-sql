# throw vs throws, Custom Exceptions, try-with-resources

---

## 1. throw

- Used to **throw an exception manually** (on purpose)
- Used **inside a method**
- Throws **one** exception object → `throw new ExceptionType("message");`
- **Why:** stop when a **rule is broken** (wrong input, business rule)
- Example: ticket counter → age below 18 → raise a red flag and stop

```java
// File: ThrowDemo.java

public class ThrowDemo {

    static void checkAge(int age) {
        if (age < 18) {
            throw new IllegalArgumentException("Age must be 18 or above");
        }
        System.out.println("Eligible to vote");
    }

    public static void main(String[] args) {
        try {
            checkAge(25);
            checkAge(15);
            System.out.println("This line is skipped");
        } catch (IllegalArgumentException e) {
            System.out.println("Error: " + e.getMessage());
        }
        System.out.println("Program continues");
    }
}
```
**Output**
```
Eligible to vote
Error: Age must be 18 or above
Program continues
```

### ❓ What does `throw new ExceptionType("message")` mean?
| Part                                | Meaning                                          |
|-------------------------------------|--------------------------------------------------|
| `new IllegalArgumentException(...)` | Create an exception **object** (like `new Student()`) |
| `"Age must be 18 or above"`         | Message stored inside the object                 |
| `throw`                             | Send the object out → matching catch receives it |

```java
IllegalArgumentException ex = new IllegalArgumentException("Age must be 18 or above");
throw ex;    // same as one line
```
- Catch receives the **same object** → `e.getMessage()` reads the message
- Only **one** object per throw → second throw below is unreachable
- Example: write a note on a ball (new), throw it (throw), catch & read it (catch)

---

## 2. throws

- Used in the **method signature**
- **Declares**: "this method **may** throw this exception"
- **Does not handle** → passes the job to the caller
- Mainly for **checked** exceptions
- Example: medicine label "may cause sleepiness" → user must be careful

```java
// File: ThrowsDemo.java

import java.io.FileReader;
import java.io.FileNotFoundException;

public class ThrowsDemo {

    static void openFile() throws FileNotFoundException {
        FileReader fr = new FileReader("data.txt");
        System.out.println("File opened");
    }

    public static void main(String[] args) {
        try {
            openFile();
        } catch (FileNotFoundException e) {
            System.out.println("File not found: " + e.getMessage());
        }
        System.out.println("Program continues");
    }
}
```
**Output**
```
File not found: data.txt (The system cannot find the file specified)
Program continues
```
- Multiple → `throws FileNotFoundException, InterruptedException`

---

## 3. throw + throws together

```java
// File: ThrowAndThrowsDemo.java

public class ThrowAndThrowsDemo {

    static void withdraw(double balance, double amount) throws Exception {
        if (amount > balance) {
            throw new Exception("Insufficient balance");
        }
        System.out.println("Withdrawn: " + amount);
    }

    public static void main(String[] args) {
        try {
            withdraw(5000, 2000);
            withdraw(5000, 8000);
        } catch (Exception e) {
            System.out.println("Error: " + e.getMessage());
        }
    }
}
```
**Output**
```
Withdrawn: 2000.0
Error: Insufficient balance
```

### ❓ Throwing checked vs unchecked – is throws needed?
```java
// ❌ checked, no throws, no catch → compile error
static void withdraw() {
    throw new Exception("Insufficient balance");
}

// ✅ Option 1: throws
static void withdraw() throws Exception {
    throw new Exception("Insufficient balance");
}

// ✅ Option 2: catch inside
static void withdraw() {
    try {
        throw new Exception("Insufficient balance");
    } catch (Exception e) {
        System.out.println(e.getMessage());
    }
}

// ✅ unchecked → no throws needed
static void checkAge(int age) {
    if (age < 18) {
        throw new IllegalArgumentException("Under 18");
    }
}
```

| You throw                             | throws or try-catch required? | If neither used           |
|---------------------------------------|-------------------------------|---------------------------|
| Checked (Exception, IOException)      | Yes – compulsory              | Compile error             |
| Custom extends Exception              | Yes – compulsory              | Compile error             |
| Unchecked (IllegalArgumentException)  | No                            | Compiles, crash if thrown |
| Custom extends RuntimeException       | No                            | Compiles, crash if thrown |

- Compile error message → *"must be caught or declared to be thrown"*
- Example: glass parcel → must put "FRAGILE" label (throws), normal parcel → optional

### ❓ If I write throws, do I need try-catch or throw?
- **Same method** → no try-catch needed (caller handles)
- **throw** → only if **you** create the exception
    - Your own rule → `throw new Exception("msg")` + `throws Exception`
    - Java method throws internally (FileReader) → only `throws`
- **Caller** → must try-catch **or** throws again

| Role           | Keyword   | Where                         |
|----------------|-----------|-------------------------------|
| Create problem | throw     | Inside method (if you create) |
| Warn caller    | throws    | Method signature              |
| Handle problem | try-catch | In the caller                 |

- Example: shop packs glass (throw), sticks "FRAGILE" label (throws), you open carefully (try-catch)

---

## 4. ❓ Why does Java force checked exceptions?

- **Checked = outside problems** → file deleted, network down, DB off, low balance
    - Can happen **even if your code is perfect** → program must be ready
    - Java forces handling so you **never forget**
- **Unchecked = coding mistakes** → divide by zero, null, wrong index
    - Fix the **code**, not wrap in try-catch → Java doesn't force
    - Can happen almost **anywhere** → forcing would fill every line with try-catch
- Compiler reads the **`throws` label** → checks the caller has try-catch or throws → that's why it's called **checked**
- Example: **helmet law** (forced – risk from others on road) vs **driving correctly** (your own responsibility)

| Point       | Checked                          | Unchecked                       |
|-------------|----------------------------------|---------------------------------|
| Problem     | Outside your code                | Mistake in your code            |
| Examples    | File missing, DB down, low balance | Divide by zero, null, wrong index |
| Java forces | Yes                              | No                              |
| Correct fix | Handle it (try-catch)            | Fix the code                    |

---

## 5. ❓ Where does the program stop? (all cases)

- `throw` runs → **current method stops** immediately
- Java looks **upward** for a matching catch
- **Catch found** → program continues after that catch
- **No catch** → program crashes

### Case 1 – no try-catch anywhere → crash
```java
// File: Case1.java

public class Case1 {
    static void checkAge(int age) {
        System.out.println("A. Checking age");
        if (age < 18) {
            throw new IllegalArgumentException("Under 18");
        }
        System.out.println("B. Eligible");          // skipped
    }

    public static void main(String[] args) {
        System.out.println("1. Start");
        checkAge(15);
        System.out.println("2. End");               // skipped
    }
}
```
```
1. Start
A. Checking age
Exception in thread "main" java.lang.IllegalArgumentException: Under 18
```

### Case 2 – try-catch in caller → continues
```java
// File: Case2.java

public class Case2 {
    static void checkAge(int age) {
        System.out.println("A. Checking age");
        if (age < 18) {
            throw new IllegalArgumentException("Under 18");
        }
        System.out.println("B. Eligible");              // skipped
    }

    public static void main(String[] args) {
        System.out.println("1. Start");
        try {
            checkAge(15);
            System.out.println("2. After checkAge");    // skipped
        } catch (IllegalArgumentException e) {
            System.out.println("3. Caught: " + e.getMessage());
        }
        System.out.println("4. End");                   // runs
    }
}
```
```
1. Start
A. Checking age
3. Caught: Under 18
4. End
```

### Case 3 – throw & catch in same method → method continues
```java
// File: Case3.java

public class Case3 {
    static void checkAge(int age) {
        System.out.println("A. Checking age");
        try {
            if (age < 18) {
                throw new IllegalArgumentException("Under 18");
            }
            System.out.println("B. Eligible");          // skipped
        } catch (IllegalArgumentException e) {
            System.out.println("C. Caught: " + e.getMessage());
        }
        System.out.println("D. Method continues");      // runs
    }

    public static void main(String[] args) {
        System.out.println("1. Start");
        checkAge(15);
        System.out.println("2. End");                   // runs
    }
}
```
```
1. Start
A. Checking age
C. Caught: Under 18
D. Method continues
2. End
```

### Case 4 – checked + throws + caller catch → continues
```java
// File: Case4.java

public class Case4 {
    static void withdraw(double amount) throws Exception {
        System.out.println("A. Withdrawing " + amount);
        if (amount > 5000) {
            throw new Exception("Insufficient balance");
        }
        System.out.println("B. Done");                  // skipped
    }

    public static void main(String[] args) {
        System.out.println("1. Start");
        try {
            withdraw(8000);
        } catch (Exception e) {
            System.out.println("2. Caught: " + e.getMessage());
        }
        System.out.println("3. End");                   // runs
    }
}
```
```
1. Start
A. Withdrawing 8000.0
2. Caught: Insufficient balance
3. End
```

### Case 5 – checked + throws + main throws → crash
```java
// File: Case5.java

public class Case5 {
    static void withdraw(double amount) throws Exception {
        if (amount > 5000) {
            throw new Exception("Insufficient balance");
        }
    }

    public static void main(String[] args) throws Exception {
        System.out.println("1. Start");
        withdraw(8000);
        System.out.println("2. End");                   // skipped
    }
}
```
```
1. Start
Exception in thread "main" java.lang.Exception: Insufficient balance
```

### Case 6 – checked, no throws, no catch → compile error
```java
static void withdraw(double amount) {
    throw new Exception("Insufficient balance");   // ❌ won't compile
}
```

| Case | Exception          | Caught where          | Result                    |
|------|--------------------|-----------------------|---------------------------|
| 1    | Unchecked          | Nowhere               | Crash at throw            |
| 2    | Unchecked          | Caller try-catch      | Continues after catch     |
| 3    | Unchecked          | Same method try-catch | Method continues          |
| 4    | Checked + throws   | Caller try-catch      | Continues after catch     |
| 5    | Checked + throws   | Nowhere (main throws) | Crash                     |
| 6    | Checked, no throws | –                     | Compile error (won't run) |

---

## 6. ❓ Exception propagation – caller has no catch, where does it go?

- Exception travels **upward** → caller → caller's caller → ... → main → **JVM**
- Someone catches → stops there → program continues
- Nobody catches → **JVM** prints stack trace → program stops
- Example: complaint → employee → team lead → manager → CEO

```java
// File: PropagationDemo.java

public class PropagationDemo {

    static void withdraw(double amount) throws Exception {
        System.out.println("withdraw() start");
        if (amount > 5000) {
            throw new Exception("Insufficient balance");      // thrown here
        }
        System.out.println("withdraw() end");                 // skipped
    }

    static void processPayment(double amount) throws Exception {   // no catch
        System.out.println("processPayment() start");
        withdraw(amount);
        System.out.println("processPayment() end");           // skipped
    }

    public static void main(String[] args) {
        System.out.println("main() start");
        try {
            processPayment(8000);
        } catch (Exception e) {
            System.out.println("Caught in main: " + e.getMessage());
        }
        System.out.println("main() end");                     // runs
    }
}
```
**Output**
```
main() start
processPayment() start
withdraw() start
Caught in main: Insufficient balance
main() end
```
```
withdraw (throw) → processPayment (no catch) → main (catch) ✅
```

### If main also doesn't catch (main throws Exception)
```
main() start
processPayment() start
withdraw() start
Exception in thread "main" java.lang.Exception: Insufficient balance
    at PropagationDemo.withdraw(PropagationDemo.java:6)
    at PropagationDemo.processPayment(PropagationDemo.java:13)
    at PropagationDemo.main(PropagationDemo.java:19)
```
- Stack trace = path of exception → top = where thrown, bottom = main
- Checked → every level must catch **or** write throws (else compile error)
- Unchecked → no throws needed at any level, travels the same way

| Situation                    | Where it goes           | Result                        |
|------------------------------|-------------------------|-------------------------------|
| Caller has catch             | Stops at caller         | Continues                     |
| Caller has no catch          | Next caller up          | Keeps travelling              |
| Nobody catches (even main)   | JVM                     | Stack trace, program stops    |

---

## 7. ❓ Does main need throw / throws?

- `throw` → **not needed** in main (only for creating a problem)
- `throws` in main → only for a **checked** exception main **doesn't catch**
- Best practice → **catch in main**, avoid `main throws Exception`

### ❓ main has no throws – other method uses throw + throws

```java
// File: MainNoThrowsDemo.java

public class MainNoThrowsDemo {

    static void withdraw(double amount) throws Exception {          // checked
        if (amount > 5000) {
            throw new Exception("Insufficient balance");
        }
        System.out.println("Withdrawn: " + amount);
    }

    static void checkAge(int age) {                                 // unchecked
        if (age < 18) {
            throw new IllegalArgumentException("Under 18");
        }
        System.out.println("Eligible");
    }

    public static void main(String[] args) {                        // no throws

        // withdraw(8000);     ❌ compile error – checked must be caught

        try {
            withdraw(8000);                                         // ✅ caught
        } catch (Exception e) {
            System.out.println("Caught: " + e.getMessage());
        }

        try {
            checkAge(15);                                           // ✅ caught
        } catch (IllegalArgumentException e) {
            System.out.println("Caught: " + e.getMessage());
        }

        // checkAge(15);       compiles, but crashes if not caught

        System.out.println("End");
    }
}
```
**Output**
```
Caught: Insufficient balance
Caught: Under 18
End
```

| Exception in other method | main catch? | Result                       |
|---------------------------|-------------|------------------------------|
| Checked                   | No          | Compile error (won't run)    |
| Checked                   | Yes         | Caught → continues           |
| Unchecked                 | No          | Compiles, crashes at runtime |
| Unchecked                 | Yes         | Caught → continues           |

- throws in other method **doesn't handle** → passes job to main
- Checked → main **must** catch (or write its own throws)

### ❓ Other method has only throws (no throw)

**Situation 1 – code inside can throw by itself**
```java
static void openFile() throws FileNotFoundException {
    FileReader fr = new FileReader("data.txt");   // FileReader throws internally
}
```
- No `throw` written, but exception can still happen
- main must catch → else compile error

**Situation 2 – nothing risky inside, but throws written**
```java
// File: OnlyThrowsDemo.java

public class OnlyThrowsDemo {

    static void greet() throws Exception {       // only label, nothing risky
        System.out.println("Hello");
    }

    public static void main(String[] args) {
        // greet();        ❌ compile error – still must be caught or declared

        try {
            greet();                             // ✅ prints Hello
        } catch (Exception e) {
            System.out.println("Never runs");
        }
    }
}
```
**Output**
```
Hello
```
- Compiler **trusts the label**, doesn't check what's inside
- Example: "FRAGILE" label on an empty box → still handled carefully
- Tip → don't write `throws Exception` unless the method really can throw

| Other method                             | main no throws/catch          | main with catch            |
|------------------------------------------|-------------------------------|----------------------------|
| throws checked + code can throw          | Compile error                 | Caught if it happens       |
| throws checked + nothing risky           | Still compile error           | Compiles, catch never runs |
| throws unchecked                         | Compiles                      | Fine                       |

---

## 8. ❓ What runs after catch?

- After catch → program back to **normal** → next lines & methods **run**
- Inside try, after exception line → **skipped**
- Same for **checked and unchecked**

```java
// File: AfterCatchDemo.java

public class AfterCatchDemo {

    static void checkAge(int age) {
        if (age < 18) {
            throw new IllegalArgumentException("Under 18");
        }
        System.out.println("Eligible");
    }

    static void sendWelcomeMessage() {
        System.out.println("Welcome to the app!");
    }

    public static void main(String[] args) {
        try {
            checkAge(15);                       // exception here
            sendWelcomeMessage();               // ❌ skipped (inside try)
        } catch (IllegalArgumentException e) {
            System.out.println("Caught: " + e.getMessage());
        }

        sendWelcomeMessage();                   // ✅ runs
        System.out.println("End");              // ✅ runs
    }
}
```
**Output**
```
Caught: Under 18
Welcome to the app!
End
```

| Where the method call is          | Runs?             |
|-----------------------------------|-------------------|
| Inside try, after exception line  | No (skipped)      |
| Inside try, before exception line | Yes (already ran) |
| After catch block                 | Yes               |

- Tip → keep only risky code inside try, other work after catch

---

## 9. ❓ Only catch makes the program continue

| You use                       | Handled? | Program continues?            |
|-------------------------------|----------|-------------------------------|
| catch (same method or caller) | Yes      | Yes, after the catch          |
| Only throws                   | No       | Only if caller catches        |
| Only finally (no catch)       | No       | No – finally runs, then crash |
| Nothing                       | No       | No – crash                    |

- **throws** → only passes upward
- **finally** → only cleanup
- **catch** → only one that handles
- Example: ball hit (throw), passed to next fielder (throws), umpire notes (finally), only a catch saves it

---

## 10. ❓ Two separate rules – don't mix them

| Situation                     | What's needed                               |
|-------------------------------|---------------------------------------------|
| You write `try`               | Must add **catch or finally**               |
| You write `throw` (checked)   | Must add **throws or try-catch**            |
| You write `throw` (unchecked) | Nothing forced (catch somewhere)            |
| You write `throws`            | No try needed in that method → caller handles |

- `throw` doesn't need a try block if `throws` is used
- try + finally only → allowed, but crash after finally

---

## 11. Custom Exceptions

- **Our own exception class** with our own name & message
- **Why:** name explains the exact business problem
    - `Exception("Insufficient balance")` → general
    - `InsufficientBalanceException` → clear from the name
- Example: report "sick" vs doctor writes "viral fever"

### How to create
1. Extend **Exception** (checked) or **RuntimeException** (unchecked)
2. Constructor → `super(message)`

### Checked custom exception
```java
// File: CustomExceptionDemo.java

class InsufficientBalanceException extends Exception {
    public InsufficientBalanceException(String message) {
        super(message);
    }
}

class BankAccount {
    private double balance;

    BankAccount(double balance) {
        this.balance = balance;
    }

    void withdraw(double amount) throws InsufficientBalanceException {   // must write throws
        if (amount > balance) {
            throw new InsufficientBalanceException(
                "Cannot withdraw " + amount + ". Balance is only " + balance);
        }
        balance = balance - amount;
        System.out.println("Withdrawn: " + amount + ", Remaining: " + balance);
    }
}

public class CustomExceptionDemo {
    public static void main(String[] args) {
        BankAccount acc = new BankAccount(5000);

        // acc.withdraw(4000);    ❌ compile error – must catch

        try {
            acc.withdraw(2000);
            acc.withdraw(4000);
        } catch (InsufficientBalanceException e) {
            System.out.println("Error: " + e.getMessage());
        }
    }
}
```
**Output**
```
Withdrawn: 2000.0, Remaining: 3000.0
Error: Cannot withdraw 4000.0. Balance is only 3000.0
```

### Unchecked custom exception
```java
// File: UncheckedCustomDemo.java

class InvalidAgeException extends RuntimeException {
    public InvalidAgeException(String message) {
        super(message);
    }
}

public class UncheckedCustomDemo {

    static void register(String name, int age) {     // no throws needed
        if (age < 18) {
            throw new InvalidAgeException(name + " is under 18");
        }
        System.out.println(name + " registered");
    }

    public static void main(String[] args) {
        // register("Ravi", 15);   compiles, but crashes if not caught

        try {
            register("Sahana", 24);
            register("Ravi", 15);
        } catch (InvalidAgeException e) {
            System.out.println("Error: " + e.getMessage());
        }
    }
}
```
**Output**
```
Sahana registered
Error: Ravi is under 18
```

### ❓ Checked vs Unchecked custom – what's the difference?
| Point               | Checked (extends Exception)   | Unchecked (extends RuntimeException) |
|---------------------|-------------------------------|--------------------------------------|
| throws in method    | Compulsory                    | Not needed                           |
| try-catch in caller | Compulsory (or throws)        | Optional                             |
| Not handled         | Compile error                 | Crash at runtime                     |
| When caught         | Same – program continues      | Same – program continues             |
| Use when            | Caller must handle            | Wrong input / programming mistake    |
| Example             | InsufficientBalanceException  | InvalidAgeException                  |

- Only difference → **which class you extend** → decides if Java forces handling
- Example: parcel must be signed for (checked) vs left at the door (unchecked)
- Name ends with **Exception**
- Spring Boot → mostly **unchecked** → handled with `@ControllerAdvice` (Week 11)

---

## 12. try-with-resources (Java 7)

- **Automatically closes** resources after use
- Resource = must be closed → Scanner, file, DB connection
- Must implement **AutoCloseable**
- **Why:** forgetting to close → memory / connection leaks
- Example: automatic door → closes by itself

### Old way vs new way
```java
// Old way – finally
Scanner sc = new Scanner(System.in);
try {
    int n = sc.nextInt();
} finally {
    sc.close();
}

// New way
try (Scanner sc = new Scanner(System.in)) {
    int n = sc.nextInt();
}   // closed automatically
```

### See it close automatically
```java
// File: AutoCloseDemo.java

class MyResource implements AutoCloseable {
    MyResource() {
        System.out.println("1. Resource opened");
    }

    void use() {
        System.out.println("2. Using resource");
    }

    @Override
    public void close() {
        System.out.println("3. Resource closed automatically");
    }
}

public class AutoCloseDemo {
    public static void main(String[] args) {
        try (MyResource r = new MyResource()) {
            r.use();
        }
        System.out.println("4. Program continues");
    }
}
```
**Output**
```
1. Resource opened
2. Using resource
3. Resource closed automatically
4. Program continues
```

### Write and read a file
```java
// File: FileTryWithResources.java

import java.io.BufferedReader;
import java.io.FileReader;
import java.io.FileWriter;
import java.io.IOException;

public class FileTryWithResources {
    public static void main(String[] args) {

        try (FileWriter fw = new FileWriter("notes.txt")) {
            fw.write("Java is fun\n");
            fw.write("Exceptions done");
            System.out.println("File written");
        } catch (IOException e) {
            System.out.println("Write error: " + e.getMessage());
        }

        try (BufferedReader br = new BufferedReader(new FileReader("notes.txt"))) {
            String line;
            while ((line = br.readLine()) != null) {
                System.out.println(line);
            }
        } catch (IOException e) {
            System.out.println("Read error: " + e.getMessage());
        }
    }
}
```
**Output**
```
File written
Java is fun
Exceptions done
```

### Multiple resources
```java
try (FileReader fr = new FileReader("a.txt");
     BufferedReader br = new BufferedReader(fr)) {
}
```
- Separate with `;` → closed in **reverse order**

### ❓ In try-with-resources, are catch / finally needed?
- **Optional** → `try (resource) { }` alone is allowed
- Why → Java auto-closes → no need of finally
- But resource throws **checked** exception → need catch or throws

```java
// ✅ Scanner – no checked exception → alone OK
try (Scanner sc = new Scanner(System.in)) {
    System.out.println("Hello " + sc.nextLine());
}

// ❌ FileReader – checked → compile error
try (FileReader fr = new FileReader("data.txt")) {
}

// ✅ fix
try (FileReader fr = new FileReader("data.txt")) {
} catch (IOException e) {
    System.out.println(e.getMessage());
}
```

| Point     | Normal try          | try-with-resources |
|-----------|---------------------|--------------------|
| try alone | Not allowed         | Allowed            |
| catch     | Needed (or finally) | Optional           |
| finally   | Needed (or catch)   | Optional           |

| Resource                               | Checked exception? | try ( ) alone OK? |
|----------------------------------------|--------------------|-------------------|
| `Scanner(System.in)`                   | No                 | Yes               |
| FileReader, FileWriter, BufferedReader | Yes (IOException)  | No – catch/throws |
| DB Connection (JDBC)                   | Yes (SQLException) | No – catch/throws |

---

## 13. throw vs throws

| Point       | throw                            | throws                                 |
|-------------|----------------------------------|----------------------------------------|
| Meaning     | Actually throw an exception      | Declare that method may throw          |
| Where       | Inside method body               | Method signature                       |
| Followed by | Exception **object** (`new ...`) | Exception **class name**               |
| How many    | One at a time                    | Many (comma separated)                 |
| Syntax      | `throw new Exception("msg");`    | `void m() throws IOException { }`      |
| Handles it? | No                               | No – passes to caller                  |
| Used for    | Raise problem when rule broken   | Pass handling responsibility to caller |
| Story       | Throwing the ball                | Warning label on the box               |

---

## Rules to remember

### throw
- Inside method, followed by **object** → `throw new X("msg");`
- **One** exception at a time
- After throw → current method stops
- Checked → method needs `throws` or try-catch
- Unchecked → throws not needed (catch somewhere)
- No try block needed if throws is used
- `throw` not needed in main

### throws
- In **method signature**, followed by **class name**
- Many allowed → `throws A, B`
- Doesn't handle → only passes upward
- Same method → no try-catch needed
- Caller → try-catch **or** throws again
- Compiler trusts the **label** → even if nothing risky inside, caller must handle (checked)
- Exception can happen without `throw` → Java methods (FileReader) throw internally

### main
- Checked exception not caught → main must write throws (else compile error)
- main catches → no throws needed
- `main throws Exception` → JVM → crash
- Best practice → catch in main

### Why checked is forced
- Checked = outside problems → must be ready → forced
- Unchecked = coding mistakes → fix code → not forced

### Program flow
- throw → method stops → Java searches **upward** for catch (propagation)
- Catch found → continues after catch
- No catch → JVM → stack trace → crash
- Lines in try after exception → skipped
- Lines after catch → run normally
- **Only catch** makes the program continue

### try rules
- Normal try → must have catch or finally
- try-with-resources → catch & finally optional (unless checked exception)

### Custom exceptions
- extends Exception → checked (forced), extends RuntimeException → unchecked
- Constructor → `super(message)`
- Name ends with **Exception**

### try-with-resources
- Resource in `try ( )` → auto closed
- Must implement AutoCloseable
- Multiple → `;` → reverse order closing

---

## Interview questions
- throw vs throws? → Throw object inside method vs declare in signature
- throw multiple at once? → No, one at a time
- throws multiple? → Yes, comma separated
- Throw checked without throws? → Compile error (unless try-catch)
- Throw unchecked without throws? → Allowed
- Method has throws, need try-catch inside it? → No, caller handles
- Does throws handle the exception? → No, only passes to caller
- Why does Java force checked exceptions? → Outside problems, must not forget to handle
- Exception propagation? → Exception travels up the call chain until caught, else JVM stops program
- Does main need throws? → Only if a checked exception is not caught in main
- Method declares throws but never throws – caller must catch? → Yes, compiler trusts the label
- What makes program continue? → Only catch
- After catch, do next methods run? → Yes
- Lines in try after exception? → Skipped
- Custom exception? → Own class extending Exception or RuntimeException
- Checked vs unchecked custom? → Forced handling vs optional
- try-with-resources? → Auto-closes resources (Java 7)
- catch/finally needed in try-with-resources? → Optional (unless checked exception)
- Multiple resources closing order? → Reverse order