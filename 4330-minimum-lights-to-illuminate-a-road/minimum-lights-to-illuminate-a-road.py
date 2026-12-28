class Solution:
    def minLights(self, lights: list[int]) -> int:
        n = len(lights)
        ujala = [0]*n

        forward = lights[0]
        if lights[0] > 0:
            ujala[0] = 1

        for i in range(1,n):
            if lights[i] > 0 or forward > 0:
                ujala[i] = 1
                forward -= 1
            
            forward = max(forward, lights[i])
        
        backward = lights[n-1]
        if lights[n-1] > 0:
            ujala[n-1] = 1

        for i in range(n-2,-1,-1):
            if lights[i] > 0 or backward > 0:
                ujala[i] = 1
                backward -= 1
            
            backward = max(backward, lights[i])

        ans = 0

        i = 0
        while i<n:
            if ujala[i] == 0:
                ans += 1
                i += 2
            i += 1

        return ans
        