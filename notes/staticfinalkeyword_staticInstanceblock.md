# static, final, Static & Instance Blocks

---

## 1. static

- **Belongs to the class**, not to any object
- **One copy**, shared by all objects
- Value **can change** (static ≠ final)
- Can use **without creating an object** → `ClassName.member`
- Example: college – each student has own name (instance), all students share one college name (static)

### 1.1 Static variable

```java
// File: StaticVariableDemo.java

class Student {
    String name;                          // instance → each object has own copy
    static String college = "RV College"; // static   → one shared copy
}

public class StaticVariableDemo {
    public static void main(String[] args) {

        Student s1 = new Student();
        s1.name = "Sahana";

        Student s2 = new Student();
        s2.name = "Priya";

        System.out.println(s1.name + " - " + Student.college);
        System.out.println(s2.name + " - " + Student.college);

        Student.college = "BMS College";   // change once → changes for all

        System.out.println(s1.name + " - " + Student.college);
        System.out.println(s2.name + " - " + Student.college);
    }
}
```
**Output**
```
Sahana - RV College
Priya - RV College
Sahana - BMS College
Priya - BMS College
```
```
s1 → name = Sahana  ┐
s2 → name = Priya   ├──▶ college = "BMS College"  (ONE shared copy)
```

---

### 1.2 Counting objects (static vs non-static)

```java
// File: CounterDemo.java

class StudentA {
    int count = 0;              // NOT static → each object has own box

    StudentA() {
        count++;
    }
}

class StudentB {
    static int count = 0;       // static → one shared box

    StudentB() {
        count++;
    }
}

public class CounterDemo {
    public static void main(String[] args) {

        // Non-static
        StudentA a1 = new StudentA();
        StudentA a2 = new StudentA();
        StudentA a3 = new StudentA();
        System.out.println("Non-static: " + a1.count + ", " + a2.count + ", " + a3.count);

        // Static
        new StudentB();
        new StudentB();
        new StudentB();
        System.out.println("Static: " + StudentB.count);
    }
}
```
**Output**
```
Non-static: 1, 1, 1
Static: 3
```

| Point          | Non-static                    | Static                 |
|----------------|-------------------------------|------------------------|
| Boxes          | 3 (one per object)            | 1 (shared)             |
| How to print   | `a1.count`, `a2.count`...     | `StudentB.count`       |
| Output         | 1, 1, 1                       | 3                      |

- Example: own attendance sheet (non-static) vs one register at the door (static)

---

### 1.3 Static method

```java
// File: StaticMethodDemo.java

class MathHelper {
    static int square(int n) {       // static method
        return n * n;
    }
}

public class StaticMethodDemo {
    public static void main(String[] args) {
        int result = MathHelper.square(5);   // no object needed
        System.out.println(result);
    }
}
```
**Output**
```
25
```
- Built-in examples → `Math.max(5, 10)`, `Integer.parseInt("25")`, `Arrays.sort(arr)`

---

### 1.4 Access rules – static vs instance

| From → To       | static member | instance member   |
|-----------------|---------------|-------------------|
| static method   | Yes (direct)  | No (needs object) |
| instance method | Yes (direct)  | Yes (direct)      |

```java
// File: AccessRulesDemo.java

class Student {
    String name = "Sahana";               // instance variable
    static String college = "RV College"; // static variable

    void study() {                        // instance method
        System.out.println(name + " is studying");
    }

    static void showCollege() {           // static method
        System.out.println("College: " + college);
    }

    // Rule 1: static → static ✅
    static void rule1() {
        System.out.println(college);
        showCollege();
    }

    // Rule 2: static → instance ❌ (needs object)
    static void rule2() {
        // System.out.println(name);   ❌ error: whose name? no object
        // study();                    ❌ error

        Student s = new Student();     // ✅ fix: create object
        System.out.println(s.name);
        s.study();
    }

    // Rule 3: instance → static ✅
    void rule3() {
        System.out.println(college);
        showCollege();
    }

    // Rule 4: instance → instance ✅
    void rule4() {
        System.out.println(name);
        study();
    }

    // Rule 5: no this / super in static ❌
    static void rule5() {
        // System.out.println(this.name);   ❌ error: no current object
    }
}

public class AccessRulesDemo {
    public static void main(String[] args) {

        System.out.println("--- Rule 1 ---");
        Student.rule1();             // static → call with class name

        System.out.println("--- Rule 2 ---");
        Student.rule2();

        Student st = new Student();  // instance methods need object
        System.out.println("--- Rule 3 ---");
        st.rule3();

        System.out.println("--- Rule 4 ---");
        st.rule4();
    }
}
```
**Output**
```
--- Rule 1 ---
RV College
College: RV College
--- Rule 2 ---
Sahana
Sahana is studying
--- Rule 3 ---
RV College
College: RV College
--- Rule 4 ---
Sahana
Sahana is studying
```

