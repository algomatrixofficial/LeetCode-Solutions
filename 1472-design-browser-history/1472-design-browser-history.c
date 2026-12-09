/*
Brute Force

typedef struct {
    char** pages;
    int size;
    int capacity;
    int cur;
} BrowserHistory;

BrowserHistory* browserHistoryCreate(char* homepage) {
    BrowserHistory* obj = malloc(sizeof(BrowserHistory));
    obj->capacity = 8;
    obj->pages = malloc(obj->capacity * sizeof(char*));
    obj->pages[0] = strdup(homepage);
    obj->size = 1;
    obj->cur = 0;
    return obj;
}

void browserHistoryVisit(BrowserHistory* obj, char* url) {
    while (obj->size - 1 > obj->cur) free(obj->pages[--obj->size]);
    if (obj->size == obj->capacity) {
        obj->capacity *= 2;
        obj->pages = realloc(obj->pages, obj->capacity * sizeof(char*));
    }
    obj->pages[obj->size++] = strdup(url);
    obj->cur++;
}

char* browserHistoryBack(BrowserHistory* obj, int steps) {
    obj->cur = obj->cur - steps > 0 ? obj->cur - steps : 0;
    return obj->pages[obj->cur];
}

char* browserHistoryForward(BrowserHistory* obj, int steps) {
    obj->cur = obj->cur + steps < obj->size - 1 ? obj->cur + steps : obj->size - 1;
    return obj->pages[obj->cur];
}

void browserHistoryFree(BrowserHistory* obj) {
    for (int i = 0; i < obj->size; i++) free(obj->pages[i]);
    free(obj->pages);
    free(obj);
}
*/

/*
Better Approach

typedef struct {
    char* backStack[5001];
    char* forwardStack[5001];
    int backTop;
    int forwardTop;
    char* current;
} BrowserHistory;

BrowserHistory* browserHistoryCreate(char* homepage) {
    BrowserHistory* obj = malloc(sizeof(BrowserHistory));
    obj->backTop = 0;
    obj->forwardTop = 0;
    obj->current = strdup(homepage);
    return obj;
}

void browserHistoryVisit(BrowserHistory* obj, char* url) {
    obj->backStack[obj->backTop++] = obj->current;
    obj->current = strdup(url);
    obj->forwardTop = 0;
}

char* browserHistoryBack(BrowserHistory* obj, int steps) {
    while (steps > 0 && obj->backTop > 0) {
        obj->forwardStack[obj->forwardTop++] = obj->current;
        obj->current = obj->backStack[--obj->backTop];
        steps--;
    }
    return obj->current;
}

char* browserHistoryForward(BrowserHistory* obj, int steps) {
    while (steps > 0 && obj->forwardTop > 0) {
        obj->backStack[obj->backTop++] = obj->current;
        obj->current = obj->forwardStack[--obj->forwardTop];
        steps--;
    }
    return obj->current;
}

void browserHistoryFree(BrowserHistory* obj) {
    free(obj);
}
*/

typedef struct Page {
    char* url;
    struct Page* prev;
    struct Page* next;
} Page;

typedef struct {
    Page* cur;
} BrowserHistory;

Page* newPage(char* url) {
    Page* page = malloc(sizeof(Page));
    page->url = strdup(url);
    page->prev = NULL;
    page->next = NULL;
    return page;
}

BrowserHistory* browserHistoryCreate(char* homepage) {
    BrowserHistory* obj = malloc(sizeof(BrowserHistory));
    obj->cur = newPage(homepage);
    return obj;
}

void browserHistoryVisit(BrowserHistory* obj, char* url) {
    Page* node = newPage(url);
    obj->cur->next = node;
    node->prev = obj->cur;
    obj->cur = node;
}

char* browserHistoryBack(BrowserHistory* obj, int steps) {
    while (steps > 0 && obj->cur->prev != NULL) {
        obj->cur = obj->cur->prev;
        steps--;
    }
    return obj->cur->url;
}

char* browserHistoryForward(BrowserHistory* obj, int steps) {
    while (steps > 0 && obj->cur->next != NULL) {
        obj->cur = obj->cur->next;
        steps--;
    }
    return obj->cur->url;
}

void browserHistoryFree(BrowserHistory* obj) {
    free(obj);
}