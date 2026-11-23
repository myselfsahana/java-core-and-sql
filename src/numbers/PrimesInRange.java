package numbers;

import java.util.Scanner;

public class PrimesInRange {

    static boolean primecheck(int n){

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
      return  true;
    }

    public static void main(String[] args) {

        Scanner sc=new Scanner(System.in);
        System.out.println("enter the start number");
        int start=sc.nextInt();
        System.out.println("enter the end number");
        int end=sc.nextInt();
        while(start<=end){
           boolean result=primecheck(start);
           if(result==true){
               System.out.println(start+"prime number");
           }
            start=start+1;
        }
    }
}
