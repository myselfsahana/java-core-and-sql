# Operators & Control Flow

---

## 1. Operators

- Operator = symbol that does something with values (`+` adds, `>` compares)

### Arithmetic (maths)
| Operator | Meaning   | Example  | Result |
|----------|-----------|----------|--------|
| `+`      | Add       | `10 + 3` | 13     |
| `-`      | Subtract  | `10 - 3` | 7      |
| `*`      | Multiply  | `10 * 3` | 30     |
| `/`      | Divide    | `10 / 3` | 3      |
| `%`      | Remainder | `10 % 3` | 1      |

- **Why:** to do calculations
- **When:** totals, averages, salary calculations
- `%` uses → `n % 2 == 0` (even number), `n % 10` (last digit)

### Relational (compare → true/false)
| Operator | Meaning          | Example  | Result |
|----------|------------------|----------|--------|
| `==`     | Equal            | `5 == 5` | true   |
| `!=`     | Not equal        | `5 != 3` | true   |
| `>`      | Greater than     | `5 > 3`  | true   |
| `<`      | Less than        | `5 < 3`  | false  |
| `>=`     | Greater or equal | `5 >= 5` | true   |
| `<=`     | Less or equal    | `3 <= 5` | true   |

- **Why:** to compare two values
- **When:** inside if conditions and loops → `if (marks >= 35)`
- `=` assigns a value, `==` compares two values

### Logical (combine conditions)
| Operator | Meaning                | Example                |
|----------|------------------------|------------------------|
| `&&`     | AND – both true        | `age > 18 && age < 60` |
| `\|\|`   | OR – any one true      | `day == 6 \|\| day == 7` |
| `!`      | NOT – reverses         | `!true` → false        |

- **Why:** to check more than one condition together
- **When:** "age between 18 and 60", "Saturday or Sunday"

### Assignment
| Operator | Same as     |
|----------|-------------|
| `x += 5` | `x = x + 5` |
| `x -= 5` | `x = x - 5` |
| `x *= 5` | `x = x * 5` |

- **Why:** shorter way to update a variable
- **When:** adding to a total → `sum += n`

### Increment / Decrement
| Operator | Meaning     |
|----------|-------------|
| `x++`    | Add 1       |
| `x--`    | Subtract 1  |

- **Why:** to increase or decrease by 1 quickly
- **When:** counters, loops → `i++`
- `x++` → use first, then add
- `++x` → add first, then use
```java
int x = 5;
int a = x++;   // a = 5, x = 6
int y = 5;
int b = ++y;   // y = 6, b = 6
```

### Ternary (short if-else)
```java
String result = (marks >= 35) ? "Pass" : "Fail";
```
- Format → `condition ? valueIfTrue : valueIfFalse`
- **Why:** to write a simple if-else in one line
- **When:** choosing between two values

---

## 2. Control Flow

- Decides which code runs and how many times

### if / else if / else
```java
if (marks >= 90) {
    System.out.println("A grade");
} else if (marks >= 60) {
    System.out.println("B grade");
} else {
    System.out.println("C grade");
}
```
- Checks top to bottom, runs only the **first true** block
- `else` runs if nothing above is true
- **Why:** to make decisions
- **When:** checking **ranges** or **complex conditions** → marks, age, salary

### switch
```java
switch (day) {
    case 1:
        System.out.println("Monday");
        break;
    case 2:
        System.out.println("Tuesday");
        break;
    default:
        System.out.println("Invalid day");
}
```
- `break` → stop after matching case
- `default` → runs if no case matches (like else)
- No `break` → **fall-through** (next cases also run)
- **Why:** cleaner than many if-else for fixed values
- **When:** checking **one variable against exact values** → day number, menu choice

**New style (Java 14+) – no break needed**
```java
switch (day) {
    case 1 -> System.out.println("Monday");
    case 2 -> System.out.println("Tuesday");
    default -> System.out.println("Invalid");
}
```

### if-else vs switch
| Use if-else when        | Use switch when            |
|-------------------------|----------------------------|
| Checking ranges         | Checking exact values      |
| `marks >= 60`           | `day == 3`                 |
| Complex conditions      | Many fixed options (menu)  |

---

## 3. Loops

- Repeat code many times

### for loop
```java
for (int i = 1; i <= 5; i++) {
    System.out.println(i);
}
// 1 2 3 4 5
```
| Part        | Meaning                         |
|-------------|---------------------------------|
| `int i = 1` | Start                           |
| `i <= 5`    | Condition – keep going if true  |
| `i++`       | Update – after each round       |

- **Why:** repeat a fixed number of times
- **When:** you **know the count** → print 1 to 10, go through array by index

### while loop
```java
int n = 1234;
while (n > 0) {
    System.out.println(n % 10);
    n = n / 10;
}
// 4 3 2 1
```
- Checks condition **first**, then runs
- If condition is false at start → runs **0 times**
- **Why:** repeat until something happens
- **When:** you **don't know the count** → reverse a number, read until user stops

### do-while loop
```java
int i = 10;
do {
    System.out.println(i);
    i++;
} while (i <= 5);
// Output: 10
```
- Runs **first**, then checks condition
- Runs **at least once**, even if condition is false
- Note the `;` after `while (...)`
- **Why:** when code must run at least one time
- **When:** **menus** → show menu once, then ask to continue
- Example: eat one bite first, then ask "am I hungry?"

**while vs do-while (i = 10, condition i <= 5)**
| Loop     | Steps                          | Output  |
|----------|--------------------------------|---------|
| while    | Check (false) → stop           | Nothing |
| do-while | Run (print 10) → check → stop  | 10      |

### for-each loop
```java
int[] marks = {80, 90, 75};
for (int m : marks) {
    System.out.println(m);
}
```
- Read as "for each m in marks"
- **Why:** simple way to go through every item
- **When:** going through **arrays or lists** (no index needed)

### break and continue
| Keyword    | Meaning                         |
|------------|---------------------------------|
| `break`    | Stop the loop completely        |
| `continue` | Skip this round, go to next     |

```java
for (int i = 1; i <= 5; i++) {
    if (i == 3) continue;   // skip 3
    if (i == 5) break;      // stop at 5
    System.out.println(i);
}
// 1 2 4
```
- **break when:** found what you need → stop searching
- **continue when:** skip some values → skip even numbers

### Which loop to use
| Loop     | Use when                 | Runs at least once? |
|----------|--------------------------|---------------------|
| for      | Know the count           | No                  |
| while    | Don't know the count     | No                  |
| do-while | Must run once (menu)     | Yes                 |
| for-each | Go through array/list    | No                  |

---

## Interview questions
- `=` vs `==` → assign vs compare
- `x++` vs `++x` → use then add vs add then use
- What does `%` do? → gives remainder
- No `break` in switch? → fall-through, next cases also run
- `while` vs `do-while`? → do-while runs at least once
- `break` vs `continue`? → stop loop vs skip one round
- Can switch use String? → Yes (from Java 7)