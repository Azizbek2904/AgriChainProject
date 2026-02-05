// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "remix_tests.sol";
import "../contracts/FarmRegistry.sol";

contract FarmRegistryTest {
    FarmRegistry farmRegistry;

    function beforeAll() public {
        farmRegistry = new FarmRegistry();
    }

    function testRegisterFarm() public {
        farmRegistry.registerFarm("Yashil Vodiy", "Samarqand", true);
        Assert.equal(farmRegistry.farmCount(), 1, "Fermalar soni 1 ta bo'lishi kerak");
    }

    function testGetFarm() public {
        // Struct-ni to'liqligicha bitta o'zgaruvchiga olamiz
        FarmRegistry.Farm memory f = farmRegistry.getFarm(1);
        
        Assert.equal(f.id, 1, "ID 1 bo'lishi kerak");
        Assert.equal(f.name, "Yashil Vodiy", "Nomi mos kelmadi");
        Assert.equal(f.isOrganic, true, "Sertifikat holati xato");
    }
}