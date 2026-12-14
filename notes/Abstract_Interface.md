# Abstraction: Abstract Class vs Interface

---

## 1. Abstraction

- **Show only WHAT it does, hide HOW it does**
- Example: car → you use accelerator/brake, engine details are hidden
- Example: ATM → press withdraw, bank process is hidden

### Why
| Reason          | Meaning                                    |
|-----------------|--------------------------------------------|
| Simple to use   | Users see only what they need              |
| Hide complexity | Inner details are hidden                   |
| Common rules    | Forces child classes to follow a structure |
| Easy to change  | Inside can change without affecting users  |

### Two ways
- Abstract class → partial abstraction (0–100%)
- Interface → full abstraction (mostly 100%)

---

## 2. Abstract Class

- Incomplete class → **cannot create object**, meant to be extended
- Example: form template – some fields filled, blanks to be filled by each person
- **Abstract method** → no body, says WHAT, child writes HOW

```java
abstract class Animal {
    String name;

    Animal(String name) {          // constructor allowed
        this.name = name;
    }

    abstract void sound();         // abstract method (no body)

    void sleep() {                 // normal method
        System.out.println(name + " is sleeping");
    }
}

class Dog extends Animal {
    Dog(String name) {
        super(name);
    }

    @Override
    void sound() {                 // must write body
        System.out.println(name + " barks");
    }
}

Animal a = new Animal("Test");   // ❌ error
Animal d = new Dog("Tommy");
d.sound();   // Tommy barks
d.sleep();   // Tommy is sleeping
```

### Can have
| Item                         | Allowed |
|------------------------------|---------|
| Abstract methods             | Yes     |
| Normal methods               | Yes     |
| Variables (any type)         | Yes     |
| Constructors                 | Yes     |
| Static methods               | Yes     |
| Create object (`new Animal`) | No      |

---

## 3. Interface

- **Pure contract** → list of methods a class MUST have
- Example: plug socket – every device must have a matching plug
- Example: job description – must know Java & SQL, how you learned doesn't matter
- Class uses **`implements`**

```java
interface Payment {
    void pay(double amount);       // public abstract (auto)
}

class UpiPayment implements Payment {
    @Override
    public void pay(double amount) {
        System.out.println("Paid ₹" + amount + " using UPI");
    }
}

class CardPayment implements Payment {
    @Override
    public void pay(double amount) {
        System.out.println("Paid ₹" + amount + " using Card");
    }
}

Payment p1 = new UpiPayment();
p1.pay(500);                 // Paid ₹500.0 using UPI
Payment p = new Payment();   // ❌ error
```

### Added automatically
| We write             | Java treats as                           |
|----------------------|------------------------------------------|
| `void pay();`        | `public abstract void pay();`            |
| `int LIMIT = 10000;` | `public static final int LIMIT = 10000;` |

### Multiple inheritance
```java
interface Camera { void takePhoto(); }
interface Music  { void playSong(); }

class Phone implements Camera, Music {
    public void takePhoto() { System.out.println("Photo taken"); }
    public void playSong()  { System.out.println("Playing song"); }
}
```
- A class can implement **many** interfaces
- Extend + implement → `class Phone extends Device implements Camera, Music`

---

## 4. Diamond Problem

```
        Father            Mother
     cook() → sambar   cook() → biryani
             ↘          ↙
               Daughter
               cook() → ???
```
- Class gets the **same method from two parents** → which one to use? → confusion
- Story: father cooks sambar, mother cooks biryani → daughter told "cook!" → which one?

### With classes → not allowed
```java
class Daughter extends Father, Mother { }   // ❌ compile error
```
- Java allows only **one** class after `extends`

### With interfaces (abstract methods) → allowed
```java
interface Father { void cook(); }   // no body
interface Mother { void cook(); }   // no body

class Daughter implements Father, Mother {
    @Override
    public void cook() {            // one version, written by Daughter
        System.out.println("Daughter cooks pasta");
    }
}
```
- No body in interface methods → no confusion → class writes its own

### With interfaces (same default method) → must override
```java
interface Father {
    default void cook() { System.out.println("Sambar"); }
}
interface Mother {
    default void cook() { System.out.println("Biryani"); }
}

class Daughter implements Father, Mother {
    @Override
    public void cook() {
        Father.super.cook();        // pick Father's version
    }
}
```
- Java forces the class to **override and choose**
- `InterfaceName.super.method()` → pick a specific parent's default method

| Case                               | Diamond problem? | Java's solution                   |
|------------------------------------|------------------|-----------------------------------|
| Two parent classes                 | Yes              | Not allowed (only one `extends`)  |
| Two interfaces, abstract methods   | No (no body)     | Allowed, class writes one version |
| Two interfaces, same default method| Yes              | Allowed, class must override      |

---

## 5. Java 8 – Default & Static Methods in Interface

- Before Java 8 → interface had only abstract methods (no body)
- From Java 8 → **default** and **static** methods (with body) allowed

### Default method
- Method in interface **with a body**
- Classes get it **automatically** (no need to write it)
- Class **can override** it
- Call → `object.method()`
- **Why:** add new method to interface without breaking existing classes
- Example: phone software update – all phones get the new feature automatically

