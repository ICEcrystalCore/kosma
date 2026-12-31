#ifndef KOSMA_KSASSERT_H
#define KOSMA_KSASSERT_H

#include "KsCoreAPI.h"

namespace Kosma::Core::detail {

[[noreturn]] KS_CORE_API void assertFail(const char* expr,
                                         const char* msg,
                                         const char* file,
                                         int line) noexcept;

}  // namespace Kosma::Core::detail

// Always-active check for contract violations (e.g. bounds checks, empty optional access).
#define KS_CHECK(expr, msg)                                                      \
    do {                                                                         \
        if (!(expr)) [[unlikely]] {                                              \
            ::Kosma::Core::detail::assertFail(#expr, (msg), __FILE__, __LINE__); \
        }                                                                        \
    } while (false)

// Debug-only assertion for internal invariants.
#if defined(IS_DEBUG) || !defined(NDEBUG)
    #define KS_ASSERT(expr, msg) KS_CHECK(expr, msg)
#else
    #define KS_ASSERT(expr, msg) \
        do {                     \
        } while (false)
#endif

#endif  // KOSMA_KSASSERT_H
