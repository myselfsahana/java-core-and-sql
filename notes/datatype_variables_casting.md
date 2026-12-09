# Java Notes

---

## JDK, JRE, JVM

### Full forms
| Short | Full form                |
|-------|--------------------------|
| JDK   | Java Development Kit     |
| JRE   | Java Runtime Environment |
| JVM   | Java Virtual Machine     |

### Meaning
- **JDK** – Software kit used to **develop** Java applications. Contains JRE + development tools.
- **JRE** – Environment needed to **run** Java applications. Contains JVM + libraries.
- **JVM** – Virtual machine that **executes** Java bytecode (`.class` files).

```
JDK = JRE + Development Tools
JRE = JVM + Libraries
JVM = Executes Bytecode
```

**JDK ⊃ JRE ⊃ JVM**

---

### Job of each

#### JDK – Develop
- Write, compile and run Java programs
- Provides tools:

| Tool      | Purpose                                 |
|-----------|-----------------------------------------|
| `javac`   | Compiler: `.java` → `.class` (bytecode) |
| `java`    | Starts the JVM to run a program         |
| `jar`     | Packages classes into a `.jar` file     |
| `javadoc` | Creates documentation                   |
| `jdb`     | Debugger                                |

- Used by: **Developers**

#### JRE – Run
- Provides everything needed to **run** a Java program
- Contains:
    - JVM
    - Core libraries (`String`, `Scanner`, `ArrayList`, `Math`)
    - Supporting files
- ❌ Cannot compile (no `javac`)
- Used by: **End users** (only run apps)
- Since Java 11, no separate JRE download – comes inside JDK

#### JVM – Execute
1. **Load** – ClassLoader loads the `.class` file
2. **Verify** – Bytecode Verifier checks code is safe
3. **Execute** – Interpreter (line by line) + JIT compiler (fast machine code)
4. **Manage memory** – Heap, Stack + Garbage Collector cleans unused objects

- JVM is **platform dependent** (separate JVM for Windows, Mac, Linux)
- Bytecode is **platform independent** → "Write once, run anywhere"

---

### Summary table
|              | JDK                     | JRE             | JVM                               |
|--------------|-------------------------|-----------------|-----------------------------------|
| Purpose      | Develop + compile + run | Run             | Execute bytecode                  |
| Contains     | JRE + tools             | JVM + libraries | ClassLoader, Interpreter, JIT, GC |
| Has `javac`? | ✅                      | ❌              | ❌                                |
| Used by      | Developers              | End users       | Inside JRE                        |

---

### Interview answer
> "The JVM executes Java bytecode – it loads, verifies, runs the code and manages memory with garbage collection.
> The JRE contains the JVM plus core libraries needed to run Java applications.
> The JDK contains the JRE plus development tools like `javac` to compile code. Developers need the JDK; to only run an app, the JRE is enough."

---

## How Java Runs

```
.java  --javac-->  .class  --java-->  JVM  -->  Output
source   compile   bytecode   run
```

### Steps
1. **Write** source code → `HelloWorld.java`
2. **Compile** → `javac HelloWorld.java`
    - Checks syntax errors
    - Creates bytecode → `HelloWorld.class`
3. **Run** → `java HelloWorld` (starts JVM)
4. **Inside JVM**
    - **ClassLoader** → loads `.class` into memory
    - **Bytecode Verifier** → checks code is safe
    - **Execution Engine** → Interpreter (line by line) + JIT (fast machine code for repeated code)
    - **Memory** → Stack (methods, local variables), Heap (objects), Garbage Collector (removes unused objects)
5. **Output**

---

## Variables

- Named box in memory that stores a value → `int age = 25;`
- Value can change → `age = 26;`

### Declaration & Initialization
```java
int age;        // declaration
age = 25;       // initialization
int age = 25;   // both
```

