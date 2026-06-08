#include <iostream>
#include <string>

#include "formatter_ex.h"
#include "solver.h"

int main()
{
    // фиксированные коэффициенты (чтобы CTest не зависал)
    float a = 1.0f;
    float b = -3.0f;
    float c = 2.0f;

    float x1 = 0.0f;
    float x2 = 0.0f;

    try
    {
        solve(a, b, c, x1, x2);

        formatter(std::cout, "x1 = " + std::to_string(x1));
        formatter(std::cout, "x2 = " + std::to_string(x2));
    }
    catch (const std::logic_error& ex)
    {
        formatter(std::cout, ex.what());
    }

    return 0;
}
