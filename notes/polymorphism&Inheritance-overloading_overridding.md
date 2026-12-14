# Inheritance & Polymorphism

---

## 1. Inheritance

- Child class **gets** variables & methods of parent class
- Keyword → `extends`
- Example: daughter inherits father's surname & house, and also has her own things
- Relationship → **IS-A** (Manager IS-A Employee, Dog IS-A Animal)

### Why
| Reason      | Meaning                                   |
|-------------|-------------------------------------------|
| Reuse code  | Write once in parent, all children get it |
| Less repeat | No copying same code in every class       |
| Easy update | Change parent → all children updated      |

### Syntax
```java
class Employee {                   // parent
    String name;

    void work() {
        System.out.println(name + " is working");
    }
}

class Manager extends Employee {   // child
    int teamSize;                  // own variable

    void conductMeeting() {        // own method
        System.out.println(name + " is conducting a meeting");
    }
}

Manager m = new Manager();
m.name = "Amit";        // from parent
m.teamSize = 5;         // own
m.work();               // from parent → Amit is working
m.conductMeeting();     // own
```

### What child gets
- Child gets all **non-private** variables & methods
- **private** → only inside same class, child can't access directly
- Example: father's car (non-private) ✅, father's bank PIN (private) ❌
- To use private data → parent gives a public method (getter)

```java
class Father {
    private int bankPin = 1234;

    public int getBankPin() {     // getter
        return bankPin;
    }
}

class Daughter extends Father {
    void test() {
        System.out.println(bankPin);        // ❌ error
        System.out.println(getBankPin());   // ✅ 1234
    }
}
```

### Types
```
Single          Multilevel        Hierarchical
Animal          Animal               Animal
  ↓               ↓               ↙    ↓    ↘
 Dog             Dog            Dog   Cat   Cow
                  ↓
                Puppy
```

| Type         | Meaning                      | With classes?        |
|--------------|------------------------------|----------------------|
| Single       | One parent → one child       | Yes                  |
| Multilevel   | Grandparent → parent → child | Yes                  |
| Hierarchical | One parent → many children   | Yes                  |
| Multiple     | One child ← two parents      | No (only interfaces) |

### Why no multiple inheritance (with classes)
- **Diamond problem** → Father and Mother both have `cook()` → Daughter doesn't know which one to use
- So Java allows only **one parent class**

### Not inherited
- Constructors (called using `super()`)
- private members (not directly accessible)

---

## 2. Polymorphism

- **Poly** = many, **morph** = forms → one thing, many forms
- Example: one person → daughter at home, employee at office, friend with friends
- Same name, different behaviour

| Type         | Also called | How         |
|--------------|-------------|-------------|
| Compile-time | Static      | Overloading |
| Runtime      | Dynamic     | Overriding  |

### Compile-time vs Runtime
- **Compile time** → when javac checks/translates code (before running)
- **Runtime** → when JVM is running the program

| Point        | Compile-time (static)         | Runtime (dynamic)       |
|--------------|-------------------------------|-------------------------|
| Decided when | Before program runs           | While program runs      |
| Decided by   | Compiler (javac)              | JVM                     |
| Based on     | Arguments passed (int/double) | Actual object (Dog/Cat) |
| Example      | Overloading                   | Overriding              |

- Example: order food in advance (static) vs decide at restaurant (dynamic)

---

## 3. Overloading

- **Same name, different parameters, same class**
- Works for both **methods** and **constructors**
- Example: call(number), call(name), call(name, video)
- Java decides at **compile time** based on arguments

### Method overloading
```java
class Calculator {
    int add(int a, int b) {
        return a + b;
    }

    int add(int a, int b, int c) {
        return a + b + c;
    }

    double add(double a, double b) {
        return a + b;
    }
}

Calculator c = new Calculator();
c.add(2, 3);       // 5
c.add(2, 3, 4);    // 9
c.add(2.5, 3.5);   // 6.0
```
- Example in Java → `System.out.println()` has many versions

