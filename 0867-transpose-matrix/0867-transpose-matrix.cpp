/*
Brute Force

class Solution {
public:
    vector<vector<int>> transpose(vector<vector<int>>& matrix) {
        int m = matrix.size(), n = matrix[0].size();
        vector<vector<int>> res;
        for (int col = 0; col < n; col++) {
            vector<int> row;
            for (int i = 0; i < m; i++)
                for (int j = 0; j < n; j++)
                    if (j == col) row.push_back(matrix[i][j]);
            res.push_back(row);
        }
        return res;
    }
};
*/

/*
Better Approach

class Solution {
public:
    vector<vector<int>> transpose(vector<vector<int>>& matrix) {
        int m = matrix.size(), n = matrix[0].size();
        vector<vector<int>> res;
        for (int j = 0; j < n; j++) {
            vector<int> row;
            for (int i = 0; i < m; i++) row.push_back(matrix[i][j]);
            res.push_back(row);
        }
        return res;
    }
};
*/

class Solution {
public:
    vector<vector<int>> transpose(vector<vector<int>>& matrix) {
        int m = matrix.size(), n = matrix[0].size();
        vector<vector<int>> res(n, vector<int>(m));
        for (int i = 0; i < m; i++)
            for (int j = 0; j < n; j++)
                res[j][i] = matrix[i][j];
        return res;
    }
};
