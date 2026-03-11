#include <assert.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

/*
 * sanitize_cookie_path() from libcurl 7.34.0 (lib/cookie.c)
 * CVE-2014-3620 related — strlen on empty string after quote
 * removal causes size_t underflow in the trailing-slash check.
 */
char *sanitize_cookie_path(const char *cookie_path)
{
    size_t len;
    char *new_path = strdup(cookie_path);
    if (!new_path)
        return NULL;

    if (new_path[0] == '\"') {
        memmove((void *)new_path, (const void *)(new_path + 1), strlen(new_path));
    }
    if (new_path[strlen(new_path) - 1] == '\"') {
        new_path[strlen(new_path) - 1] = 0x0;
    }

    if (new_path[0] != '/') {
        free(new_path);
        new_path = strdup("/");
        return new_path;
    }

    len = strlen(new_path);
    if (1 < len && new_path[len - 1] == '/') {
        new_path[len - 1] = 0x0;
    }

    return new_path;
}

int main(int argc, char **argv)
{
    unsigned char buf[2048];
    FILE *f;
    size_t len;
    char *res = NULL;

    assert(argc == 2);

    f = fopen(argv[1], "rb");
    if (!f)
        return 0;

    len = fread(buf, 1, sizeof(buf) - 1, f);
    fclose(f);

    if (len == 0)
        return 0;

    buf[len] = '\0';

    res = sanitize_cookie_path((const char *)buf);

    if (res)
        free(res);

    return 0;
}
