# Object Class Methods – equals() & hashCode() Contract

---

## 1. Object Class

- `Object` is the **parent of every class** in Java
- Every class **automatically extends Object** (you don't write `extends Object`)
- It is in `java.lang` package → **no import needed**
- So every object gets these methods for free

| Method       | What it does                         | Can override? |
|--------------|--------------------------------------|---------------|
| toString()   | Returns object as a String           | Yes           |
| equals()     | Checks if two objects are equal      | Yes           |
| hashCode()   | Returns an int number for the object | Yes           |
| getClass()   | Returns the actual class of object   | No (final)    |
| wait(), notify(), notifyAll() | Used in threads     | No (final)    |
| finalize()   | Deprecated                           | Don't use     |

- **Most important for interviews → toString(), equals(), hashCode()**

---

## 2. Reference Variable – what does `e` hold?

```java
Employee e = new Employee(1, "Amit");
```

| Part                  | Meaning                                        |
|-----------------------|------------------------------------------------|
| `new Employee(...)`   | Creates the **object** in heap memory          |
| `e`                   | **Reference variable** → holds the reference (address) of the object |

- `e` is **not** the object, it **points to** the object
- Story: `e` is like a **TV remote** → the TV is the object, the remote only points to it

```java
Employee e3 = e;   // no new object → e3 points to the SAME object as e
```

---

## 3. toString()

### What it does
- Returns the object as a **String**
- Called **automatically** when you print an object → `System.out.println(e)` = `System.out.println(e.toString())`

### Default toString() (not overridden)
```java
// Inside Object class
public String toString() {
    return getClass().getName() + "@" + Integer.toHexString(hashCode());
}
```

| Part                              | Meaning                                  |
|-----------------------------------|------------------------------------------|
| `getClass().getName()`            | Class name → `Employee`                  |
| `@`                               | Just a separator symbol                  |
| `Integer.toHexString(hashCode())` | hashCode number in **hexadecimal**       |

- Output looks like → `Employee@1b6d3586`
- **It is NOT the memory address** → it is the **hashCode in hex**
- Java never shows real memory addresses

### Why override toString()?
- Default output `Employee@1b6d3586` is **useless** for reading
- Override → shows **actual data** → easy debugging and logging

```java
// File: ToStringDemo.java

class Employee {
    int id;
    String name;

    Employee(int id, String name) {
        this.id = id;
        this.name = name;
    }
}

class Student {
    int roll;
    String name;

    Student(int roll, String name) {
        this.roll = roll;
        this.name = name;
    }

    @Override
    public String toString() {
        return "Student{roll=" + roll + ", name='" + name + "'}";
    }
}

public class ToStringDemo {
    public static void main(String[] args) {
        Employee e = new Employee(1, "Amit");
        Student s = new Student(10, "Ravi");

        System.out.println(e);              // Employee@1b6d3586 (default, number differs)
        System.out.println(e.toString());   // same as above
        System.out.println(s);              // Student{roll=10, name='Ravi'} (overridden)
    }
}
```

---

## 4. == vs equals()

| Point          | `==`                                  | `equals()`                             |
|----------------|---------------------------------------|----------------------------------------|
| What it is     | Operator                              | Method                                 |
| Primitives     | Compares **values** (`5 == 5`)        | Not used for primitives                |
| Objects        | Compares **references** (same object?) | Default → same as `==`; overridden → compares **data** |
| Can change?    | No                                    | Yes, by overriding                     |

### Why does equals() compare data for String?
- **String class already overrides equals()** → compares characters
- Your own class (Employee) **does not** → default equals compares references
- That's why for your class **you must override equals()** yourself

```java
// File: EqualsVsDoubleEquals.java

public class EqualsVsDoubleEquals {
    public static void main(String[] args) {
        String s1 = new String("Java");
        String s2 = new String("Java");

        System.out.println(s1 == s2);       // false → different objects
        System.out.println(s1.equals(s2));  // true  → String's equals compares data
    }
}
```

---

## 5. equals()

### Default equals() (inside Object class)
```java
public boolean equals(Object obj) {
    return (this == obj);   // compares references only
}
```
- Default → **same object? true, else false** → data is not checked

### Why do we need to override equals()?
- Purpose → decide **when two objects are "the same"** based on **data**
- Real use → login check, comparing a DB record with a form record, checking duplicates
- Without override → `new Employee(1,"Amit").equals(new Employee(1,"Amit"))` → **false**

### Standard overridden equals()
```java
@Override
public boolean equals(Object o) {
    if (this == o) return true;                                   // Step 1
    if (o == null || getClass() != o.getClass()) return false;    // Step 2
    Employee other = (Employee) o;                                // Step 3
    return id == other.id && Objects.equals(name, other.name);    // Step 4
}
```

### Line by line
| Step | Line                                   | Meaning                                                      |
|------|----------------------------------------|--------------------------------------------------------------|
| 1    | `if (this == o) return true;`          | Same object (same reference)? → obviously equal → **shortcut**, no need to check data |
| 2    | `if (o == null ...) return false;`     | Nothing to compare with → not equal                          |
| 2    | `getClass() != o.getClass()`           | Different class (Employee vs Student) → not equal            |
| 3    | `Employee other = (Employee) o;`       | **Downcast** Object → Employee, so we can access id and name |
| 4    | `id == other.id`                       | Compare id → primitive → use `==`                            |
| 4    | `Objects.equals(name, other.name)`     | Compare name → object → use `Objects.equals` (null-safe)     |

- Step 1 checks **reference**, not data → it's only a shortcut. **Data is checked in Step 4**

### What is `this` and what is `other`?
```java
e1.equals(e2);
```
| Inside equals | Refers to | Why                                         |
|---------------|-----------|---------------------------------------------|
| `this`        | e1        | `this` = the object **before the dot**      |
| `o` / `other` | e2        | The object **passed as parameter**          |
| `id` / `this.id` | e1's id | Field without prefix = this object's field |
| `other.id`    | e2's id   | Field of the other object                   |

- So `id == other.id` → `e1.id == e2.id` → `1 == 1`

### Why is the parameter `Object`, not `Employee`?
- Object class has `equals(Object obj)`
- To **override**, the method signature must be **exactly the same** → `equals(Object o)`
- If you write `equals(Employee e)` → it becomes **overloading**, not overriding → Java's classes won't call it

### Objects.equals(a, b)
```java
Objects.equals(this.name, other.name);
```
- A **helper method** from `java.util.Objects` class
- Works like this internally:
```java
public static boolean equals(Object a, Object b) {
    return (a == b) || (a != null && a.equals(b));
}
```
| a      | b      | Result                    |
|--------|--------|---------------------------|
| null   | null   | true                      |
| null   | "Amit" | false (no crash)          |
| "Amit" | "Amit" | true (calls String equals) |

### Why not `this.name.equals(other.name)`?
- Works **only if name is not null**
- If `this.name` is null → `null.equals(...)` → **NullPointerException**
- `Objects.equals()` → **null-safe** → no crash

---

## 6. Upcasting and Downcasting (used inside equals)

### What does `o` hold?
```java
e1.equals(e2);   // e2 is passed → Object o = e2;
```
- `o` holds the reference of the **Employee object (e2)**
- But `o`'s type is **Object** → so through `o` you can only see **Object class methods**
- `o.id` → **compile error** (Object has no id)

### Upcasting vs Downcasting
| Point        | Upcasting                         | Downcasting                         |
|--------------|-----------------------------------|-------------------------------------|
| Direction    | Child → Parent                    | Parent → Child                      |
| Example      | `Object o = new Employee();`      | `Employee e = (Employee) o;`        |
| Cast needed? | No (automatic)                    | Yes (`(Employee)`)                  |
| Safe?        | Always safe                       | Can fail → `ClassCastException`     |
| Can access   | Only parent members               | Parent + child members              |

### Why downcasting in equals()?
- `o` is type Object → can't access `id`, `name`
- Downcast `(Employee) o` → now `other.id` and `other.name` are accessible
- **The object never changes** → only the **reference type** changes (what you are allowed to see)
- Story: same person, but the **ID card you look at** decides what details you can read

### Why not upcasting here?
- Upcasting goes towards **Object** → you see **less**, not more
- We need to see Employee's fields → so we go **down** to Employee

### When do we use them?
| Use           | When                                                                 |
|---------------|----------------------------------------------------------------------|
| Upcasting     | Write one method for many types → `equals(Object o)`, `List<Object>`, polymorphism |
| Downcasting   | Need the child's own fields/methods back → inside equals()            |

### Safe downcasting
```java
if (o instanceof Employee) {
    Employee other = (Employee) o;   // safe
}
```
- In equals(), `getClass() != o.getClass()` check does this job → cast is always safe after it

```java
// File: CastingDemo.java

class Employee {
    int id = 1;
    String name = "Amit";
}

public class CastingDemo {
    public static void main(String[] args) {
        Object o = new Employee();          // upcasting (automatic)
        // System.out.println(o.id);        // compile error → Object can't see id

        Employee e = (Employee) o;          // downcasting
        System.out.println(e.id);           // 1
        System.out.println(e.name);         // Amit

        Object s = "Hello";
        // Employee wrong = (Employee) s;   // ClassCastException at runtime
        System.out.println(s instanceof Employee);   // false → check before casting
    }
}
```

---

## 7. getClass()

- Returns the **actual class** of the object at **runtime**
- Used inside equals() to check **same type**
- It is **final** → can't override

```java
// File: GetClassDemo.java

class Employee { }

public class GetClassDemo {
    public static void main(String[] args) {
        Employee e = new Employee();
        Object o = new Employee();

        System.out.println(e.getClass());              // class Employee
        System.out.println(e.getClass().getName());    // Employee
        System.out.println(o.getClass().getName());    // Employee (actual object, not Object)
        System.out.println("Hi".getClass().getName()); // java.lang.String
    }
}
```
- Even though `o` is type Object, `getClass()` gives **Employee** → it checks the **actual object**

---

## 8. hashCode()

### What is it?
- A method that returns an **int number** for an object
- Story: like a **token number** at a bank → made from your details
- Java's hash-based classes (HashSet, HashMap – covered later) use it to find objects quickly

### Default hashCode() (not overridden)
- Generated by the **JVM**, one number **per object**
- **Does not look at data** → two objects with same data get **different** numbers
- Not the memory address (just a number JVM generates for that object)

### Overridden hashCode()
```java
@Override
public int hashCode() {
    return Objects.hash(id, name);   // same fields as equals
}
```
- Number is made **from the data** → same data → **same number**

### Why no parameter in hashCode()?
- `e1.hashCode()` → `this` = e1 (object before the dot)
- It only needs **its own data** → `Objects.hash(this.id, this.name)`

| Method              | Job                                  | Parameter?          |
|---------------------|--------------------------------------|---------------------|
| `equals(Object o)`  | Compare **my data with another object** | Yes → needs the other object |
| `hashCode()`        | Give **my own** number               | No → uses `this`    |
| `Objects.hash(...)` | Helper that builds the number        | Yes → fields you pass |

### How Objects.hash() works
```java
// Internally
int result = 1;
for each field:
    result = 31 * result + (field == null ? 0 : field.hashCode());
```

**Example → `Objects.hash(1, "Amit")`**
| Step | Field  | Field's hashCode | Calculation              | result   |
|------|--------|------------------|--------------------------|----------|
| Start| -      | -                | -                        | 1        |
| 1    | 1      | 1                | 31 × 1 + 1               | 32       |
| 2    | "Amit" | 2044535          | 31 × 32 + 2044535        | 2045527  |

- `Objects.hash(1, "Amit")` → **2045527**
- `Objects.hash(2, "Amit")` → **2046488** → different id → different number
- Why 31? → a prime number → spreads numbers well, fewer collisions

### Without override vs after override
```java
// File: NoOverrideDemo.java

class CustomerDefault {
    int id;
    String name;

    CustomerDefault(int id, String name) {
        this.id = id;
        this.name = name;
    }
    // no equals(), no hashCode() → Object class default
}

public class NoOverrideDemo {
    public static void main(String[] args) {
        CustomerDefault c1 = new CustomerDefault(101, "Amit");
        CustomerDefault c2 = new CustomerDefault(101, "Amit");   // same data, new object
        CustomerDefault c3 = c1;                                 // same object

        System.out.println(c1.equals(c2));   // false (different objects)
        System.out.println(c1.equals(c3));   // true  (same object)

        System.out.println(c1.hashCode());   // e.g. 1163157884
        System.out.println(c2.hashCode());   // e.g. 1956725890 (different)
        System.out.println(c3.hashCode());   // same as c1
    }
}
```

```java
// File: OverrideDemo.java

import java.util.Objects;

class Customer {
    int id;
    String name;

    Customer(int id, String name) {
        this.id = id;
        this.name = name;
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (o == null || getClass() != o.getClass()) return false;
        Customer other = (Customer) o;
        return id == other.id && Objects.equals(name, other.name);
    }

    @Override
    public int hashCode() {
        return Objects.hash(id, name);
    }
}

public class OverrideDemo {
    public static void main(String[] args) {
        Customer c1 = new Customer(101, "Amit");
        Customer c2 = new Customer(101, "Amit");
        Customer c3 = c1;

        System.out.println(c1.equals(c2));   // true (same data)
        System.out.println(c1.equals(c3));   // true (same object)

        System.out.println(c1.hashCode());   // 2048627
        System.out.println(c2.hashCode());   // 2048627 (same data → same number)
        System.out.println(c3.hashCode());   // 2048627
    }
}
```

| Call                      | Without override | After override  |
|---------------------------|------------------|-----------------|
| `c1.equals(c2)`           | false            | true            |
| `c1.equals(c3)`           | true             | true            |
| c1 vs c2 hashCode         | different        | same (2048627)  |
| Looks at                  | which object     | what data       |

- Without override → numbers change every run
- After override → numbers are same on every machine (made from data)

### When to override hashCode()?
- **Always when you override equals()**
- Classes where **same data = same thing** → Employee, Student, Customer, Product
- Objects that will go into HashSet / be HashMap keys (later session)

---

## 9. equals() & hashCode() Contract

### Rules
1. **If `a.equals(b)` is true → `a.hashCode() == b.hashCode()` must be true**
2. Same hashCode **does not mean** equal (collision)
3. Calling hashCode() many times on the same unchanged object → **same number**
4. **If you override `equals()`, you must override `hashCode()`**

| equals() | hashCode() | Allowed?                  | Example                              |
|----------|------------|---------------------------|--------------------------------------|
| true     | same       | Yes – must be             | (101, Amit) vs (101, Amit), both overridden |
| true     | different  | No – breaks the contract  | Only equals overridden               |
| false    | different  | Yes – normal              | (101, Amit) vs (102, Ravi)           |
| false    | same       | Yes – collision, rare     | "Aa" vs "BB" → both 2112             |

### Rule 1 → equal objects must have same hashCode
- Story: bank clerk says "both are the **same customer**" → he must give **same token**
- Same person can't have two different tokens

### Rule 2 → Collision (same hashCode, not equal)
- Story: **Seat 25 in coach S1** and **Seat 25 in coach S2** → same seat number, different people
- Why possible? → int has ~4 billion values, but possible objects are unlimited
- Same hashCode → "maybe same" → **equals() gives final answer**

```java
// File: CollisionDemo.java

public class CollisionDemo {
    public static void main(String[] args) {
        String a = "Aa";
        String b = "BB";

        System.out.println(a.hashCode());   // 2112
        System.out.println(b.hashCode());   // 2112 → same number
        System.out.println(a.equals(b));    // false → different data
    }
}
```

### Rule 3 → same object, unchanged → same number
- `c1.hashCode()` called 10 times → 2048627 every time
- If data changes → number changes (`name = "Amith"` → 63384781)

### Rule 4 → override both together
- equals and hashCode are a **pair** → use **same fields** in both
- equals → id, name → hashCode → `Objects.hash(id, name)`

### Contract broken (only equals overridden)
```java
// File: ContractBrokenDemo.java

import java.util.Objects;

class Employee {
    int id;
    String name;

    Employee(int id, String name) {
        this.id = id;
        this.name = name;
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (o == null || getClass() != o.getClass()) return false;
        Employee other = (Employee) o;
        return id == other.id && Objects.equals(name, other.name);
    }

    // hashCode() NOT overridden
}

public class ContractBrokenDemo {
    public static void main(String[] args) {
        Employee e1 = new Employee(1, "Amit");
        Employee e2 = new Employee(1, "Amit");

        System.out.println("equals        : " + e1.equals(e2));                       // true
        System.out.println("same hashCode : " + (e1.hashCode() == e2.hashCode()));    // false
    }
}
```
**Output**
```
equals        : true
same hashCode : false
```
- equals says **same**, hashCode says **different** → contract **broken**

### Contract followed (both overridden)
```java
// File: ContractFollowedDemo.java

import java.util.Objects;

class Employee {
    int id;
    String name;

    Employee(int id, String name) {
        this.id = id;
        this.name = name;
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (o == null || getClass() != o.getClass()) return false;
        Employee other = (Employee) o;
        return id == other.id && Objects.equals(name, other.name);
    }

    @Override
    public int hashCode() {
        return Objects.hash(id, name);   // same fields as equals
    }
}

public class ContractFollowedDemo {
    public static void main(String[] args) {
        Employee e1 = new Employee(1, "Amit");
        Employee e2 = new Employee(1, "Amit");

        System.out.println("equals        : " + e1.equals(e2));                       // true
        System.out.println("same hashCode : " + (e1.hashCode() == e2.hashCode()));    // true
        System.out.println("e1 hashCode   : " + e1.hashCode());                       // 2045527
        System.out.println("e2 hashCode   : " + e2.hashCode());                       // 2045527
    }
}
```
**Output**
```
equals        : true
same hashCode : true
e1 hashCode   : 2045527
e2 hashCode   : 2045527
```

### Summary
| Override       | e1.equals(e2) | Same hashCode? | Contract                        |
|----------------|---------------|----------------|---------------------------------|
| Nothing        | false         | No             | OK (both say "different")       |
| Only equals()  | true          | No             | Broken                          |
| Both           | true          | Yes            | Followed                        |

---

## 10. Practical Example – Customer Login Check

- Customer from **database** and customer from **login form** → two different objects
- Need to check → **same customer?**

```java
// File: CustomerCheckDemo.java

import java.util.Objects;

class Customer {
    int id;
    String name;

    Customer(int id, String name) {
        this.id = id;
        this.name = name;
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (o == null || getClass() != o.getClass()) return false;
        Customer other = (Customer) o;
        return id == other.id && Objects.equals(name, other.name);
    }

    @Override
    public int hashCode() {
        return Objects.hash(id, name);
    }
}

public class CustomerCheckDemo {
    public static void main(String[] args) {
        Customer fromDb    = new Customer(101, "Amit");   // stored in database
        Customer fromLogin = new Customer(101, "Amit");   // typed at login (new object)

        System.out.println(fromDb == fromLogin);        // false → different objects
        System.out.println(fromDb.equals(fromLogin));   // true  → same customer

        if (fromLogin.equals(fromDb)) {
            System.out.println("Login success");
        } else {
            System.out.println("Invalid customer");
        }
    }
}
```
- Without equals override → **"Invalid customer"** even with correct data (compares references)
- In real apps the object you compare with is **always a new object** (from login, API, DB row) → that's why we compare **data**

---

## 11. IntelliJ Tips

| Tip                                   | Meaning                                                    |
|---------------------------------------|------------------------------------------------------------|
| Alt + Insert → equals() and hashCode() | Generates both together → select fields → OK             |
| Alt + Insert → toString()             | Generates toString                                         |
| `Customer@948` (grey, in Debug mode)  | IntelliJ's **debug ID** for the object → not hashCode, not address |
| Same debug ID (c1 and c3 → @948)      | Same object                                                |
| Different debug ID (c2 → @949)        | Different object                                           |
| Yellow line under `c1.equals(c3)`     | Hint → same object, always true → not an error             |
| Two `Customer` classes in one package | Error → "Duplicate class" → rename one or use another package |

---

## 12. Questions I Asked (Q&A)

| #  | Question                                              | Answer                                                         |
|----|-------------------------------------------------------|----------------------------------------------------------------|
| 1  | What does default toString() return?                  | `ClassName@hexHashCode` → e.g. `Employee@1b6d3586`             |
| 2  | Is it the reference/memory address?                   | No → it is hashCode in hex. Java never shows real addresses    |
| 3  | Does `e` hold the address?                            | `e` holds a **reference** to the object; printing `e` calls toString() |
| 4  | Why override toString()?                              | To see actual data instead of `Employee@1b6d3586`              |
| 5  | `==` vs equals → which compares data?                 | `==` → references. equals → data **only if overridden**        |
| 6  | In String we use equals for data, why?                | String class already overrides equals()                        |
| 7  | What does getClass() return?                          | The actual class of the object at runtime                      |
| 8  | What does `Employee other = (Employee) o;` mean?      | Downcast Object → Employee to access id and name               |
| 9  | Why downcasting, not upcasting?                       | Object can't see Employee's fields; upcasting shows less       |
| 10 | Employee object is in `o`, why can't it see fields?   | Reference type is Object → you can only see Object's members   |
| 11 | What does `o` hold?                                   | Reference of the passed object (e2), but typed as Object       |
| 12 | Can we access both parent and child members?          | Child reference → both. Parent reference → only parent         |
| 13 | When to use upcasting / downcasting?                  | Up → one method for many types. Down → get child fields back   |
| 14 | Purpose of equals() / why we require it?              | To check if two objects have the **same data**                 |
| 15 | `if (this == o) return true;` checks reference, not data? | Yes → only a shortcut. Data is checked in the last line    |
| 16 | How do we know `id` is e1 and `other.id` is e2?       | `this` = object before the dot (e1); `o` = parameter (e2)      |
| 17 | What is `Objects.equals(a, b)`?                       | Null-safe equals → no NullPointerException                     |
| 18 | Why not `this.name.equals(other.name)`?               | Crashes if this.name is null                                   |
| 19 | What is hashCode?                                     | An int number for the object, like a token number              |
| 20 | equals inside hashCode → String or Object?            | equals(Object o) is Object's method; String has its own override |
| 21 | What does default hashCode() mean?                    | JVM gives each object its own number; ignores data            |
| 22 | How does `Objects.hash(1, "Amit")` work?              | result = 31 × result + field hash → 2045527                    |
| 23 | What if we don't override hashCode?                   | Same data → different numbers → contract broken                |
| 24 | When do we override?                                  | Always when equals is overridden                               |
| 25 | `e1.hashCode()` has no parameter, why?                | It uses `this` (e1) → needs only its own data                  |
| 26 | What does `Customer@948` mean in IntelliJ?            | Debugger's object ID → not hashCode, not address               |
| 27 | Same hashCode does not mean equal → means?            | Collision → "Aa" and "BB" both 2112 but not equal              |
| 28 | Override equals → must override hashCode → why?       | Otherwise equals true but hashCode different → Rule 1 breaks   |
| 29 | Why is (true, different) not allowed?                 | equals says same, hashCode says different → they disagree      |

---

## 13. Rules to Remember

### Object class
- Parent of **every** class → automatically extended
- In `java.lang` → no import
- Important methods → toString(), equals(), hashCode()
- getClass(), wait(), notify(), notifyAll() → **final** (can't override)
- finalize() → deprecated, don't use

### toString()
- Called automatically when printing an object
- Default → `ClassName@hexHashCode` → **not** memory address
- Override to show data → easy debugging

### equals()
- Default → same as `==` (compares references)
- Override to compare **data**
- Steps → same object → null/class check → downcast → compare fields
- Primitives → `==`, objects → `Objects.equals()`
- Parameter must be **Object** → `equals(Object o)` (else it's overloading)
- `this` = object before the dot, `o` = parameter

### Casting
- Upcasting → automatic, safe, see less
- Downcasting → needs cast, can fail (ClassCastException), see more
- Check with `instanceof` or `getClass()` before downcasting
- Object never changes → only the reference type changes

### hashCode()
- Returns an int number for the object
- Default → per object (ignores data)
- Override → `Objects.hash(id, name)` → same data → same number
- Use **same fields** as equals()
- No parameter → uses `this`

### Contract
- Equal objects → **must** have same hashCode
- Same hashCode → may or may not be equal (collision)
- Same unchanged object → same hashCode every time
- Override equals() → **must** override hashCode()
- Broken contract → equals says same, hashCode says different (problem shows in HashSet/HashMap – covered later)
- IntelliJ → Alt + Insert → equals() and hashCode() → generates both together

---

## 14. Interview Questions

| #  | Question                                                     | Short Answer                                                   |
|----|--------------------------------------------------------------|----------------------------------------------------------------|
| 1  | What is the Object class?                                    | Parent of all classes in Java, in java.lang                    |
| 2  | Name the methods of Object class.                            | toString, equals, hashCode, getClass, wait, notify, notifyAll, clone, finalize |
| 3  | What does default toString() return?                         | ClassName@hexHashCode                                          |
| 4  | Difference between `==` and equals()?                        | `==` compares references; equals compares data if overridden   |
| 5  | Why does String's equals compare data?                       | String overrides equals()                                      |
| 6  | Why is the equals parameter `Object`?                        | To override Object's `equals(Object)`; else it's overloading   |
| 7  | Why use getClass() in equals?                                | To make sure both objects are of the same class                |
| 8  | getClass() vs instanceof in equals?                          | getClass → exact same class; instanceof → also allows child classes |
| 9  | What is hashCode()?                                          | An int number for the object, used by hash-based collections   |
| 10 | What is the equals-hashCode contract?                        | Equal objects must have equal hashCodes                        |
| 11 | Can two unequal objects have the same hashCode?              | Yes → collision                                                |
| 12 | What happens if you override only equals()?                  | Equal objects get different hashCodes → contract broken        |
| 13 | What happens if you override only hashCode()?                | Same number, but default equals still says different          |
| 14 | Why is 31 used in hashCode?                                  | Prime number → better spread, fewer collisions                 |
| 15 | Which fields should be used in hashCode?                     | The same fields used in equals()                               |
| 16 | Is default hashCode the memory address?                      | No, it's a JVM-generated number per object                     |
| 17 | Can we override getClass()?                                  | No, it is final                                                |
| 18 | Why use Objects.equals() instead of a.equals(b)?             | Null-safe → avoids NullPointerException                        |