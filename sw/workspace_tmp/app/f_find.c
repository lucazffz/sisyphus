// #include "ff.h"
// #include "string.h"

// typedef struct {
//     DIR     dir;
//     char    pattern[13];   /* 8.3 max */
//     FILINFO fno;
// } FF_FIND;

// static int match_pattern(const char *pat, const char *name) {
//     while (*pat && *name) {
//         if (*pat == '*') {
//             /* Skip consecutive stars */
//             while (*pat == '*') pat++;
//             if (!*pat) return 1;                    /* trailing * matches all */
//             while (*name) {
//                 if (match_pattern(pat, name)) return 1;
//                 name++;
//             }
//             return 0;
//         } else if (*pat == '?' || toupper(*pat) == toupper(*name)) {
//             pat++; name++;
//         } else {
//             return 0;
//         }
//     }
//     /* Consume trailing stars */
//     while (*pat == '*') pat++;
//     return (!*pat && !*name);
// }

// /*
//  * ff_findfirst - open directory and find first matching entry
//  *   find  : caller-allocated FF_FIND context
//  *   path  : directory to search, e.g. "0:/"
//  *   pattern: filename pattern, e.g. "*.bin" or "data??.csv"
//  *   fno   : filled with match on FR_OK
//  */
// FRESULT ff_findfirst(FF_FIND *find, FILINFO *fno, const char *path, const char *pattern) {
//     FRESULT res;

//     strncpy(find->pattern, pattern, sizeof(find->pattern) - 1);
//     find->pattern[sizeof(find->pattern) - 1] = '\0';

//     res = f_opendir(&find->dir, path);
//     if (res != FR_OK) return res;

//     /* Reuse ff_findnext to get first match */
//     return ff_findnext(find, fno);
// }

// /*
//  * ff_findnext - advance to next matching entry
//  */
// FRESULT ff_findnext(FF_FIND *find, FILINFO *fno) {
//     FRESULT res;

//     while (1) {
//         res = f_readdir(&find->dir, fno);
//         if (res != FR_OK || fno->fname[0] == '\0') {
//             /* End of directory or error — blank fname signals no more entries */
//             fno->fname[0] = '\0';
//             return res;
//         }
//         if (fno->fname[0] == '.') continue;    /* skip . and .. */
//         if (match_pattern(find->pattern, fno->fname)) return FR_OK;
//     }
// }

// /*
//  * ff_findclose - release directory handle
//  */
// FRESULT ff_findclose(FF_FIND *find) {
//     return f_closedir(&find->dir);
// }
