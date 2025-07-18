def longest_common_substring_length(s, t):

    m = len(str1)
    n = len(str2)
    dp = [[0] * (n + 1) for _ in range(m + 1)]  #
    max_length = 0

    # Fill the DP table
    for i in range(1, m + 1):  #
        for j in range(1, n + 1):  #
            if str1[i - 1] == str2[j - 1]:  #
                # If characters match, the length of the common suffix is
                # 1 + the length of the common suffix of the previous characters
                dp[i][j] = dp[i - 1][j - 1] + 1  #
                # Update max_length if a new maximum is found
                max_length = max(max_length, dp[i][j])  #
            else:
                # If characters don't match, the common suffix length is 0
                dp[i][j] = 0  #

    return max_length
