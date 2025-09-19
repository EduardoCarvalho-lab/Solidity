// SPDX-License-Identifier: MIT
// Compatible with OpenZeppelin Contracts ^5.0.0
pragma solidity ^0.8.20;

contract RefriToken {
    // identificador da latinha
    uint latinha = 4321;

    // dono inicial da latinha é quem cria o contrato
    address public dono = msg.sender;

    function comprar() public payable {
        // tem que receber 0.02 ether ou 20000000 Gwei
        require(msg.value == 0.02 ether);

        // enviar saldo ao dono
        payable(dono).transfer(address(this).balance);

        // registrar novo dono, ou seja, quem está comprando
        dono = msg.sender;
    }
}