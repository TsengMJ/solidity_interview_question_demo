// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "forge-std/Test.sol";
import "../src/ConstImmutableDemo.sol";

contract ConstImmutableDemoTest is Test {
    function test_deploy_gas() public {
        // 1) const: 沒 constructor 參數（部署通常最便宜）
        uint256 g0 = gasleft();
        ConstDemo c = new ConstDemo();
        uint256 gasConstDeploy = g0 - gasleft();

        // 2) immutable: constructor 寫入 immutables（部署較貴）
        uint256 g1 = gasleft();
        ImmutableDemo i = new ImmutableDemo(3000, address(0xBEEF));
        uint256 gasImmutableDeploy = g1 - gasleft();

        // 3) storage: constructor SSTORE（部署也貴，且取值更貴）
        uint256 g2 = gasleft();
        StorageDemo s = new StorageDemo(3000, address(0xBEEF));
        uint256 gasStorageDeploy = g2 - gasleft();

        console2.log("deploy gas (approx in test env)");
        console2.log("  const     :", gasConstDeploy);
        console2.log("  immutable :", gasImmutableDeploy);
        console2.log("  storage   :", gasStorageDeploy);

        // 防止 unused warnings
        assertTrue(address(c) != address(0));
        assertTrue(address(i) != address(0));
        assertTrue(address(s) != address(0));
    }

    function test_runtime_read_gas_fee() public {
        ConstDemo c = new ConstDemo();
        ImmutableDemo i = new ImmutableDemo(3000, address(0xBEEF));
        StorageDemo s = new StorageDemo(3000, address(0xBEEF));

        // 讓測量更穩：多跑幾次取平均（這裡取總量即可）
        uint256 N = 200;

        uint256 gc0 = gasleft();
        for (uint256 k = 0; k < N; k++) {
            c.readFee();
        }
        uint256 gasConstRead = gc0 - gasleft();

        uint256 gi0 = gasleft();
        for (uint256 k = 0; k < N; k++) {
            i.readFee();
        }
        uint256 gasImmutableRead = gi0 - gasleft();

        uint256 gs0 = gasleft();
        for (uint256 k = 0; k < N; k++) {
            s.readFee();
        }
        uint256 gasStorageRead = gs0 - gasleft();

        console2.log("runtime readFee gas (total for N calls)");
        console2.log("  N         :", N);
        console2.log("  const     :", gasConstRead);
        console2.log("  immutable :", gasImmutableRead);
        console2.log("  storage   :", gasStorageRead);

        // 正確性檢查
        assertEq(c.readFee(), 3000);
        assertEq(i.readFee(), 3000);
        assertEq(s.readFee(), 3000);
    }
}
