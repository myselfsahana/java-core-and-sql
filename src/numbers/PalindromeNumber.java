package numbers;

import java.util.Scanner;

public class PalindromeNumber {
      //A palindrome is something that reads the same forwards and backwards.
    static String isPalindrome(int n){
        int rev=0;
        int n1 = n;
        if(n1<0){
            return "not a palindrome";
        }
        while(n1!=0){
            int last = n1%10;
          rev =     rev*10+last;
          n1 = n1/10;
        }
       if(rev==n){
           return "palindrome";
       }
       return "not palindrome";
    }

    public  static void main(String[] args) {
        Scanner sc=new Scanner(System.in);
        System.out.println("Enter a number");
        int n=sc.nextInt();

        String result = isPalindrome(n);
        System.out.println(result);

    }

}