| Rule | From → To            | Allowed? | Why                                  |
|------|----------------------|----------|--------------------------------------|
| 1    | static → static      | Yes      | Both belong to class                 |
| 2    | static → instance    | No       | No object → "whose name?" → create object |
| 3    | instance → static    | Yes      | Static is shared by all              |
| 4    | instance → instance  | Yes      | Called on an object → knows "whose"  |
| 5    | `this`/`super` in static | No   | No current object                    |

- Example: college office (static) can't say "my name" → must call a student (object)

---

### 1.5 Why main is static

```java
// File: MainStaticDemo.java

public class MainStaticDemo {
    int x = 10;          // instance variable

    public static void main(String[] args) {
        // System.out.println(x);   ❌ error: main is static

        MainStaticDemo d = new MainStaticDemo();   // ✅ create object first
        System.out.println(d.x);
    }
}
```
**Output**
```
10
```
- JVM calls `main` **before any object exists** → so main must be static
- Inside main → create object first to use instance members

---

## 2. final

- **Cannot be changed** (locked)

| Used on  | Meaning                       | Example                |
|----------|-------------------------------|------------------------|
| Variable | Value can't change (constant) | `final int MAX = 100;` |
| Method   | Can't be overridden           | `final void show()`    |
| Class    | Can't be extended             | `final class String`   |

### 2.1 final variable, constant, blank final

```java
// File: FinalVariableDemo.java

class Bank {
    static final double INTEREST_RATE = 7.5;   // constant (static + final)
    final int accountNo;                        // blank final

    Bank(int accountNo) {
        this.accountNo = accountNo;             // set once in constructor
    }
}

public class FinalVariableDemo {
    public static void main(String[] args) {

        final double PI = 3.14159;
        // PI = 3.0;                       ❌ error: can't change final

        System.out.println("PI: " + PI);
        System.out.println("Interest: " + Bank.INTEREST_RATE);
        // Bank.INTEREST_RATE = 8.0;       ❌ error

        Bank b = new Bank(1001);
        System.out.println("Account: " + b.accountNo);
        // b.accountNo = 2002;             ❌ error
    }
}
```
**Output**
```
PI: 3.14159
Interest: 7.5
Account: 1001
```
- Constant → `static final` + UPPER_CASE name
- Blank final → no value at declaration, set **once** in constructor
- Example: date of birth never changes

---

### 2.2 final method and final class

```java
// File: FinalMethodClassDemo.java

class Bank {
    final void calculateTax() {               // final method
        System.out.println("Tax as per govt rules");
    }
}

class MyBank extends Bank {
    // void calculateTax() { }               ❌ error: can't override final method
}

final class Vehicle {                          // final class
    void start() {
        System.out.println("Vehicle started");
    }
}

// class Car extends Vehicle { }             ❌ error: can't extend final class

public class FinalMethodClassDemo {
    public static void main(String[] args) {
        MyBank mb = new MyBank();
        mb.calculateTax();          // uses parent's final method

        Vehicle v = new Vehicle();  // final class can still create objects
        v.start();
    }
}
```
**Output**
```
Tax as per govt rules
Vehicle started
```
- final method → protect important logic
- final class → no child classes (objects can still be created)
- `String` is a final class

---

### 2.3 final reference

