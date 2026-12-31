#include "utility/KSAssert.h"

#include <cstdio>
#include <cstdlib>

namespace Kosma::Core::detail {

[[noreturn]] void assertFail(const char* expr, const char* msg, const char* file, int line) noexcept
{
    std::fprintf(stderr,
                 "Kosma check failed: %s\n  message: %s\n  at %s:%d\n",
                 expr,
                 msg != nullptr ? msg : "",
                 file,
                 line);
    std::fflush(stderr);
    std::abort();
}

}  // namespace Kosma::Core::detail
