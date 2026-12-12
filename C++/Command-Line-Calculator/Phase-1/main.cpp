#include <iostream>
#include <string>
#include <cstdlib>
#include <cmath>
#include <iomanip>

using namespace std;

int main(int argc, char* argv[]) {

    if (argc != 4) {
        cout << "ERROR: Invalid arguments" << endl;
        return 1;
    }

    string operation = argv[1];
    string num1_str = argv[2];
    string num2_str = argv[3];


    double num1, num2;
    try {
        num1 = stod(num1_str);
        num2 = stod(num2_str);
    }
    catch (...) {

        cout << "ERROR: Invalid arguments" << endl;
        return 1;
    }


    if (operation != "add" && operation != "sub" &&
        operation != "mul" && operation != "div" && operation != "pow") {
        cout << "ERROR: Unknown operation" << endl;
        return 1;
    }


    double result;

    if (operation == "add") {
        result = num1 + num2;
    }
    else if (operation == "sub") {
        result = num1 - num2;
    }
    else if (operation == "mul") {
        result = num1 * num2;
    }
    else if (operation == "div") {

        if (num2 == 0) {
            cout << "ERROR: Division by zero" << endl;
            return 1;
        }
        result = num1 / num2;
    }
    else if (operation == "pow") {

        if (num1 < 0 && fmod(num2, 1.0) != 0.0) {
            cout << "ERROR: Invalid result" << endl;
            return 1;
        }
        result = pow(num1, num2);
    }


    if (isnan(result) || isinf(result)) {
        cout << "ERROR: Invalid result" << endl;
        return 1;
    }


    cout << fixed << setprecision(6) << result << endl;

    return 0;
}
