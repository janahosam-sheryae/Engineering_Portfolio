#include <iostream>
#include <string>
#include <iomanip>
#include "Complex.h"

using namespace std;

bool parseComplex(const string& s, Complex& c) {
    size_t pos_i = s.find('i');
    if (pos_i == string::npos) return false;

    string temp = s.substr(0, pos_i);

    size_t pos_sign = temp.find_last_of("+-", temp.length() - 1);
    if (pos_sign == string::npos || pos_sign == 0) return false;

    try {
        double real = stod(temp.substr(0, pos_sign));
        double imag = stod(temp.substr(pos_sign));
        c = Complex(real, imag);
        return true;
    }
    catch (...) {
        return false;
    }
}

int main(int argc, char* argv[]) {
    if (argc < 3) {
        cout << "ERROR: Invalid arguments";
        return 0;
    }

    string op = argv[1];

    if (op == "magnitude") {
        if (argc != 3) {
            cout << "ERROR: Invalid arguments";
            return 0;
        }

        Complex c;
        if (!parseComplex(argv[2], c)) {
            cout << "ERROR: Invalid complex number";
            return 0;
        }

        cout << fixed << setprecision(6) << c.magnitude();
        return 0;
    }

    if (argc != 4) {
        cout << "ERROR: Invalid arguments";
        return 0;
    }

    Complex c1, c2;
    if (!parseComplex(argv[2], c1) || !parseComplex(argv[3], c2)) {
        cout << "ERROR: Invalid complex number";
        return 0;
    }

    Complex result;

    if (op == "add") {
        result = c1.add(c2);
    }
    else if (op == "sub") {
        result = c1.sub(c2);
    }
    else if (op == "mul") {
        result = c1.mul(c2);
    }
    else if (op == "div") {
        if (c2.getReal() == 0 && c2.getImag() == 0) {
            cout << "ERROR: Division by zero";
            return 0;
        }
        result = c1.div(c2);
    }
    else {
        cout << "ERROR: Unknown operation";
        return 0;
    }

    cout << fixed << setprecision(6);
    cout << result.getReal();
    if (result.getImag() >= 0)
        cout << "+";
    cout << result.getImag() << "i";

    return 0;
}
