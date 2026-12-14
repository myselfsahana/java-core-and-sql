# Encapsulation, Access Modifiers, Packages

---

## 1. Encapsulation

- Wrap data & methods together in a class and **protect the data**
- Example: medicine capsule – medicine inside, protected
- Example: bank – can't touch vault, must use counter/ATM (with checks)

### How (2 steps)
1. Make variables **private**
2. Give **public getters & setters** (controlled access)

### Without encapsulation ❌
```java
class Account {
    double balance;
}
a.balance = -5000;   // wrong value, no check
```

### With encapsulation ✅
```java
class Account {
    private double balance;

    public double getBalance() {
        return balance;
    }

    public void deposit(double amount) {
        if (amount > 0) {
            balance = balance + amount;
        } else {
            System.out.println("Invalid amount");
        }
    }

    public void withdraw(double amount) {
        if (amount > 0 && amount <= balance) {
            balance = balance - amount;
        } else {
            System.out.println("Insufficient balance");
        }
    }
}

a.balance = -5000;   // ❌ error: private access
a.deposit(1000);     // ✅
```

### Getters & Setters
| Method | Purpose                     | Naming                           |
|--------|-----------------------------|----------------------------------|
| Getter | Read private variable       | `getName()`, `isActive()` (boolean) |
| Setter | Change private variable     | `setName(String name)`           |

```java
class Employee {
    private double salary;

    public double getSalary() {
        return salary;
    }

    public void setSalary(double salary) {
        if (salary > 0) {          // validation
            this.salary = salary;
        }
    }
}
```
- IntelliJ shortcut → **Alt + Insert** → Getter and Setter
- Spring Boot → **Lombok** `@Getter @Setter`
- Read-only → only getter, no setter

### Why
| Reason          | Meaning                                  |
|-----------------|------------------------------------------|
| Data protection | No one can set wrong values directly     |
| Validation      | Setters can check values                 |
| Control         | Read-only or write-only possible         |
| Easy to change  | Inside changes don't affect other code   |

### Encapsulation vs Abstraction
| Point    | Abstraction                  | Encapsulation                  |
|----------|------------------------------|--------------------------------|
| Focus    | Hide complexity (how)        | Hide data (protect)            |
| Question | What does it do?             | Who can access data?           |
| How      | Abstract class, interface    | private + getters/setters      |
| Example  | Car – just press accelerator | Bank – use counter, not vault  |

---

## 2. Access Modifiers

- Decide **who can access** a class, variable or method
- Example: house → gate (public), family area (protected), house (default), own room (private)

| Modifier         | Same class | Same package | Child (other package) | Everywhere |
|------------------|------------|--------------|-----------------------|------------|
| public           | Yes        | Yes          | Yes                   | Yes        |
| protected        | Yes        | Yes          | Yes                   | No         |
| default (none)   | Yes        | Yes          | No                    | No         |
| private          | Yes        | No           | No                    | No         |

- Most open → most closed: **public → protected → default → private**

```java
package bank;

public class Account {
    public String bankName = "SBI";        // everyone
    protected String branch = "Bengaluru"; // package + child classes
    String ifsc = "SBIN0001";              // same package only
    private double balance = 5000;         // same class only
}
```

### Where allowed
| Used on                       | Allowed                      |
|-------------------------------|------------------------------|
| Top-level class               | Only public or default       |
| Variables, methods, constructors | All 4                     |

### Common practice
- Variables → private
- Getters/setters & useful methods → public
- Helper methods → private
- For child classes → protected

---

## 3. Packages

- **Folder** that groups related classes
- Example: laptop folders → photos, documents, music
- `package` line must be the **first line** of the file

```java
package oop;

public class Student { }
```

### Why
| Reason               | Meaning                                         |
|----------------------|-------------------------------------------------|
| Organise             | Related classes together                        |
| Avoid name clashes   | `com.bank.Account` & `com.library.Account`      |
| Access control       | default/protected depend on package             |
| Easy to find         | Big projects have thousands of classes          |

### Naming
- All **lowercase** → `oop`, `numbers`
- Companies → **reverse domain** → `com.tcs.bank.service`
- Dots = subfolders → `com.sahana.bank` → `com/sahana/bank`

### import
```java
package oop;

import methods.Calculator;     // one class
import java.util.*;            // all classes in java.util
```

| Way              | Example                          | Note                          |
|------------------|----------------------------------|-------------------------------|
| One class        | `import java.util.Scanner;`      | Recommended                   |
| All classes      | `import java.util.*;`            | Not subpackages               |
| Full name        | `java.util.Scanner sc = ...`     | Used when names clash         |

### Order in a file
```java
package oop;                  // 1. package (only one, first)
import java.util.Scanner;     // 2. imports
public class Student { }      // 3. class
```

### Built-in packages
| Package     | Contains                          | Import needed? |
|-------------|-----------------------------------|----------------|
| java.lang   | String, Math, System, Integer     | No (automatic) |
| java.util   | Scanner, ArrayList, HashMap       | Yes            |
| java.io     | File reading/writing              | Yes            |
| java.sql    | JDBC (database)                   | Yes            |
| java.time   | LocalDate, LocalTime              | Yes            |

### Types
- Built-in → `java.util`, `java.lang`
- User-defined → `numbers`, `oop`, `com.sahana.bank`

---

## Rules to remember

### Encapsulation
- Variables → **private**
- Access through **public getters/setters**
- Setter can **validate** values
- Read-only → only getter

### Access modifiers
- 4 types → public, protected, default, private
- No keyword = **default** (same package only)
- Top-level class → only **public** or **default**
- One `.java` file → only **one public class**, file name = public class name
- Child can't make overridden method **more restrictive**

### Packages
- `package` line → **first line**, only one per file
- Names in **lowercase**
- `java.lang` → imported automatically
- `import java.util.*` → doesn't import subpackages
- Same class name allowed in different packages

---

## Interview questions
- Encapsulation? → Wrap data & methods, hide data using private + getters/setters
- Why? → Data protection, validation, control
- Encapsulation vs abstraction? → Hide data vs hide complexity
- How many access modifiers? → 4
- Default vs protected? → Protected also allows child classes in other packages
- Top-level class private? → No (only public or default)
- Package? → Folder grouping related classes
- Auto-imported package? → java.lang
- `import java.util.*` imports subpackages? → No
- Read-only class? → Private variables + only getters