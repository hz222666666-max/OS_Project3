import java.util.Scanner;

public class Hello {
    public static void main(String[] args) {

        Scanner input = new Scanner(System.in);

        System.out.print("Enter your name: ");
        String name = input.nextLine();

        System.out.println("========================");
        System.out.println("Hello, " + name);
        System.out.println("Java program is running successfully!");
        System.out.println("========================");

        input.close();
    }
}
