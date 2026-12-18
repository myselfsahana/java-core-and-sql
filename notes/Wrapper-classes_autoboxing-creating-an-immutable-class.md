# Wrapper Classes, Autoboxing & Immutable Class

---

## 1. Primitive vs Object

| Kind      | Example            | What it is                                  |
|-----------|--------------------|---------------------------------------------|
| Primitive | `int x = 10;`      | Just a **plain value** → no methods, can't be null |
| Object    | `String s = "Hi";` | Value **+ methods** (`s.length()`)          |

- Type `x.` in IntelliJ → **nothing** shows (primitive has no methods)
- Type `s.` → many methods show (object)

---

## 2. Wrapper Classes

### What is it?
- A **class that wraps a primitive value inside an object**
- Story: a **pen** (primitive) → courier accepts only **boxes** → put pen in a **box** (wrapper) → same pen, now accepted

```
int 10          →   Integer object [ 10 ]
(plain number)      (number inside an object)
```

### One wrapper for each primitive
| Primitive | Wrapper     |
|-----------|-------------|
| byte      | Byte        |
| short     | Short       |
| int       | **Integer** |
| long      | Long        |
| float     | Float       |
| double    | Double      |
| char      | **Character** |
| boolean   | Boolean     |

- Only **int → Integer** and **char → Character** have different names
- Others → same word, capital first letter

### Why do we need wrapper classes?
| Reason                              | Example                                          |
|-------------------------------------|--------------------------------------------------|
| Collections accept **only objects** | `ArrayList<int>` → error, `ArrayList<Integer>` → works |
| Can be **null** (no value yet)      | `Integer marks = null;` → `int marks = null;` is error |
| **Useful methods**                  | `Integer.parseInt("25")`, `Integer.MAX_VALUE`, `Character.isDigit('7')` |

```java
// File: WrapperBasic.java

import java.util.ArrayList;

public class WrapperBasic {
    public static void main(String[] args) {

        int x = 10;                 // primitive → plain value
        Integer y = 10;             // wrapper → object holding 10

        System.out.println(x);      // 10
        System.out.println(y);      // 10 (looks same when printed)

        // 1. Collections need objects
        ArrayList<Integer> list = new ArrayList<>();
        list.add(y);
        System.out.println(list);   // [10]

        // 2. Can be null
        Integer marks = null;
        System.out.println(marks);  // null

        // 3. Useful methods
        int age = Integer.parseInt("25");
        System.out.println(age + 1);                 // 26
        System.out.println(Integer.MAX_VALUE);       // 2147483647
        System.out.println(Character.isDigit('7'));  // true
    }
}
```

---

## 3. Autoboxing and Unboxing

| Term        | Direction       | Java does internally   | Example            |
|-------------|-----------------|------------------------|--------------------|
| Autoboxing  | int → Integer   | `Integer.valueOf(x)`   | `Integer a = 10;`  |
| Unboxing    | Integer → int   | `a.intValue()`         | `int b = a;`       |

- Before Java 5 → you had to box/unbox **manually**
- From Java 5 → Java does it **automatically**
- Story: courier staff **pack** the pen into a box (autoboxing) and **unpack** it on delivery (unboxing)

### Where it happens automatically
- `list.add(5)` → autoboxing
- `int first = list.get(0)` → unboxing
- `Integer a = 10, b = 20; int sum = a + b;` → both unboxed (`+` works only on primitives)

```java
// File: AutoboxingDemo.java

import java.util.ArrayList;

public class AutoboxingDemo {
    public static void main(String[] args) {

        // Old way (manual)
        Integer m1 = Integer.valueOf(10);   // manual boxing
        int m2 = m1.intValue();             // manual unboxing

        // New way (automatic)
        Integer a = 10;                     // autoboxing
        int b = a;                          // unboxing

        System.out.println(m2);             // 10
        System.out.println(b);              // 10

        // In collections
        ArrayList<Integer> list = new ArrayList<>();
        list.add(5);                        // autoboxing
        int first = list.get(0);            // unboxing
        System.out.println(first);          // 5

        // In arithmetic
        Integer x = 10, y = 20;
        int sum = x + y;                    // both unboxed, then added
        System.out.println(sum);            // 30
    }
}
```

---

## 4. Trap 1 – Unboxing null → NullPointerException

