import java.util.*;

public class PasswordValidator {
    private static final int MIN_LENGTH = 8;

    public static void main(String[] args) {
        Scanner input = new Scanner(System.in);
        String password;

        do {
            System.out.print("Enter password: ");
            password = input.nextLine();
        } while (!isValidPassword(password));

        System.out.println("Valid password: " + password);
        input.close();
    }

    public static boolean isValidPassword(String password) {
        boolean hasUpperCase = false;
        boolean hasDigit = false;

        if (password.length() < MIN_LENGTH) {
            System.out.println("Password is too short");
            return false;
        }

        for (char ch : password.toCharArray()) {
            if (Character.isUpperCase(ch)) {
                hasUpperCase = true;
            }
            if (Character.isDigit(ch)) {
                hasDigit = true;
            }
        }

        if (!hasUpperCase) {
            System.out.println("Missing uppercase letter");
        }
        if (!hasDigit) {
            System.out.println("Missing digit");
        }

        return hasUpperCase && hasDigit;
    }

}
