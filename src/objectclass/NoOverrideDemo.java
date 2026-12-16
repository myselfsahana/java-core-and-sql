package objectclass;

class CustomerDefault {
    int id;
    String name;

    CustomerDefault(int id, String name) {
        this.id = id;
        this.name = name;
    }
}

public class NoOverrideDemo {
    public static void main(String[] args) {
        CustomerDefault c1 = new CustomerDefault(101, "Amit");
        CustomerDefault c2 = new CustomerDefault(101, "Amit");
        CustomerDefault c3 = c1;

        System.out.println(c1.equals(c2));   // false
        System.out.println(c1.equals(c3));   // true

        System.out.println(c1.hashCode());
        System.out.println(c2.hashCode());
        System.out.println(c3.hashCode());
    }
}