```java
Integer bonus = null;   // box is EMPTY
int x = bonus;          // Java does bonus.intValue() → NullPointerException
```
- Calling a method on null → **NullPointerException**
- Story: opening an **empty box** expecting a pen → nothing inside
- Also happens in arithmetic → `Integer marks = null; int total = marks + 10;` → NPE
- **Fix** → check `if (marks != null)` before using

---

## 5. Trap 2 – `==` with Integer (Integer Cache)

```java
Integer a = 127, b = 127;
System.out.println(a == b);       // true

Integer c = 128, d = 128;
System.out.println(c == d);       // false
System.out.println(c.equals(d));  // true
```

### Step by step
1. `==` on objects checks → **same object?** (not value) → same as String and Customer
2. Integer is an object → `Integer c = 128; Integer d = 128;` → two separate objects → `==` false → **this is normal**
3. Java does something special for **small numbers (-128 to 127)**
    - They are used very often → creating new objects every time wastes memory
    - So Java creates them **once** and keeps them ready → **Integer cache**
4. `Integer a = 127;` → Java checks: between -128 and 127?
    - **Yes** → gives the **ready-made object** → a and b point to same object → `==` true
    - **No (128)** → creates a **new object** → c and d different → `==` false

```
a ──┐
    ├──► [ 127 ]   same ready-made object

b ──┘

c ──► [ 128 ]   object 1
d ──► [ 128 ]   object 2
```

- Story: school keeps **ready-made jerseys -128 to 127** in a cupboard
    - Two students ask for 127 → only one jersey → **same jersey** → `==` true
    - Two students ask for 128 → none in cupboard → **new jersey stitched for each** → `==` false
    - Both jerseys still say 128 → `equals()` true
- Similar to the **String pool**

| Value | Same object?     | `==`  | `equals()` |
|-------|------------------|-------|------------|
| 127   | Yes (cache)      | true  | true       |
| 128   | No (new objects) | false | true       |

- **Rule → compare wrapper objects with `equals()`, never `==`**

```java
// File: WrapperTrapsDemo.java

public class WrapperTrapsDemo {
    public static void main(String[] args) {

        // Trap 2: Integer cache
        Integer a = 127, b = 127;
        System.out.println(a == b);        // true  (same cached object)

        Integer c = 128, d = 128;
        System.out.println(c == d);        // false (two new objects)
        System.out.println(c.equals(d));   // true  (same value)

        // Trap 1: unboxing null
        Integer marks = null;
        if (marks != null) {
            int total = marks + 10;
            System.out.println(total);
        } else {
            System.out.println("Marks not entered");
        }

        int x = marks;                     // NullPointerException (program stops here)
    }
}
```
**Output**
```
true
false
true
Marks not entered
Exception in thread "main" java.lang.NullPointerException
```

---

## 6. parseInt vs valueOf

