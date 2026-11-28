#ifndef ATM_SIMULATOR_DATA_TRANSACTION_ERROR_H
#define ATM_SIMULATOR_DATA_TRANSACTION_ERROR_H

#include <cstdint>

enum class TransactionError : std::uint8_t {
  kNegativeAmount,
  kInsufficientFunds,
  kStorageFailure,
};

#endif
