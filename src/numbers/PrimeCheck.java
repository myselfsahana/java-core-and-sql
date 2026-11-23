package numbers;

import java.util.Scanner;


public class PrimeCheck {

    static boolean checkPrime(int n){
        // prime number - divide by 1 and itself other than that if it divides it is not prime

        if(n<=1){
           return false;
        }
        else{
            for(int i=2;i*i<=n;i++){
                if(n%i==0){
                    return false;
                }
            }
        }
        return true;
    }

    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        System.out.println("Enter number");
        int num = sc.nextInt();
      boolean result = checkPrime(num);
      if(result){
          System.out.println("Prime Number");
      }
      else{
          System.out.println("Not Prime Number");
      }

    }
}
