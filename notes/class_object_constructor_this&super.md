# Class, Object, Constructors, this & super

---

## Class & Object

- **Class** = blueprint / plan
- **Object** = real thing made from the class
- Example: house plan (class) → real houses (objects)
- **Why:** create many similar things from one design

| Story         | Java                    |
|---------------|-------------------------|
| House plan    | Class                   |
| Real houses   | Objects                 |
| Colour, rooms | Variables (what it has) |
| Open door     | Methods (what it does)  |

```java
public class Employee {
    String name;          // variable
    double salary;

    void work() {         // method
        System.out.println(name + " is working");
    }
}

Employee e1 = new Employee();   // create object
e1.name = "Amit";
e1.salary = 90000;
e1.work();                      // Amit is working

Employee e2 = new Employee();   // another object
e2.name = "Priya";
```

| Code             | Meaning                        |
|------------------|--------------------------------|
| `Employee e1`    | Variable that points to object |
| `new Employee()` | Create object in memory (heap) |
| `e1.name`        | Access variable using dot      |
| `e1.work()`      | Call method using dot          |

- Each object has its **own copy** of variables (Amit's salary ≠ Priya's salary)

### Class vs Object
| Point        | Class           | Object              |
|--------------|-----------------|---------------------|
| What         | Blueprint       | Real thing          |
| Memory       | No data memory  | Gets memory (heap)  |
| How many     | Written once    | Many can be created |
| Created with | `class` keyword | `new` keyword       |
| Example      | `Employee`      | Amit, Priya         |

---

## Constructors

- Special method that runs **automatically** when object is created (`new`)
- Job → set **starting values**
- Example: naming a baby at birth
- **Why:** set values in one line → `new Employee("Amit", 90000)`

### Without vs with constructor
```java
// Without – many lines
Employee e1 = new Employee();
e1.name = "Amit";
e1.salary = 90000;

// With – one line
Employee e1 = new Employee("Amit", 90000);
```

### Types
| Type          | Who writes  | Example                               |
|---------------|-------------|---------------------------------------|
| Default       | Java (auto) | Given only if we write no constructor |
| No-argument   | We write    | `Employee() { }`                      |
| Parameterized | We write    | `Employee(String n, double s) { }`    |

```java
class Employee {
    String name;
    double salary;

    Employee() {                              // no-argument
        name = "Unknown";
    }

    Employee(String name, double salary) {    // parameterized
        this.name = name;
        this.salary = salary;
    }
}

Employee e1 = new Employee();                 // name = Unknown
Employee e2 = new Employee("Amit", 90000);    // name = Amit
```

### Constructor overloading
- Many constructors in one class with **different parameters**
- Java picks the right one based on values passed
```java
Employee() { }
Employee(String name) { }
Employee(String name, double salary) { }
```

### Constructor vs Method
| Point       | Constructor            | Method              |
|-------------|------------------------|---------------------|
| Name        | Same as class          | Any name            |
| Return type | None (not even void)   | Must have (or void) |
| Called      | Automatically by `new` | We call it          |
| Job         | Set starting values    | Do some work        |
| Inherited   | No                     | Yes                 |

---

## this keyword

- `this` = **current object** (me / myself)
- **Why:** when parameter name and variable name are same

```java
class Student {
    String name;

    Student(String name) {
        name = name;          // wrong – both are parameter, variable stays null
        this.name = name;     // correct – my variable = parameter
    }
}
```
- `this.name` → object's variable (the box)
- `name` → parameter (value coming in)

### Uses
| Use                          | Example               | Where              |
|------------------------------|-----------------------|--------------------|
| Current object's variable    | `this.name = name;`   | Constructor/method |
| Call current object's method | `this.study();`       | Constructor/method |
| Call another constructor     | `this("Unknown", 0);` | Constructor only   |

### Constructor chaining with this()
```java
class Student {
    String name;
    int marks;

    Student() {
        this("Unknown", 0);    // calls constructor below
    }

    Student(String name, int marks) {
        this.name = name;
        this.marks = marks;
    }
}
```
- **Why:** reuse constructor code, no repeating

