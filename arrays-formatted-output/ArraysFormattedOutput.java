import java.util.Arrays;
import java.util.Scanner;

public class ArraysFormattedOutput {

    static int calculateSum(int[] arr) {
        int sum = 0;
        for (int num : arr) {
            sum += num;
        }
        return sum;
    }

    static double calculateAverage(int[] arr) {
        return (double) calculateSum(arr) / arr.length;
    }

    static int findLargest(int[] arr) {
        int largest = arr[0];
        for (int num : arr) {
            if (num > largest) {
                largest = num;
            }
        }
        return largest;
    }

    static int findSmallest(int[] arr) {
        int smallest = arr[0];
        for (int num : arr) {
            if (num < smallest) {
                smallest = num;
            }
        }
        return smallest;
    }

    static int[] sortArray(int[] arr) {
        int[] sorted = arr.clone();
        Arrays.sort(sorted);
        return sorted;
    }

    public static void main(String[] args) {
        try (Scanner sc = new Scanner(System.in)) {
            System.out.print("Enter the number of elements: ");
            int n = sc.nextInt();

            if (n <= 0) {
                System.out.println("The array is empty. No calculations possible.");
                return;
            }

            int[] arr = new int[n];

            System.out.println("Enter " + n + " numbers:");
            for (int i = 0; i < n; i++) {
                arr[i] = sc.nextInt();
            }

            System.out.println("\n========== ARRAY RESULTS ==========");
            System.out.printf("%-20s : %d%n", "Sum", calculateSum(arr));
            System.out.printf("%-20s : %.2f%n", "Average", calculateAverage(arr));
            System.out.printf("%-20s : %d%n", "Largest", findLargest(arr));
            System.out.printf("%-20s : %d%n", "Smallest", findSmallest(arr));
            System.out.printf("%-20s : %s%n", "Sorted Array", Arrays.toString(sortArray(arr)));
            System.out.println("===================================");
        }
    }
}
