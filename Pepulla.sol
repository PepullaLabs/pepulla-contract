// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import {ERC20Burnable} from "@openzeppelin/contracts/token/ERC20/extensions/ERC20Burnable.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";

/**
 * @title Pepulla (PULA) - MAINNET FINAL v2
 * @notice Final production-ready contract for mainnet deployment.
 *         ALL ADDRESSES ARE NOW 100% CHECKSUM-COMPLIANT.
 */
contract Pepulla is ERC20, ERC20Burnable, Ownable {
    // --- MAINNET ADDRESSES - FINAL & CHECKSUMMED ---
    address private constant _PEPUNITY        = 0xd22D512C985c34002709F2709afC683Bd19dB1B0; // 35%
    address private constant _APP_DEVELOPMENT = 0xCa9c16DD8977B71AC98F7C91E6FA5ca5caCcc479; // 15%
    address private constant _MARKETING       = 0xf750c635f7e161e44A20a054a680df3637297e27; // 15% <<< CORRECTED
    address private constant _LIQUIDITY       = 0x509887Ba36238c802EeBFF7e7625Fb279e65cA2C; // 10%
    address private constant _TREASURY        = 0x611114130b71DD1659185D7917857E3DA8a54f2C; // 15%
    address private constant _AIRDROPS        = 0xc578FBAdE40Ba525c0D4711b5dCcF304f84BCA72; // 5%
    address private constant _TEAM            = 0xb26b29b9A9c27d0bdec6Dd735d8c9eb500288B34; // 5%

    // 88,000,000,000 * 10^18
    uint256 public constant INITIAL_SUPPLY = 88_000_000_000 * 10**18;

    constructor() ERC20("Pepulla", "PULA") Ownable(msg.sender) {
        uint256 pepunity  = (INITIAL_SUPPLY * 35) / 100;
        uint256 app       = (INITIAL_SUPPLY * 15) / 100;
        uint256 marketing = (INITIAL_SUPPLY * 15) / 100;
        uint256 liquidity = (INITIAL_SUPPLY * 10) / 100;
        uint256 treasury  = (INITIAL_SUPPLY * 15) / 100;
        uint256 airdrops  = (INITIAL_SUPPLY * 5)  / 100;
        uint256 team      = (INITIAL_SUPPLY * 5)  / 100;

        unchecked {
            uint256 sum = pepunity + app + marketing + liquidity + treasury + airdrops + team;
            require(sum == INITIAL_SUPPLY, "AllocationSumMismatch");
        }

        _mint(_PEPUNITY,        pepunity);
        _mint(_APP_DEVELOPMENT, app);
        _mint(_MARKETING,       marketing);
        _mint(_LIQUIDITY,       liquidity);
        _mint(_TREASURY,        treasury);
        _mint(_AIRDROPS,        airdrops);
        _mint(_TEAM,            team);
    }

    function decimals() public pure override returns (uint8) {
        return 18;
    }

    event TokensRescued(address indexed token, address indexed to, uint256 amount);

    function rescueTokens(address token, address to, uint256 amount) external onlyOwner {
        require(token != address(this), "NoSelf");
        require(to != address(0), "ZeroTo");
        (bool ok, bytes memory data) = token.call(
            abi.encodeWithSignature("transfer(address,uint256)", to, amount)
        );
        require(ok && (data.length == 0 || abi.decode(data, (bool))), "TransferFail");
        emit TokensRescued(token, to, amount);
    }
}