### Constructor overloading
```java
class Employee {
    String name;
    double salary;

    Employee() {                              // no parameters
        name = "Unknown";
    }

    Employee(String name) {                   // 1 parameter
        this.name = name;
    }

    Employee(String name, double salary) {    // 2 parameters
        this.name = name;
        this.salary = salary;
    }
}

new Employee();                 // 1st constructor
new Employee("Amit");           // 2nd constructor
new Employee("Amit", 90000);    // 3rd constructor
```

### Method vs Constructor overloading
| Point             | Method overloading         | Constructor overloading          |
|-------------------|----------------------------|----------------------------------|
| Name              | Any method name            | Always class name                |
| Return type       | Has return type (or void)  | No return type                   |
| Called            | We call it → `c.add(2, 3)` | Automatically → `new Employee()` |
| Purpose           | Same job, different inputs | Create object in different ways  |
| Parameters differ | Yes                        | Yes                              |
| Decided at        | Compile time               | Compile time                     |
| Can be overridden | Yes                        | No                               |

### Parameters must differ in
| Different in | Example                                    |
|--------------|--------------------------------------------|
| Number       | `add(int, int)` vs `add(int, int, int)`    |
| Type         | `add(int, int)` vs `add(double, double)`   |
| Order        | `show(String, int)` vs `show(int, String)` |

### Return type only different → error
```java
int add(int a, int b)
double add(int a, int b)    // ❌ error: already defined
```
- Java picks method by **name + arguments**, not return type
- `add(2, 3);` → both match → Java can't decide
- Change **parameters** → then return type can also differ ✅

---

## 4. Method Overriding