- Data often comes as **String** (form, file, URL, keyboard)
- `"25" + 5` → `"255"` (joins text, doesn't add) → must convert to number

|                     | `Integer.parseInt("25")` | `Integer.valueOf("25")`     |
|---------------------|--------------------------|-----------------------------|
| Returns             | **int** (primitive)      | **Integer** (object)        |
| Uses Integer cache  | No                       | Yes (-128 to 127)           |
| Use when            | Need a number for maths  | Need an object (collection, null) |

- Remember → **parse → plain int**, **valueOf → object (box)**
- Not a number → `parseInt("abc")`, `parseInt("25 ")`, `parseInt("")` → **NumberFormatException**

### Other wrappers
- `Double.parseDouble("99.5")`
- `Boolean.parseBoolean("true")`
- `Long.parseLong("9876543210")`

### Number → String
- `String.valueOf(25)` → "25"
- `Integer.toString(25)` → "25"
- `25 + ""` → "25"

```java
// File: ParseDemo.java

public class ParseDemo {
    public static void main(String[] args) {
        String ageText = "25";

        System.out.println(ageText + 5);            // 255 (text joined)

        int a = Integer.parseInt(ageText);          // int
        System.out.println(a + 5);                  // 30

        Integer b = Integer.valueOf(ageText);       // Integer object
        System.out.println(b + 5);                  // 30

        double price = Double.parseDouble("99.5");
        System.out.println(price * 2);              // 199.0

        String back = String.valueOf(a);            // int → String
        System.out.println(back + "!");             // 25!

        try {
            int wrong = Integer.parseInt("abc");
        } catch (NumberFormatException e) {
            System.out.println("Not a number: " + e.getMessage());
        }
    }
}
```
**Output**
```
255
30
30
199.0
25!
Not a number: For input string: "abc"
```

---

## 7. Immutable Class

### What is immutable?
- **Mutable** → can change after creation
- **Immutable** → can **never** change after creation
- Examples → **String**, **all wrapper classes** (Integer, Double...)
- Story: **Aadhaar card** → once printed, can't edit the name → get a **new card**

```java
String s = "amit";
s.toUpperCase();          // returns NEW String "AMIT"
System.out.println(s);    // amit → original unchanged
```

### Problem with a normal (mutable) class
```java
class Employee {
    int id;
    String name;
    void setName(String name) { this.name = name; }
}
// e.name = "Ravi";      → changed directly
// e.setName("Kiran");   → changed using setter
```
- Anyone can change the data → by mistake or on purpose

### Rules to make a class immutable
| # | Rule                                     | Stops                               |
|---|------------------------------------------|-------------------------------------|
| 1 | `private` fields                         | Changes from **outside**            |
| 2 | `final` fields                           | Changes **after the constructor** (even inside the class) |
| 3 | Set fields **only in constructor**       | Data given once, at creation        |
| 4 | **No setters**, only getters             | Changes through methods             |
| 5 | `final` class                            | Changes through a **child class**   |
| 6 | Mutable fields (array, List) → **copy in constructor, copy in getter** | Changes inside the array/List |

```java
// File: ImmutableDemo.java

final class Employee {                        // final class

    private final int id;                     // private final
    private final String name;

    Employee(int id, String name) {           // set only in constructor
        this.id = id;
        this.name = name;
    }

    public int getId() {                      // only getters
        return id;
    }

    public String getName() {
        return name;
    }

    // no setters
}

public class ImmutableDemo {
    public static void main(String[] args) {
        Employee e = new Employee(1, "Amit");

        System.out.println(e.getId());      // 1
        System.out.println(e.getName());    // Amit

        // e.name = "Ravi";      // error → private
        // e.setName("Ravi");    // error → no setter
    }
}
```

### Why make a class immutable?
| Benefit                | Meaning                                                  |
|------------------------|----------------------------------------------------------|
| Safe                   | No one can change data by mistake                        |
| Thread-safe            | Many threads can share it → nobody can change it         |
| Same hashCode always   | Data never changes → hashCode never changes              |
| Easy to trust          | Same value from creation to end                          |

- Real use → account number, PAN, employee ID, config values, dates

---

## 8. private vs final

- `private` only stops **outside** code → a method **inside** the class can still change it
- `final` stops **everyone** after the constructor → even inside methods

```java
class Employee {
    private final String name;

    Employee(String name) {
        this.name = name;        // set once in constructor
    }

    void rename() {
        // this.name = "Ravi";   // compile error → final can't be changed
    }
}
```

```
new Employee("Amit")
     │
     ▼
Constructor runs → name = "Amit"   (only time it can be set)
     │
     ▼
After constructor → name is LOCKED (no method can change it)
```

|                              | `private` | `final`         |
|------------------------------|-----------|-----------------|
| Outside code can change?     | No        | (private handles it) |
| Inside methods can change?   | **Yes**   | **No**          |
| Set in constructor?          | Yes       | Yes (only there) |

- Story: `private` → **locked cupboard** (outsiders can't open, family inside can)
- `final` → **permanent marker** (once written, nobody can change)
- Use **both** → `private final` → full protection

---

## 9. How do we "change" an immutable object?

- We **don't change** it → we **create a new object** with new data
- Same as String → `toUpperCase()` returns a new String
- Story: Aadhaar name change → office **prints a new card** → old card still has old name

```java
// File: ImmutableChangeDemo.java

final class Employee {
    private final int id;
    private final String name;

    Employee(int id, String name) {
        this.id = id;
        this.name = name;
    }

    public int getId()      { return id; }
    public String getName() { return name; }

    // "Change" name → return a NEW object
    public Employee withName(String newName) {
        return new Employee(this.id, newName);
    }
}

public class ImmutableChangeDemo {
    public static void main(String[] args) {
        Employee e1 = new Employee(1, "Amit");
        Employee e2 = e1.withName("Amith");   // new object

        System.out.println(e1.getName());     // Amit  → old unchanged
        System.out.println(e2.getName());     // Amith → new object
        System.out.println(e1 == e2);         // false → two different objects
    }
}
```

| Part                 | Meaning                                  |
|----------------------|------------------------------------------|
| `new Employee(...)`  | Creates a **new** object                 |
| `this.id`            | Copies same id from the old object       |
| `newName`            | Uses the new name                        |
| `return`             | Gives back the new object                |

| Mutable (setter)          | Immutable (new object)                    |
|---------------------------|-------------------------------------------|
| `e1.setName("Amith");`    | `Employee e2 = e1.withName("Amith");`     |
| Same object changed       | New object created                        |
| Old data lost             | Old data safe                             |

### But final can't change – then how?
- **Nothing final is changed** → a **brand-new object** is created
- **Every object has its own copy of fields**
- e1's name set once in **e1's constructor** → stays "Amit" forever
- e2's name set once in **e2's constructor** → stays "Amith" forever
- final means **each object's field is set once** → not "all objects must have the same value"

```
e1 ──► [ id = 1 | name = "Amit"  ]   object 1 (own final fields)
e2 ──► [ id = 1 | name = "Amith" ]   object 2 (own final fields)
```

| Code                         | Allowed? | Why                                                |
|------------------------------|----------|----------------------------------------------------|
| `e1.name = "Amith";`         | No       | Changing e1's final field after its constructor    |
| `new Employee(1, "Amith")`   | Yes      | New object → its final field set first time in its own constructor |

- Story: each student has **own answer sheet**, writes with a pen → Amit can't erase his → Ravi writes on a **new sheet** → fine

---

## 10. final Field – Can it change once set?

- **No** → once a final field is set, it can **never be reassigned**
- Story: writing with a **pen in an exam** → can't erase and rewrite

### Catch – final locks the box, not what's inside
| Field type                   | What final protects                                        |
|------------------------------|------------------------------------------------------------|
| `final int id`               | Value can't change → fully safe                            |
| `final String name`          | Can't point to another String + String is immutable → fully safe |
| `final int[] marks`          | Can't point to another array, **but values inside can change** |
| `final List<String> skills`  | Can't point to another List, **but items can be added/removed** |

```java
final int[] marks = {90, 80};
// marks = new int[]{10, 20};   // error → can't point to new array
marks[0] = 10;                  // allowed → changing value INSIDE
```
- Story: final = **locked address** → can't move to a new house, but furniture inside can still change

---

## 11. Mutable Fields (array / List) – Copy In, Copy Out

### Problem → getter gives out the real box
```java
final class Student {
    private final int[] marks;

    Student(int[] marks) { this.marks = marks; }

    public int[] getMarks() { return marks; }   // gives the SAME array
}

// int[] m = s.getMarks();
// m[0] = 10;                 → student's marks changed!
```
- private final + no setter → **still changed**, because getter gave out the **real array**

### Problem → constructor stores the outside array
- `this.marks = marks;` → stores the **same array** the outside code still has
- Outside code changes its array → student's data changes too

### Fix → give a photocopy
- Constructor → `this.marks = marks.clone();` → keep **own copy**
- Getter → `return marks.clone();` → give out a **copy**
- For List → `new ArrayList<>(skills)` (same idea)
- Story: someone asks for your **marksheet** → give a **photocopy**, not the original

```java
// File: ImmutableArrayDemo.java

final class Student {
    private final int[] marks;

    Student(int[] marks) {
        this.marks = marks.clone();     // keep my own copy
    }

    public int[] getMarks() {
        return marks.clone();           // give out a copy
    }
}

public class ImmutableArrayDemo {
    public static void main(String[] args) {
        int[] original = {90, 80};
        Student s = new Student(original);

        original[0] = 50;                       // try changing through original array
        int[] m = s.getMarks();
        m[0] = 10;                              // try changing through getter

        System.out.println(m[0]);               // 10 → only the copy changed
        System.out.println(s.getMarks()[0]);    // 90 → student safe
    }
}
```

### Which fields need a copy?
| Field                        | Can inside change? | Copy needed? |
|------------------------------|--------------------|--------------|
| `int`, `double`              | No                 | No           |
| `String`, `Integer`          | No (immutable)     | No           |
| array, List, StringBuilder, Date | Yes            | **Yes**      |

### Do I need this now?
- **Yes, only the main idea** → common interview follow-up: *"What if the class has a List field?"*
- Remember this line:
  > "If a field is mutable, like a List, final alone is not enough. I make a copy in the constructor and return a copy from the getter."
- Full List details (`List.copyOf()`, `Collections.unmodifiableList()`) → after **Collections** topic

---

## 12. Questions I Asked (Q&A)

| # | Question                                                   | Answer                                                         |
|---|------------------------------------------------------------|----------------------------------------------------------------|
| 1 | Wrapper class – didn't get it                              | A class that puts a primitive inside an object (pen in a box) → collections, null, methods |
| 2 | Integer cache `==` – didn't get it                         | -128 to 127 objects are ready-made and reused → `==` true; 128 → new objects → `==` false |
| 3 | final already set – can it be changed?                     | No, never reassigned. But array/List contents inside can change |
| 4 | "final fields → changes after the constructor" means?      | private stops outside code; final stops even inside methods after the constructor |
| 5 | How do we "change" an immutable object?                    | Don't change it → create a new object with new data (like String) |
| 6 | But final – how does it change?                            | It doesn't. New object has its own final fields, set once in its own constructor |
| 7 | Do I need the List/mutable field rule?                     | Yes, main idea only → "copy in, copy out" → interview follow-up |
| 8 | Advanced rule (List field) – didn't get it                 | final locks the box, not what's inside → give a photocopy (clone/copy), not the original |

---

## 13. Rules to Remember

### Wrapper classes
- Wrapper = primitive inside an object
- int → **Integer**, char → **Character**, others → capital first letter
- Needed for → collections, null, utility methods
- Wrapper classes are **immutable**

### Autoboxing / Unboxing
- Autoboxing → int → Integer (`Integer.valueOf`)
- Unboxing → Integer → int (`intValue()`)
- Automatic from Java 5
- Unboxing null → **NullPointerException** → check `!= null`

### Integer cache
- -128 to 127 → cached → same object reused
- `==` → true only inside cache range
- **Always use `equals()`** for wrapper comparison

### parseInt vs valueOf
- `parseInt` → int (primitive)
- `valueOf` → Integer (object, uses cache)
- Invalid text → **NumberFormatException**

### Immutable class
- final class
- private final fields
- Set only in constructor
- No setters, only getters
- Mutable fields → copy in constructor, copy in getter
- To "change" → return a **new object**
- private → stops outside; final → stops after constructor (even inside)
- final → can't reassign, but array/List contents can still change
- Examples → String, Integer, all wrappers

---

## 14. Interview Questions

| #  | Question                                                  | Short Answer                                                   |
|----|-----------------------------------------------------------|----------------------------------------------------------------|
| 1  | What is a wrapper class?                                  | Class that wraps a primitive into an object                    |
| 2  | Why do we need wrapper classes?                           | Collections need objects, can be null, utility methods          |
| 3  | What is autoboxing and unboxing?                          | Automatic conversion int → Integer and Integer → int            |
| 4  | What happens when you unbox null?                         | NullPointerException                                           |
| 5  | `Integer a=127, b=127; a==b`? and for 128?                | true (cache), false (new objects)                              |
| 6  | What is the Integer cache range?                          | -128 to 127                                                    |
| 7  | How to compare two Integer objects?                       | Use `equals()`, not `==`                                       |
| 8  | parseInt vs valueOf?                                      | parseInt → int; valueOf → Integer (uses cache)                 |
| 9  | What if parseInt gets "abc"?                              | NumberFormatException                                          |
| 10 | Are wrapper classes immutable?                            | Yes                                                            |
| 11 | What is an immutable class?                               | Object can't change after creation                             |
| 12 | How do you create an immutable class?                     | final class, private final fields, constructor only, no setters, copy mutable fields |
| 13 | Why make the class final?                                 | Child class can't override and change behaviour                |
| 14 | Why private AND final fields?                             | private → no outside access; final → no change after constructor |
| 15 | What if the class has a List / array field?               | final isn't enough → copy in constructor, return a copy from getter |
| 16 | How to "modify" an immutable object?                      | Return a new object with changed data                          |
| 17 | Benefits of immutable class?                              | Thread-safe, safe, constant hashCode, easy to trust            |
| 18 | Examples of immutable classes in Java?                    | String, Integer, Double, all wrappers                          |
| 19 | Is String immutable? Why?                                 | Yes → security, String pool, thread-safe, safe hashCode        |