```java
// File: FinalReferenceDemo.java

public class FinalReferenceDemo {
    public static void main(String[] args) {

        final StringBuilder sb = new StringBuilder("Hi");
        sb.append(" Sahana");             // ✅ object content can change
        System.out.println(sb);

        // sb = new StringBuilder("Bye"); ❌ error: can't point to new object
    }
}
```
**Output**
```
Hi Sahana
```
- final locks the **variable** (which object it points to), not the object's content

---

## 3. Static Block

- Runs **once** when the class is **loaded**, before `main`
- **Use:** set up static variables (load settings, DB connection once)
- Example: building the college – done once before students join

```java
// File: StaticBlockDemo.java

public class StaticBlockDemo {
    static String appName;

    static {
        System.out.println("Static block runs");
        appName = "Employee App";
    }

    public static void main(String[] args) {
        System.out.println("Main method runs");
        System.out.println("App: " + appName);
    }
}
```
**Output**
```
Static block runs
Main method runs
App: Employee App
```

---

## 4. Instance Block

- Runs **every time an object is created**, **before the constructor**
- **Use:** common code for every object (rarely used)
- Example: giving every new student an ID card before admission

```java
// File: InstanceBlockDemo.java

class Student {
    {
        System.out.println("Instance block runs");
    }

    Student() {
        System.out.println("Constructor runs");
    }
}

public class InstanceBlockDemo {
    public static void main(String[] args) {
        new Student();
        new Student();
    }
}
```
**Output**
```
Instance block runs
Constructor runs
Instance block runs
Constructor runs
```

### Static block vs Instance block
| Point          | Static block        | Instance block            |
|----------------|---------------------|---------------------------|
| Syntax         | `static { }`        | `{ }`                     |
| Runs when      | Class is loaded     | Object is created         |
| How many times | Once                | Every object              |
| Runs before    | main                | Constructor               |
| Can use        | Only static members | Static + instance members |

---

## 5. Execution Order

```java
// File: OrderDemo.java

public class OrderDemo {

    static {
        System.out.println("1. Static block");
    }

    {
        System.out.println("3. Instance block");
    }

    OrderDemo() {
        System.out.println("4. Constructor");
    }

    public static void main(String[] args) {
        System.out.println("2. Main method");
        new OrderDemo();
        new OrderDemo();
    }
}
```
**Output**
```
1. Static block
2. Main method
3. Instance block
4. Constructor
3. Instance block
4. Constructor
```
```
Class loads → static block (ONCE) → main → each object: instance block → constructor
```

---

## Rules to remember

### static
- Belongs to **class**, one shared copy
- Value **can change** (static ≠ final)
- Access with class name → `ClassName.member`
- Static method → can use static members directly
- Static method → **can't** use instance members directly → create object first
- Static method → can't use `this` or `super`
- Instance method → can use both static & instance members
- Static method can't be overridden (method hiding)
- `main` is static → JVM calls it without object → create object inside main to use instance members

### final
- final variable → can't change
    - must be given value at declaration **or** once in constructor (blank final)
- final method → can't override
- final class → can't extend (objects can still be created)
- final reference → can't point to new object, but content can change
- Constants → `static final` + UPPER_CASE

### Blocks
- Static block → **once**, when class loads, before main
- Instance block → **every object**, before constructor
- Many static blocks → run in the order written
- Order → static block → main → instance block → constructor

### File rule
- One `.java` file can have many classes, but only **one public class**
- File name must be the **public class name**

---

## Interview questions
- static? → Belongs to class, one shared copy
- Static vs instance variable? → Shared vs one per object
- Can static value change? → Yes (final makes it unchangeable)
- Static method use instance variable? → Not directly, needs object
- `this` in static method? → No
- Why main is static? → JVM calls it without creating object
- final variable / method / class? → Constant / can't override / can't extend
- Is String final? → Yes
- Final object content change? → Yes, only reference is locked
- Blank final? → Final variable set once in constructor
- Static block runs? → Once when class loads, before main
- Instance block runs? → Every object, before constructor
- Execution order? → Static block → main → instance block → constructor
- Override static method? → No (method hiding)