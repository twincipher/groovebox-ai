#include "runtime.h"
#include <iostream>
namespace runtime {
  void init() { std::cout << "Runtime init (stub)\n"; }
  void shutdown() { std::cout << "Runtime shutdown (stub)\n"; }
}