### Naming rules
- Only letters, digits, `_`, `$` → `emp_name` ✅ `emp-name` ❌
- Can't start with digit → `age1` ✅ `1age` ❌
- No spaces → `joinDate` ✅ `join date` ❌
- No keywords → `total` ✅ `int` ❌
- Case-sensitive → `age` and `Age` are different
- camelCase for variables → `employeeSalary`
- UPPER_CASE for constants → `MAX_SIZE`

### Types of variables
| Point         | Local                | Instance                     | Static                           |
|---------------|----------------------|------------------------------|----------------------------------|
| Declared      | Inside method        | Inside class, outside method | Inside class with `static`       |
| Belongs to    | Method               | Each object                  | Class (shared)                   |
| Copies        | One per method call  | One per object               | Only one for whole class         |
| Default value | No                   | Yes                          | Yes                              |
| Lives until   | Method ends          | Object removed               | Program ends                     |
| Stored in     | Stack                | Heap (inside object)         | Class memory (with class data)   |
| How to access | Directly by name     | `object.name`                | `ClassName.name`                 |
| Modifiers     | Only `final` allowed | public, private, final, etc. | public, private, final, etc.     |
| Example       | `int hours = 8;`     | `String name;`               | `static String company = "TCS";` |

---

## Data Types

- Tells Java what kind of value a variable stores
- Two kinds: Primitive (8) and Non-primitive

### Whole number vs Decimal
- **Whole number** → number without a dot → `25`, `-5`, `1000` → use `int`
- **Decimal** → number with a dot → `2.5`, `99.99` → use `double`
- Example: employees count = 10 (`int`), salary = 65000.50 (`double`)

### Primitive (store actual value)
| Type    | Stores                | Size    | Example                     |
|---------|-----------------------|---------|-----------------------------|
| byte    | Very small whole no.  | 1 byte  | `byte b = 100;`             |
| short   | Small whole no.       | 2 bytes | `short s = 5000;`           |
| int     | Whole no. (most used) | 4 bytes | `int age = 25;`             |
| long    | Very big whole no.    | 8 bytes | `long p = 9876543210L;`     |
| float   | Decimals              | 4 bytes | `float price = 99.5f;`      |
| double  | Decimals (most used)  | 8 bytes | `double salary = 65000.50;` |
| char    | Single character      | 2 bytes | `char grade = 'A';`         |
| boolean | true / false          | -       | `boolean isActive = true;`  |

- `long` needs `L` → `9876543210L`
- `float` needs `f` → `99.5f`
- `char` → single quotes `'A'`, String → double quotes `"A"`

### Non-primitive (store reference)
- Do not store the value directly – they store the **address (reference)** of an object in memory
- Created from **classes** (built-in or our own)
- Have **methods** to work with the data → `name.length()`, `name.toUpperCase()`
- Can be **null** (no object)
- Name usually starts with a **capital letter**
- Examples:
    - String → `String name = "Sahana";`
    - Array → `int[] marks = {80, 90};`
    - Class → `Scanner sc = new Scanner(System.in);`
    - Our own class → `Employee e = new Employee();`

### Primitive vs Non-primitive
| Point       | Primitive    | Non-primitive       |
|-------------|--------------|---------------------|
| Stores      | Actual value | Reference (address) |
| Size        | Fixed        | Varies              |
| Starts with | Lowercase    | Uppercase           |
| Can be null | No           | Yes                 |
| Has methods | No           | Yes                 |

### Default values (class fields only)
| Type                   | Default  |
|------------------------|----------|
| byte, short, int, long | 0        |
| float, double          | 0.0      |
| char                   | '\u0000' |
| boolean                | false    |
| String / objects       | null     |

---

## Type Casting

- Converting a value from one data type to another
- Small → big = safe, Big → small = data may be lost
- Example: pouring water from small glass to big jug = safe, big jug to small glass = may spill

---

### 1. Widening (automatic)
- Small type → big type
- Java does it automatically
- No data loss
- Also called **implicit casting**
- Order → byte → short → int → long → float → double

```java
int age = 25;
double d = age;        // 25.0 (just .0 added)

int i = 100;
long l = i;            // 100

char c = 'A';
int code = c;          // 65
```

