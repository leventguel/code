using System;
using System.Collections.Generic;

public class Solution
{
    public int[] TwoSum(int[] nums, int target)
    {
        Dictionary<int, int> numMap = new Dictionary<int, int>();
        for (int i = 0; i < nums.Length; i++)
        {
            int complement = target - nums[i];
            if (numMap.ContainsKey(complement))
            {
                return new int[] { numMap[complement], i };
            }
            numMap[nums[i]] = i;
        }
        return new int[0];
    }

    static void Main(string[] args)
    {
        Solution solution = new Solution();
        int[] nums = { 20, 10, 5, 15, 25, 30 };
        int target = 35;
        int[] result = solution.TwoSum(nums, target);
        foreach (int num in result)
        {
            Console.Write(num + " ");
        }
	Console.Write("\n");
        // Output: 0 3
    }
}
