#include <iostream>

#if defined(_MSVC_LANG)
static_assert(_MSVC_LANG >= 202302L, "Rava requires C++23.");
#else
static_assert(__cplusplus >= 202302L, "Rava requires C++23.");
#endif

int main()
{
    std::cout << "Rava Sandbox is running.\n";
    return 0;
}