---

### 2. Narrowing (manual)
- Big type → small type
- Must write the type in brackets → `(type) value`
- Data **may** be lost (not always)
- Also called **explicit casting**
- Order → double → float → long → int → short → byte

```java
double price = 99.99;
int p = (int) price;      // 99 (decimal cut, not rounded)

int big = 130;
byte b = (byte) big;      // -126 (overflow – too big for byte, max 127)

long l = 50000L;
int i = (int) l;          // 50000 (fits, no loss)

double d = 7.5;
long x = (long) d;        // 7 (decimal cut)
```

#### Two types of data loss
- **Decimal part lost** → `(int) 99.99` = 99 (.99 gone)
- **Wrong value (overflow)** → `(byte) 130` = -126 (number too big)

#### Why write (type)?
- Without it → compile error: *possible lossy conversion*
- `(int)` means "I know data may be lost, I'm okay with it"
- Java checks the **type**, not the value
- Safe (widening) → automatic, risky (narrowing) → must confirm

#### When we use it
- Whole rupees only → `(int) 499.75` = 499
- Show full stars → `(int) 4.7` = 4
- Next letter → `(char) ('A' + 1)` = 'B'

#### Remember
- `(int)` cuts the decimal, it does **not** round
- To round → `Math.round(99.99)` = 100
- If the number fits in the smaller type, no data is lost

---

### 3. char ↔ int
- Computers store every character as a **number code** (ASCII / Unicode)
- `'A'` is stored as **65** inside
- char → int = **widening** (automatic, 2 bytes → 4 bytes)
- int → char = **narrowing** (manual, need `(char)`)

```java
char c = 'A';
int code = c;                 // 65 (automatic – char to int)
char next = (char) (c + 1);   // 'B' (manual – int to char)
```

**How `(char) (c + 1)` works:**
1. `c + 1` → 65 + 1 = 66 (result is int)
2. `(char) 66` → 'B'
3. No data lost here – 66 fits in char (0 to 65535)
4. Cast still needed – Java checks the **type**, not the value

| Character | Code |
|-----------|------|
| 'A'       | 65   |
| 'B'       | 66   |
| 'Z'       | 90   |
| 'a'       | 97   |
| 'z'       | 122  |
| '0'       | 48   |

**Uses:**
- Next letter → `(char) ('A' + 1)` = 'B'
- Check uppercase → `c >= 'A' && c <= 'Z'`
- Digit char to number → `'7' - '0'` = 7

---

### 4. Integer division trap
- int ÷ int = **int** → decimal part is thrown away
- If **any one** number is double → result is double

```java
int a = 5, b = 2;
a / b               // 2   (int ÷ int, .5 lost)
(double) a / b      // 2.5 (cast first, then divide) ✅
(double) (a / b)    // 2.0 (divide first, then cast) ❌
        5.0 / 2             // 2.5 (5.0 is already double)
```

**Remember:** cast **before** dividing, not after

**Where it matters:**
- Average → `(double) total / count`
- Percentage → `(double) obtained / total * 100`
    - `45 / 50 * 100` = 0 ❌
    - `(double) 45 / 50 * 100` = 90.0 ✅

---

### Widening vs Narrowing
| Point       | Widening         | Narrowing          |
|-------------|------------------|--------------------|
| Direction   | Small → Big      | Big → Small        |
| Done by     | Java (automatic) | Programmer         |
| Syntax      | `double d = i;`  | `int i = (int) d;` |
| Data loss   | No               | Possible           |
| Also called | Implicit         | Explicit           |

---

### Interview questions
- What is type casting? → Converting one data type to another
- Widening vs narrowing? → Automatic & safe vs manual & may lose data
- `(int) 9.99`? → 9 (cut, not rounded)
- How to round? → `Math.round(9.99)` = 10
- `5 / 2`? → 2, `(double) 5 / 2` → 2.5
- `(int) 'A'`? → 65
- `(byte) 130`? → -126 (overflow)
- Why is cast needed even if no data is lost? → Java checks type, not value