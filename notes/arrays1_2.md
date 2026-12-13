## Arrays

- One variable that stores many values of the **same type**
- **Why:** no need to create many variables (`m1, m2, m3...`)
- **When:** list of marks, salaries, names, matrix data

---

### 1D Array (single row)
```
marks →  [ 80 | 90 | 75 | 60 | 85 ]
index →     0    1    2    3    4
```
- Index starts from **0**, last index = **length - 1**

**Create**
```java
int[] marks = {80, 90, 75, 60, 85};   // with values
int[] marks = new int[5];             // empty, size 5 (all 0)
```

**Access / change**
```java
marks[0]          // 80 (first)
marks[4]          // 85 (last)
marks[2] = 100;   // change value
marks.length      // 5
```

**Loop**
```java
for (int i = 0; i < marks.length; i++) {   // need index
    System.out.println(marks[i]);
}
for (int m : marks) {                      // only values
    System.out.println(m);
}
```

**Print / sort** → `import java.util.Arrays;`
```java
Arrays.toString(marks)   // [80, 90, 75, 60, 85]
Arrays.sort(marks);      // low → high
```

**Default values (with new)**
| Type    | Default |
|---------|---------|
| int     | 0       |
| double  | 0.0     |
| boolean | false   |
| String  | null    |

**Remember**
- Fixed size – can't grow or shrink (use ArrayList for that)
- Same type only
- `marks[5]` on size 5 → **ArrayIndexOutOfBoundsException**
- Use `i < length`, not `i <= length`
- `System.out.println(marks)` → prints address, use `Arrays.toString()`

---

### 2D Array (table – rows & columns)
- Array of arrays
- **Why:** data with rows and columns
- **When:** marks of students × subjects, matrix, seats

```
              Maths  Science  English
row 0 (Amit)  [ 80     90       75 ]
row 1 (Priya) [ 60     85       95 ]
row 2 (Ravi)  [ 70     65       88 ]
```

**Create**
```java
int[][] marks = {
    {80, 90, 75},
    {60, 85, 95},
    {70, 65, 88}
};
int[][] marks = new int[3][3];   // 3 rows, 3 columns
```

**Access** → `[row][column]`
```java
marks[0][1]    // 90 (Amit, Science)
marks.length       // 3 (rows)
marks[0].length    // 3 (columns)
```

**Loop** (loop inside loop)
```java
for (int i = 0; i < marks.length; i++) {
    for (int j = 0; j < marks[i].length; j++) {
        System.out.print(marks[i][j] + " ");
    }
    System.out.println();
}
```

**Jagged array** → rows of different length
```java
int[][] jagged = { {1, 2}, {3, 4, 5}, {6} };
```

---

### 1D vs 2D
| Point      | 1D                  | 2D                         |
|------------|---------------------|----------------------------|
| Looks like | One row             | Table (rows + columns)     |
| Syntax     | `int[] a`           | `int[][] a`                |
| Access     | `a[i]`              | `a[row][col]`              |
| Loop       | One loop            | Loop inside loop           |
| Example    | Marks of 5 students | 3 students × 3 subjects    |

---

### Interview questions
- Index starts from? → 0
- Length? → `arr.length` (no brackets)
- ArrayIndexOutOfBoundsException? → index doesn't exist
- Can size change? → No, fixed (use ArrayList)
- Default of int array? → 0
- Print array? → `Arrays.toString(arr)`
- Jagged array? → 2D array with rows of different length
- `length` vs `length()`? → array vs String


