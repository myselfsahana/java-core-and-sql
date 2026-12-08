# Java Notes

## JDK, JRE, JVM

### Full forms
| Short | Full form |
|---|---|
| JDK | Java Development Kit |
| JRE | Java Runtime Environment |
| JVM | Java Virtual Machine |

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

| Tool | Purpose |
|---|---|
| `javac` | Compiler: `.java` → `.class` (bytecode) |
| `java` | Starts the JVM to run a program |
| `jar` | Packages classes into a `.jar` file |
| `javadoc` | Creates documentation |
| `jdb` | Debugger |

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
| | JDK | JRE | JVM |
|---|---|---|---|
| Purpose | Develop + compile + run | Run | Execute bytecode |
| Contains | JRE + tools | JVM + libraries | ClassLoader, Interpreter, JIT, GC |
| Has `javac`? | ✅ | ❌ | ❌ |
| Used by | Developers | End users | Inside JRE |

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