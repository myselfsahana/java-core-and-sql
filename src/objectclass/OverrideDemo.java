package objectclass;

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
        Customer c2 = new Customer(101, "Amit");   // same data, new object
        Customer c3 = c1;                          // same object

        System.out.println(c1.equals(c2));   // true ✅ (same data)
        System.out.println(c1.equals(c3));   // true    (same object)

        System.out.println(c1.hashCode());   // 2048627
        System.out.println(c2.hashCode());   // 2048627 ✅ (same data → same number)
        System.out.println(c3.hashCode());   // 2048627
    }
}
