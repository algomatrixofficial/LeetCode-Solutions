/*
Brute Force

public class Solution {
    public int CountSubarrays(int[] nums) {
        int n = nums.Length, count = 0;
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

public class Solution {
    public int CountSubarrays(int[] nums) {
        var seen = new HashSet<int>();
        int count = 0;
        foreach (int x in nums)
            if (!seen.Add(x)) count++;
        return count;
    }
}
