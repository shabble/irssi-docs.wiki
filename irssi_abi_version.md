| Irssi Release | IRSSI_ABI_VERSION |
| ------------- | ----------------- |
| 0.8.18 | 1 |
| 0.8.19 | 2 |
| 0.8.20 | 2 |
| 0.8.21 | 2 |
| 1.0.0 | 7 |
| 1.0.1 | 7 |
| 1.0.2 | 7 |
| 1.0.3 | 7 |
| 1.0.4 | 7 |
| 1.0.5 | 7 |
| 1.0.6 | 7 |
| 1.0.7 | 7 |
| 1.0.8 | 7 |
| 1.1.0 | 13 |
| 1.1.1 | 13 |
| 1.1.2 | 13 |
| 1.1.3 | 13 |
| 1.2.0 | 20 |
| 1.2.1 | 20 |
| 1.2.2 | 20 |
| 1.2.3 | 20 |
| 1.3.0-an | 41 |
| 1.3.1-an | 41 |
| 1.3.2-an | 41 |
| 1.4.0-an | 46 |
| 1.4.1 | 46 |
| 1.4.2 | 46 |
| 1.4.3 | 46 |
| 1.4.4 | 46 |

<!-- to regenerate this table, run the following command inside your Irssi git clone:

for tag in $(git tag); do
    echo "| $tag | $(
        git show ${tag}:src/common.h \
        | awk '$2 == "IRSSI_ABI_VERSION" {
            print $3
        }'
    ) |";
done \
| sort --version-sort \
| grep -v -- '-\||  |'

-->