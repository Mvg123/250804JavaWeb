package sec01.exam04;

import java.util.Scanner;

public class Exception1 {

	public static void main(String[] args) {
		Scanner scan = new Scanner(System.in);
		System.out.print("숫자 입력: ");
		int num = scan.nextInt();
		
		try {
			int arr[] = new int[5];
			arr[num] = 10 / num;
		}catch(ArrayIndexOutOfBoundsException | ArithmeticException e) {
			System.out.println(e.getMessage());
		}
	}

}
