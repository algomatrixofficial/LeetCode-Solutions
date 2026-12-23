/*
Brute Force

int calculateScore(char* word, char* chars, int* limits, int limitsSize) {
    int score = 0;
    for (int i = 0; i < limitsSize; i++) {
        int used = 0;
        for (int k = 0; word[k]; k++)
            if (word[k] == chars[i] && used < limits[i]) {
                used++;
                score++;
            }
    }
    return score;
}
*/

int calculateScore(char* word, char* chars, int* limits, int limitsSize) {
    int cnt[26] = {0};
    for (int k = 0; word[k]; k++) cnt[word[k] - 'a']++;
    int score = 0;
    for (int i = 0; i < limitsSize; i++) {
        int c = cnt[chars[i] - 'a'];
        score += c < limits[i] ? c : limits[i];
    }
    return score;
}
