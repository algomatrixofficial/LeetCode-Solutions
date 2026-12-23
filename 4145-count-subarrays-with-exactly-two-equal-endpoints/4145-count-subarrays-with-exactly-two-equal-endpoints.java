/*
Brute Force

class Solution {
    public int countSubarrays(int[] nums) {
        int n = nums.length, count = 0;
        for (int i = 0; i < n; i++)
            for (int j = i + 1; j < n; j++)
                if (nums[j] == nums[i]) {
                    count++;
                    break;
                }
        return count;
    }
}
*/

class Solution {
    public int countSubarrays(int[] nums) {
        Set<Integer> seen = new HashSet<>();
        int count = 0;
        for (int x : nums)
            if (!seen.add(x)) count++;
        return count;
    }
}
