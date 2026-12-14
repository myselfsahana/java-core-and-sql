package methods;


/*
 * Topic  : Command-line Arguments
 * Meaning: Values given to the program BEFORE it starts.
 *          Java stores them automatically in String[] args.
 *
 * How to give values in IntelliJ:
 *   Run dropdown (next to ▶) → Edit Configurations
 *   → Program arguments → type values → OK → Run
 *
 * Example input : Sahana Java Bengaluru
 *   args[0] = "Sahana"
 *   args[1] = "Java"
 *   args[2] = "Bengaluru"
 *
 * Rules:
 *   - Space separates values → each word goes to a separate index
 *   - Use double quotes to keep words together → "Sahana Rao" = one index
 *   - Values are always String → use Integer.parseInt() for numbers
 */
public class CmdArgs {

    // String[] args → array that holds the command-line arguments
    public static void main(String[] args) {

        // args.length → how many values were given
        System.out.println("Number of arguments: " + args.length);

        // Check before using args[0]
        // If no values are given, args[0] will give ArrayIndexOutOfBoundsException
        if (args.length > 0) {

            // Take the first value and store it in our own variable
            String name = args[0];
            System.out.println("Hello " + name);

        } else {
            // Runs when no arguments are given
            System.out.println("No arguments given");
        }

        // Print all values one by one using for-each loop
        System.out.println("All arguments:");
        for (String a : args) {
            System.out.println(a);
        }
    }
}

/*
 * Output (Program arguments: Sahana Java Bengaluru)
 * -------------------------------------------------
 * Number of arguments: 3
 * Hello Sahana
 * All arguments:
 * Sahana
 * Java
 * Bengaluru
 *
 * Output (Program arguments: "Sahana Rao" Bengaluru)
 * --------------------------------------------------
 * Number of arguments: 2
 * Hello Sahana Rao
 * All arguments:
 * Sahana Rao
 * Bengaluru
 */