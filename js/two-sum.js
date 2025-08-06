var twoSum = function(nums, target) {
    const numMap = new Map();
    for (let i = 0; i < nums.length; i++) {
        const complement = target - nums[i];
        if (numMap.has(complement)) {
            return [numMap.get(complement), i];
        }
        numMap.set(nums[i], i);
    }
    return [];
};

// Example usage:
const nums = [20, 10, 5, 15, 25, 30];
const target = 35;
console.log(twoSum(nums, target)); // Output: [0, 3]
console.log("\n");
