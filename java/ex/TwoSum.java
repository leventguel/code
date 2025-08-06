// Importing necessary Java utilities
import java.util.HashMap;
import java.util.Map;

// Definition of the TwoSum class
public class TwoSum {

    // Method to find two numbers in the array that add up to the target
    public int[] twoSum(int[] nums, int target) {
        // Creating a HashMap to store numbers and their indices
        Map<Integer, Integer> numMap = new HashMap<>();

        // Iterating through the array
        for (int i = 0; i < nums.length; i++) {
            // Calculating the complement for the current number
            int complement = target - nums[i];

            // Checking if complement exists in the HashMap
            if (numMap.containsKey(complement)) {
                // If complement exists, return the indices of the two numbers
                return new int[]{numMap.get(complement), i};
            }

            // Storing the current number and its index in the HashMap
            numMap.put(nums[i], i);
        }

        // If no such pair is found, return an empty array
        return new int[0];
    }

    // Main method for testing the TwoSum class
    public static void main(String[] args) {
        // Creating an instance of the TwoSum class
        TwoSum twoSum = new TwoSum();

        // Input array and target sum
        int[] nums = {20, 10, 5, 15, 25, 30};
        int target = 35;

        // Finding the indices of the two numbers that add up to the target
        int[] result = twoSum.twoSum(nums, target);

        // Printing the indices of the two numbers
        for (int num : result) {
            System.out.print(num + " ");
        }
	
	System.out.println("\n");
	
        // Output: 0 3
    }
}
