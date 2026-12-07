/*
Brute Force

class Solution {
public:
    int sortArray(vector<int>& nums, vector<int>& pre, vector<int>& cost) {
        vector<int> goal = nums;
        sort(goal.begin(), goal.end());
        set<vector<int>> states = {nums};
        vector<vector<int>> frontier = {nums};
        while (!frontier.empty()) {
            vector<vector<int>> nxt;
            for (auto& s : frontier)
                for (int p : pre) {
                    vector<int> t = s;
                    reverse(t.begin(), t.begin() + p);
                    if (states.insert(t).second) nxt.push_back(t);
                }
            frontier = nxt;
        }
        if (!states.count(goal)) return -1;
        map<vector<int>, long long> dist;
        for (auto& s : states) dist[s] = LLONG_MAX;
        dist[nums] = 0;
        bool changed = true;
        while (changed) {
            changed = false;
            for (auto& s : states) {
                if (dist[s] == LLONG_MAX) continue;
                for (int i = 0; i < pre.size(); i++) {
                    vector<int> t = s;
                    reverse(t.begin(), t.begin() + pre[i]);
                    if (dist[s] + cost[i] < dist[t]) {
                        dist[t] = dist[s] + cost[i];
                        changed = true;
                    }
                }
            }
        }
        return dist[goal];
    }
};
*/

/*
Better Approach

class Solution {
public:
    int sortArray(vector<int>& nums, vector<int>& pre, vector<int>& cost) {
        vector<int> goal = nums;
        sort(goal.begin(), goal.end());
        map<vector<int>, long long> dist;
        priority_queue<pair<long long, vector<int>>, vector<pair<long long, vector<int>>>, greater<>> pq;
        dist[nums] = 0;
        pq.push({0, nums});
        while (!pq.empty()) {
            auto [d, s] = pq.top();
            pq.pop();
            if (s == goal) return d;
            if (d > dist[s]) continue;
            for (int i = 0; i < pre.size(); i++) {
                vector<int> t = s;
                reverse(t.begin(), t.begin() + pre[i]);
                auto it = dist.find(t);
                if (it == dist.end() || d + cost[i] < it->second) {
                    dist[t] = d + cost[i];
                    pq.push({d + cost[i], t});
                }
            }
        }
        return -1;
    }
};
*/

class Solution {
public:
    int flip(int s, int p) {
        int low = s & ((1 << (3 * p)) - 1), res = s ^ low;
        for (int i = 0; i < p; i++) res |= ((low >> (3 * i)) & 7) << (3 * (p - 1 - i));
        return res;
    }

    int sortArray(vector<int>& nums, vector<int>& pre, vector<int>& cost) {
        int n = nums.size(), start = 0, goal = 0;
        for (int i = 0; i < n; i++) {
            start |= nums[i] << (3 * i);
            goal |= i << (3 * i);
        }
        unordered_map<int, long long> dist;
        priority_queue<pair<long long, int>, vector<pair<long long, int>>, greater<>> pq;
        dist[start] = 0;
        pq.push({0, start});
        while (!pq.empty()) {
            auto [d, s] = pq.top();
            pq.pop();
            if (s == goal) return d;
            if (d > dist[s]) continue;
            for (int i = 0; i < pre.size(); i++) {
                int t = flip(s, pre[i]);
                auto it = dist.find(t);
                if (it == dist.end() || d + cost[i] < it->second) {
                    dist[t] = d + cost[i];
                    pq.push({d + cost[i], t});
                }
            }
        }
        return -1;
    }
};
