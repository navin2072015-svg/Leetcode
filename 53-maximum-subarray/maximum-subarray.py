
class Solution:
    def maxSubArray(self, nums: List[int]) -> int:

        cs = nums[0]
        mcs = nums[0]

        if len(nums) == 1:
            return mcs

        for i in range(1, len(nums)):
            cs = max(nums[i], cs + nums[i])
            mcs = max(cs, mcs)

        return mcs
