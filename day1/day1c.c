#include <unistd.h>

char buffer[10];

int main()
{
    // 1. initialize frequency array to 0
    int x[1000] = {0};

    // 2. read inputs until eof, divide to get digits, add to frequency array
    while (read(0, &buffer, 4) > 0)
    {
        int idx = buffer[2] - '0';
        idx += (buffer[1] - '0') * 10;
        idx += (buffer[0] - '0') * 100;
        x[idx] += 1;
    }

    // 3. initialize solution indexes and values
    int top = 1;
    int topidx = 0;

    for (int _ = 0; _ < 3; _++)
    {
        // 4. iterate through frequencies, get max index
        for (int idx = 0; idx < 1000; idx++)
        {
            if (x[idx] > x[topidx])
                topidx = idx;
        }

        // 5. remove value from array but store
        top *= topidx;
        x[topidx] = 0;
    }

    // 6. construct answer string, and extract digits to characters
    char ans[12];
    ans[11] = '\n';

    for (int i = 0; i < 11; i++)
    {
        ans[10 - i] = top % 10 + '0';
        top /= 10;
    }

    // 8. output
    write(1, ans, 12);
    return 0;
}
