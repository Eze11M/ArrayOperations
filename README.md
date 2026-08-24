# ArrayOperations Contract

A simple contract that features some examples of array operations on solidity.

### This contract features:

Consists on a series of basic solidity array operations, exposing external functions to test its behaviour.
The code itself features:
1. Exposes a public dynamic array of uint8.
2. Exposes solidity native operations:
   * push(uint8) operation that pushes a unit8 value to the array.
   * del(uint256) operation that deletes an index value from the array.
   * pop() operation that pops last element in the array.
   * remove(uint256) operation that removes an index element from the array by left-shifting its values and poping the last one.
   * replace(uint256, uint8) operation that replaces an index element with uint8 value provided.
3. Exposes a solidity test suite that evaluates remove operation on edge cases.
4. Presents custom event and error handling.

### Disclaimer:

This repository is a test-only repository where solidity array operations are being explored. Code written on test cases may cause buggy behaviour due to storage value replacement during concurrent executions. Is made only for educational purpouses and it is not a ready-to-copy production-viable source code.