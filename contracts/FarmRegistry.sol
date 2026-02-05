// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

/**
 * @title FarmRegistry
 * @dev B.P3 talabiga ko'ra qishloq xo'jaligi fermalari uchun blokcheyn registri.
 */
contract FarmRegistry {
    
    struct Farm {
        uint256 id;
        string name;
        string location;
        bool isOrganic;
        bool isActive;
    }

    mapping(uint256 => Farm) public farms;
    uint256 public farmCount;

    event FarmRegistered(uint256 indexed farmId, string name);
    event CertificationUpdated(uint256 indexed farmId, bool isOrganic);

    // B.P3: Yangi fermani ro'yxatga olish funksiyasi
    function registerFarm(string memory _name, string memory _location, bool _isOrganic) public {
        farmCount++;
        farms[farmCount] = Farm(farmCount, _name, _location, _isOrganic, true);
        emit FarmRegistered(farmCount, _name);
    }

    // B.P3: Organik statusni yangilash funksiyasi
    function updateCertification(uint256 _farmId, bool _isOrganic) public {
        require(_farmId > 0 && _farmId <= farmCount, "Ferma topilmadi");
        farms[_farmId].isOrganic = _isOrganic;
        emit CertificationUpdated(_farmId, _isOrganic);
    }

    // B.P3: Fermani deaktivatsiya qilish
    function deactivateFarm(uint256 _farmId) public {
        require(_farmId > 0 && _farmId <= farmCount, "Bunday ferma yo'q");
        farms[_farmId].isActive = false;
    }

    // B.P3: Ma'lumotlarni qaytarish
    function getFarm(uint256 _farmId) public view returns (Farm memory) {
        require(_farmId > 0 && _farmId <= farmCount, "Ferma ruyxatda mavjud emas");
        return farms[_farmId];
    }

    function getFarmCount() public view returns (uint256) {
        return farmCount;
    }
}