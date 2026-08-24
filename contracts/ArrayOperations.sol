// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract ArrayOperations {
    uint8[] public arr;

    event Test1PassedEvent();
    event Test2PassedEvent();
    event Test3PassedEvent();
    event Test4PassedEvent();

    event ValuePushEvent(uint256);
    event IndexDeleteEvent(uint256);
    event ValuePopEvent(uint8);
    event IndexRemoveEvent(uint256);
    event IndexReplaceEvent(uint256, uint8);

    error IndexOutOfBoundsError();

    modifier inBounds(uint256 _index) {
        require(_index < arr.length, IndexOutOfBoundsError());
        _;
    }

    function push(uint8 _value) external {
        arr.push(_value);

        emit ValuePushEvent(arr.length - 1);
    }

    function del(uint256 _index) external inBounds(_index) {
        delete arr[_index];

        emit IndexDeleteEvent(_index);
    }

    function pop() external inBounds(uint256(0)) {
        uint8 popped = arr[arr.length - 1];
        arr.pop();

        emit ValuePopEvent(popped);
    }

    function remove(uint256 _index) public inBounds(_index) {
        uint8[] memory _arr = arr;
        for (uint256 i = _index; i < _arr.length - 1; ++i) {
            _arr[i] = _arr[i + 1];
        }
        arr = _arr;
        arr.pop();

        emit IndexRemoveEvent(_index);
    }

    function replace(uint256 _index, uint8 _value) external inBounds(_index) {
        arr[_index] = _value;

        emit IndexReplaceEvent(_index, _value);
    }

    function test1() external {
        // Saves current array state on memory.
        uint8[] memory _arr = arr;

        // Checks first edge case when removing not extreme indexes.
        arr = [1, 2, 3, 4, 5];

        remove(2);

        assert(arr[0] == 1);
        assert(arr[1] == 2);
        assert(arr[2] == 4);
        assert(arr[3] == 5);

        emit Test1PassedEvent();

        // Rollback to previous array state stored in memory.
        arr = _arr;
    }

    function test2() external {
        // Saves current array state on memory.
        uint8[] memory _arr = arr;

        // Checks second edge case when removing first element on array.
        arr = [1, 2, 3, 4, 5];

        remove(0);

        assert(arr[0] == 2);
        assert(arr[1] == 3);
        assert(arr[2] == 4);
        assert(arr[3] == 5);

        emit Test2PassedEvent();

        // Rollback to previous array state stored in memory.
        arr = _arr;
    }

    function test3() external {
        // Saves current array state on memory.
        uint8[] memory _arr = arr;

        // Checks third edge case when removing last element on array.
        arr = [1, 2, 3, 4, 5];

        remove(4);

        assert(arr[0] == 1);
        assert(arr[1] == 2);
        assert(arr[2] == 3);
        assert(arr[3] == 4);

        emit Test3PassedEvent();

        // Rollback to previous array state stored in memory.
        arr = _arr;
    }

    function test4() external {
        // Saves current array state on memory.
        uint8[] memory _arr = arr;

        // Checks four edge case when trying to remove from an out of bounds index.
        arr = [1, 2, 3, 4, 5];

        (bool success, ) = address(this).call(abi.encodeWithSignature("remove(uint256)", uint256(5)));

        assert(!success);

        emit Test4PassedEvent();

        //Rollback to previous array state stored in memory.
        arr = _arr;
    }
}