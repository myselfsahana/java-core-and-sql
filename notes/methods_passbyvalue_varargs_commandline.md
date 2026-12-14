# Methods, Pass-by-value, Varargs, Command-line Args

---

## Methods

- Block of code with a name that does **one job**
- Write once, call many times
- Example: mixer grinder → input (fruits) → job → output (juice)

### Why
| Reason     | Meaning                            |
|------------|------------------------------------|
| Reuse      | Write once, use many times         |
| Clean code | Big program split into small parts |
| Easy fix   | Fix bug in one place               |

### Syntax
```java
returnType methodName(parameters) {
    return value;
}

static int add(int a, int b) {
    return a + b;
}

int result = add(5, 3);   // 8
```

| Part       | Meaning                          |
|------------|----------------------------------|
| `static`   | Can be called directly from main |
| `int`      | Return type (what it gives back) |
| `add`      | Method name (camelCase)          |
| `int a, b` | Parameters (inputs)              |
| `return`   | Sends answer back                |

- **Parameter** → variable in definition (`int a`)
- **Argument** → actual value sent (`5`)

### return vs void
| Point    | Return value         | void               |
|----------|----------------------|--------------------|
| Gives    | A value              | Nothing            |
| Use when | Need result later    | Just do something  |
| Call     | `int x = square(4);` | `greet("Sahana");` |

```java
static int square(int n) {          // returns value
    return n * n;
}

static void greet(String name) {    // returns nothing
    System.out.println("Hello " + name);
}
```

---

## Pass-by-value

- When you send a variable to a method, Java sends a **copy** of the value
- Method works on the copy → **original does not change**
- Example: giving a photocopy of notes – friend writes on copy, original stays clean

```java
static void change(int x) {
    x = 100;               // changes only the copy
}

int num = 10;
change(num);
System.out.println(num);   // 10 (unchanged)
```

### Step by step
```
1. main:   num = 10
2. change: x = 10      (copy)
3. change: x = 100     (only copy changes)
4. main:   num = 10    (original safe)
```

### Arrays / objects
- Java copies the **address**, so the copy points to the **same array**
- Changes inside the array **are seen** outside
- Example: copy of house key → opens the same house

```java
static void changeArray(int[] arr) {
    arr[0] = 99;
}

int[] nums = {1, 2, 3};
changeArray(nums);
System.out.println(nums[0]);   // 99 (changed)
```

| Type      | What is copied | Method can change original?               |
|-----------|----------------|-------------------------------------------|
| Primitive | Value          | No                                        |
| Object    | Address        | Yes – contents, No – can't replace object |

- Java is **always pass-by-value**

---

## Varargs

- **Variable arguments** → method can take **any number** of values (0, 1, 2, ...)
- Syntax → `type... name`
- Java stores the values as an **array** inside the method
- Example: shopping bag – holds any number of items

### Problem without varargs
```java
static int add(int a, int b) { }
static int add(int a, int b, int c) { }   // need many methods
```

### With varargs (one method for all)
```java
static int add(int... nums) {
    int sum = 0;
    for (int n : nums) {
        sum = sum + n;
    }
    return sum;
}

add();               // 0
add(5, 10);          // 15
add(1, 2, 3, 4, 5);  // 15
```
```
add(5, 10, 15)  →  nums = [5, 10, 15]
```

### With other parameter
```java
static void showMarks(String name, int... marks) {
    System.out.println(name + " has " + marks.length + " marks");
}

showMarks("Sahana", 80, 90, 75);   // Sahana has 3 marks
```

### Rules
| Rule                        | Correct                       | Wrong                         |
|-----------------------------|-------------------------------|-------------------------------|
| Only one varargs per method | `(int... nums)`               | `(int... a, int... b)`        |
| Must be the last parameter  | `(String name, int... marks)` | `(int... marks, String name)` |

---

## Command-line Arguments

- Values given to the program **before it starts** (along with the run command)
- Java stores them **automatically** in `String[] args` of `main`
- We only **read** them (no need to store them in args ourselves)
- Program does **not wait** for typing

```java
public static void main(String[] args) {
    System.out.println("Hello " + args[0]);
}
```
```
java Greet Sahana     →   Hello Sahana
```

### Scanner vs Command-line args
| Point           | Scanner              | Command-line args     |
|-----------------|----------------------|-----------------------|
| Input given     | After program starts | Before program starts |
| Program waits?  | Yes                  | No                    |
| Value stored in | Our variable         | `args[0]`, `args[1]`  |

### Where to give values

**IntelliJ**
1. Run the program once with ▶ (creates run configuration)
2. Click dropdown next to ▶ (class name) → **Edit Configurations**
3. Select the class under **Application**
4. Type values in **Program arguments** (if not visible → Modify options → Program arguments)
5. OK → Run

**Command Prompt**
```
javac Greet.java
java Greet Sahana Bengaluru
```

### How values are stored
- Space = separator → each word goes to a separate index
- Double quotes = keep words together in one index

| You type                 | Result                                          |
|--------------------------|-------------------------------------------------|
| `Sahana Java Bengaluru`  | args[0]=Sahana, args[1]=Java, args[2]=Bengaluru |
| `"Sahana Rao" Bengaluru` | args[0]=Sahana Rao, args[1]=Bengaluru           |

### Reading values
```java
System.out.println(args.length);   // how many values

String name = args[0];             // store in our own variable

for (String a : args) {            // print all values
    System.out.println(a);
}
```

### Numbers (always String → convert)
```java
// Program arguments: 10 20
System.out.println(args[0] + args[1]);   // 1020 (text joined) ❌

int a = Integer.parseInt(args[0]);       // "10" → 10
int b = Integer.parseInt(args[1]);       // "20" → 20
System.out.println(a + b);               // 30 (maths) ✅
```
- Decimal → `Double.parseDouble(args[0])`

### Errors to remember
| Error                          | When                      | Fix                       |
|--------------------------------|---------------------------|---------------------------|
| ArrayIndexOutOfBoundsException | No / fewer values given   | Check `args.length` first |
| NumberFormatException          | `Integer.parseInt("abc")` | Give only numbers         |

```java
if (args.length < 2) {
    System.out.println("Please give 2 numbers");
    return;   // stops the program here
}
```

### Where used in real life
- Give settings when starting an app → `java MyApp --port=8080`
- Spring Boot apps also accept arguments like this

---

## Interview questions

### Methods
- What is a method? → Named reusable block that does one task
- Parameter vs argument? → Definition variable vs actual value
- void? → Returns nothing

### Pass-by-value
- Pass-by-value or reference? → Always pass-by-value (method gets a copy)
- Why array changes but int doesn't? → Array's address is copied (same array)

### Varargs
- What is varargs? → `int... nums`, any number of values
- Rules? → Only one, must be last parameter

### Command-line args
- What is `String[] args`? → Array that holds command-line arguments
- Type? → Always String
- Use as number? → `Integer.parseInt(args[0])`
- No arguments, then `args[0]`? → ArrayIndexOutOfBoundsException
- Pass a sentence as one argument? → Use double quotes
- Scanner vs command-line args? → Input during run vs before run