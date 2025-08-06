#include <iostream>
#include <vector>
#include <unordered_map>

class Solution {
public:
    std::vector<int> twoSum(std::vector<int>& nums, int target) {
        std::unordered_map<int, int> numMap;
        for (int i = 0; i < nums.size(); ++i) {
            int complement = target - nums[i];
            if (numMap.find(complement) != numMap.end()) {
                return {numMap[complement], i};
            }
            numMap[nums[i]] = i;
        }
        return {};
    }
};

// Example usage:
int main() {
    Solution solution;
    std::vector<int> nums = {20, 10, 5, 15, 25, 30};
	    int target = 35;
    std::vector<int> result = solution.twoSum(nums, target);
    for (int num : result) {
        std::cout << num << " ";
    }
    std::cout << "\n" << std::endl;
    // Output: 0 3
    return 0;
}
