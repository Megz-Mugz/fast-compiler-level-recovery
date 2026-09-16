#include <stdio.h>

int foo(int x, int y)
{
    return x + y;
};

int bar(int x, int y)
{
    return x + y;
};


int main()
{
    for (int i = 0; i < 100; i++){
        int first_num = foo(i, i+1);
        int second_num = bar(i, i+10);
        
        int answer = first_num + second_num;

        printf("The sum of the two numbers is: %d\n", answer);
    }

    return 0;
}