```java
interface Payment {
    void pay(double amount);              // abstract – must write

    default void printReceipt() {         // default – already has body
        System.out.println("Receipt printed");
    }
}

class UpiPayment implements Payment {
    public void pay(double amount) {
        System.out.println("Paid ₹" + amount + " via UPI");
    }
    // printReceipt() not written – gets it automatically
}

class CardPayment implements Payment {
    public void pay(double amount) {
        System.out.println("Paid ₹" + amount + " via Card");
    }

    @Override
    public void printReceipt() {          // own version
        System.out.println("Card receipt sent to email");
    }
}

new UpiPayment().printReceipt();    // Receipt printed
new CardPayment().printReceipt();   // Card receipt sent to email
```

### Static method
- Method in interface that belongs to the **interface itself**
- **Not inherited** by classes
- Call only with **interface name** → `Payment.showRules()`
- **Why:** helper / utility methods (rules, validation)
- Example: bank rule board – everyone reads it from the bank

```java
interface Payment {
    void pay(double amount);

    static void showRules() {
        System.out.println("Max ₹1,00,000 per day");
    }
}

Payment.showRules();          // ✅ Max ₹1,00,000 per day
new UpiPayment().showRules(); // ❌ error
UpiPayment.showRules();       // ❌ error
```

### Default vs Static
| Point         | Default method                      | Static method                       |
|---------------|-------------------------------------|-------------------------------------|
| Body          | Yes                                 | Yes                                 |
| Keyword       | `default`                           | `static`                            |
| Belongs to    | Each implementing object            | Interface itself                    |
| Class gets it | Yes (automatically)                 | No                                  |
| Override      | Yes                                 | No                                  |
| Call          | `u.printReceipt()`                  | `Payment.showRules()`               |
| Why           | Add methods without breaking classes| Helper / utility methods            |

---

## 6. Abstract Class vs Interface
| Point                | Abstract class       | Interface                     |
|----------------------|----------------------|-------------------------------|
| Keyword              | `abstract class`     | `interface`                   |
| Child uses           | `extends`            | `implements`                  |
| Methods              | Abstract + normal    | Abstract + default + static   |
| Variables            | Any type             | Only public static final      |
| Constructor          | Yes                  | No                            |
| Multiple inheritance | No (one parent)      | Yes (many interfaces)         |
| Method access        | Any                  | public by default             |
| Abstraction          | Partial (0–100%)     | Full (mostly 100%)            |
| Create object        | No                   | No                            |
| Relationship         | IS-A (Dog is Animal) | CAN-DO (Phone can take photo) |

### When to use
| Abstract class                         | Interface                                         |
|----------------------------------------|---------------------------------------------------|
| Closely related classes (Dog, Cat)     | Unrelated classes, same ability (Bird, Plane fly) |
| Share common code (methods, variables) | Only define rules / contract                      |
| Need constructor or normal variables   | Need multiple inheritance                         |

- **Abstract class** = what something IS
- **Interface** = what something CAN DO
- Real projects (Spring Boot) → `EmployeeService` (interface) → `EmployeeServiceImpl` (class)

---

## Rules to remember

### Abstract class
- Use `abstract` keyword → `abstract class Animal`
- Cannot create object → `new Animal()` ❌
- Child uses `extends`, must write **all** abstract methods (else child also abstract)
- Even one abstract method → class must be abstract
- Can have **zero** abstract methods (still can't create object)
- Can have constructor, variables, normal & static methods
- Abstract method → no body, ends with `;`
- Abstract method can't be **private, static or final**

### Interface
- Use `interface` keyword, class uses `implements`
- Cannot create object, **no constructor**
- Methods → `public abstract` by default
- Variables → `public static final` (constants), must have value
- Implementing class must write **all** abstract methods as **public**
- A class can implement **many** interfaces
- Interface can extend **many** interfaces → `interface A extends B, C`

### Default & static (Java 8)
- Default → has body, inherited, can be overridden, call with object
- Static → has body, not inherited, can't be overridden, call with interface name
- Two interfaces with same default method → class **must override**
- Pick a parent's default → `InterfaceName.super.method()`

### Diamond problem
- Multiple inheritance with classes → not allowed
- Interfaces solve it → abstract methods have no body
- Same default method in two interfaces → class must override

---

## Interview questions
- Abstraction? → Show what, hide how
- How to achieve? → Abstract class & interface
- Object of abstract class? → No
- Constructor in abstract class? → Yes (called via super)
- Abstract class with zero abstract methods? → Yes
- Abstract method private/static/final? → No
- Constructor in interface? → No
- Default modifiers in interface? → Methods public abstract, variables public static final
- Why default methods? → Add new methods without breaking old classes
- Default vs static method? → Inherited & overridable vs belongs to interface, call with name
- Diamond problem? → Same method from two parents → confusion
- How Java avoids it? → One parent class only; interfaces → class must write/choose method
- Multiple inheritance in Java? → Through interfaces
- When which? → IS-A + shared code → abstract class, CAN-DO / contract → interface