---

## super keyword

- `super` = **parent class** (my father)
- Works only with inheritance → `extends`
- Child class gets parent's variables & methods

### Example: Father → Daughter
```java
class Father {
    String surname;
    String city = "Mysuru";

    Father(String surname) {
        this.surname = surname;
    }

    void cook() {
        System.out.println("Father cooks sambar");
    }
}

class Daughter extends Father {
    String name;
    String city = "Bengaluru";

    Daughter(String name, String surname) {
        super(surname);          // call parent constructor (1st line)
        this.name = name;        // set own variable
    }

    void cook() {
        System.out.println("Sahana cooks pasta");
    }

    void show() {
        this.cook();                     // Sahana cooks pasta (mine)
        super.cook();                    // Father cooks sambar (father's)
        System.out.println(this.city);   // Bengaluru (mine)
        System.out.println(super.city);  // Mysuru (father's)
    }
}

Daughter d = new Daughter("Sahana", "Rao");
```

### Uses
| Use                     | Example         | Where              |
|-------------------------|-----------------|--------------------|
| Call parent constructor | `super(name);`  | Constructor only   |
| Parent's variable       | `super.city`    | Constructor/method |
| Parent's method         | `super.cook();` | Constructor/method |

---

## this vs super
| Point       | this (me)                    | super (my parent)          |
|-------------|------------------------------|----------------------------|
| Refers to   | Current object               | Parent class               |
| Variable    | `this.city` → mine           | `super.city` → parent's    |
| Method      | `this.cook()` → my method    | `super.cook()` → parent's  |
| Constructor | `this()` → same class        | `super()` → parent class   |
| Needs `extends` | No                       | Yes                        |

---

## Rules to remember

### Class & Object
- Class name → PascalCase → `Employee`
- Object is created only with `new`
- One `.java` file can have only **one public class**, and file name = public class name
- Each object has its own copy of instance variables

### Constructor
- Name **must be same** as class name
- **No return type** (adding `void` makes it a normal method)
- Runs automatically when `new` is used
- Java gives **default constructor** only if we write **no constructor**
- If we write any constructor → default is **not** given → `new Employee()` gives error
- Constructors are **not inherited**
- Can be overloaded (different parameters)

### this
- `this` = current object
- `this.variable` / `this.method()` → in constructors and methods
- `this()` → **only inside constructor**, must be **first line**
- Cannot use `this` in **static** methods (like `main`)

### super
- `super` = parent class, needs `extends`
- `super.variable` / `super.method()` → in constructors and methods
- `super()` → **only inside constructor**, must be **first line**
- If not written, Java **automatically** adds `super()` (calls parent's no-arg constructor)
- If parent has no no-arg constructor → must call `super(values)` yourself, else error
- Cannot use `super` in **static** methods

### this() and super() together
- Cannot use **both** `this()` and `super()` in the same constructor (both need first line)

### Where they can be used
| Form                   | Constructor   | Normal method | Static method (main) |
|------------------------|---------------|---------------|----------------------|
| `this.x`, `this.m()`   | Yes           | Yes           | No                   |
| `super.x`, `super.m()` | Yes           | Yes           | No                   |
| `this()`               | Yes (1st line)| No            | No                   |
| `super()`              | Yes (1st line)| No            | No                   |

---

## Interview questions
- Class vs object? → Blueprint vs real thing
- How to create object? → `new` keyword
- What is a constructor? → Special method run by `new` to set starting values
- Can constructor have return type? → No
- Default constructor? → Given by Java when we write none
- Write parameterized constructor, call `new Employee()`? → Error
- Constructor overloading? → Many constructors with different parameters
- Are constructors inherited? → No
- What is `this`? → Current object
- What is `super`? → Parent class
- `this()` vs `super()`? → Same class vs parent constructor, both must be first line
- Can we use `this()` and `super()` together? → No
- Can we use `this` in main? → No, main is static