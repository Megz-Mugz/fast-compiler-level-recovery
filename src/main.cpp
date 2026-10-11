#include <iostream>

int bar(){
    return 1205;
}

int foo(int curr_num, int some_num){
    std::cout << "curr_num is " << curr_num << std::endl;
    if (curr_num % 7 == 0){
        return bar();
    } else {
        return curr_num + some_num;
    }
}

int main(){

    const int some_num = 10;

    for (int i{0}; i < 100; i++){
        auto final_num = foo(i, some_num);
        std::cout << "The final number is: " << final_num << std::endl;
    }

    return 0;
}