- Child writes **its own version** of parent's method
- **Same name, same parameters**, in parent & child
- Only for **methods** (constructors can't be overridden)
- Example: father cooks sambar his way, daughter cooks sambar her way

```java
class Animal {
    void sound() {
        System.out.println("Animal makes a sound");
    }
}

class Dog extends Animal {
    @Override
    void sound() {
        System.out.println("Dog barks");
    }
}

class Cat extends Animal {
    @Override
    void sound() {
        System.out.println("Cat meows");
    }
}
```

### @Override
- Label that says "I am overriding parent method"
- Gives error if name or parameters are wrong → always use it

### Parent reference, child object
```java
Animal a1 = new Dog();
Animal a2 = new Cat();

a1.sound();   // Dog barks
a2.sound();   // Cat meows
```
- Variable type = Animal, object = Dog / Cat
- JVM decides at **runtime** based on actual object
- **Why useful:** one type can handle many objects
```java
Animal[] animals = {new Dog(), new Cat()};
for (Animal a : animals) {
    a.sound();   // each uses its own version
}
```

### Call parent version also
```java
@Override
void sound() {
    super.sound();                    // Animal makes a sound
    System.out.println("Dog barks");  // own version
}
```

### static / private / final
| Method  | Overload? | Override? | Why not override                             |
|---------|-----------|-----------|----------------------------------------------|
| private | Yes       | No        | Child can't see it (private diary)           |
| final   | Yes       | No        | Locked, no changes (sealed document)         |
| static  | Yes       | No        | Belongs to class, not object → method hiding |

### Why constructors can't be overridden
- Constructors are **not inherited**
- Constructor name = class name → child's constructor always has a different name

---

## 5. Method Hiding

- Happens when parent and child both have a **static** method with the **same name and parameters**
- Child's method **hides** parent's method, it does **not replace** it
- Static methods belong to the **class**, not the object
- Java chooses by the **variable type** (compile time), not by the actual object
- Example: school rule belongs to the school (class), not the student (object)

```java
class Father {
    static void greet() {
        System.out.println("Hello from Father");
    }
}

class Daughter extends Father {
    static void greet() {                 // same static method → hiding
        System.out.println("Hello from Daughter");
    }
}

Father f = new Daughter();
f.greet();            // Hello from Father  (variable type decides)

Daughter.greet();     // Hello from Daughter
Father.greet();       // Hello from Father  (still exists, not replaced)
```

### Overriding vs Method hiding
| Point                       | Overriding (normal method) | Method hiding (static method) |
|-----------------------------|----------------------------|-------------------------------|
| Method type                 | Non-static                 | static                        |
| `Father f = new Daughter()` | Daughter's version runs    | Father's version runs         |
| Decided by                  | Actual object              | Variable type                 |
| Decided when                | Runtime                    | Compile time                  |
| Replaces parent method?     | Yes                        | No (only hides)               |
| `@Override` allowed?        | Yes                        | No                            |

- Best practice → call static methods using class name → `Father.greet()`

---

## 6. Overloading vs Overriding
| Point                | Overloading            | Overriding             |
|----------------------|------------------------|------------------------|
| Meaning              | Same name, diff params | Same name, same params |
| Where                | Same class             | Parent & child         |
| Inheritance needed   | No                     | Yes                    |
| Polymorphism         | Compile-time (static)  | Runtime (dynamic)      |
| Decided by           | Compiler               | JVM                    |
| Return type          | Can be different       | Same (or child type)   |
| @Override            | Not used               | Used                   |
| Constructors         | Can be overloaded      | Can't be overridden    |
| static/private/final | Can be overloaded      | Can't be overridden    |

- **Overload** → loading more versions in the same class
- **Override** → child rides over (replaces) parent's version
- **Hide** → static method in child hides parent's (no replacing)

---

## Rules to remember

### Inheritance
- Use `extends` → `class Child extends Parent`
- Only **one** parent class allowed (no multiple inheritance with classes)
- Child gets all **non-private** variables & methods
- private members → access through public getter methods
- Constructors are **not inherited**
- Child constructor calls parent constructor first (`super()` – auto if not written)
- Use only when **IS-A** makes sense

### Overloading (methods & constructors)
- Same name, **same class**
- Parameters must differ → number, type or order
- Only return type different → **not allowed** (error)
- Decided at **compile time** by arguments
- static, private, final methods **can** be overloaded
- Constructors **can** be overloaded
- `main` can be overloaded, but JVM runs only `main(String[] args)`

### Overriding (methods only)
- Same name **and** same parameters
- Only between **parent and child** (needs inheritance)
- Return type must be same (or child type)
- Access cannot be more restrictive (public → can't become private)
- Cannot override → **private**, **static**, **final**, **constructors**
- Use `@Override` to catch mistakes
- `super.method()` → call parent's version
- Parent reference + child object → child's version runs (decided at runtime)

### Method hiding (static methods)
- Same static method (same name + params) in parent & child → hiding, not overriding
- Parent's method is hidden, **not replaced**
- Variable type decides which runs (compile time)
- `@Override` cannot be used
- Call static methods with class name → `Father.greet()`

---

## Interview questions
- Inheritance? → Child gets parent's members using `extends`
- Why inheritance? → Code reuse
- Types? → Single, multilevel, hierarchical (multiple only via interfaces)
- Why no multiple inheritance? → Diamond problem
- Constructors inherited? → No
- Polymorphism? → One thing, many forms
- Two types? → Compile-time (overloading), runtime (overriding)
- Static vs dynamic polymorphism? → Decided before running vs while running
- Overload by return type only? → No
- Can constructors be overloaded? → Yes
- Can constructors be overridden? → No
- Override static method? → No, it becomes method hiding
- Method hiding? → Same static method in parent & child; parent's is hidden, not replaced; variable type decides
- Overriding vs hiding? → Object decides at runtime vs variable type decides at compile time
- Override private / final? → No
- Overload main? → Yes, but JVM calls only `main(String[] args)`
- `Animal a = new Dog(); a.sound();` → Dog's version (runtime polymorphism)