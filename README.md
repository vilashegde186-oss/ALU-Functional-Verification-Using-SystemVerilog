ALU Verification using SystemVerilog

Project Overview

This project demonstrates the verification of an 8-bit Arithmetic Logic Unit (ALU) using a layered SystemVerilog testbench architecture. The verification environment follows a modular approach with Generator, Driver, Monitor, Reference Model, Scoreboard, and Environment components communicating through mailboxes.This project also demonstrate functional coverage.

The objective of this project is to verify the correctness of ALU operations using constrained-random stimulus and self-checking verification.

Features:

- 8-bit ALU Design
- Supports four ALU operations:
  - Addition
  - Subtraction
  - Bitwise AND
  - Bitwise XOR
- Layered SystemVerilog Verification Environment
- Constrained Random Transaction Generation
- Mailbox-based Communication
- Self-checking Scoreboard
- Reference Model for Expected Output Generation
- Monitor for DUT Output Collection
- Functional Verification of 20 Random Transactions
- 100% Pass Results it can be checked using coverage

ALU Operations

Operations:

00: Addition 
01: Subtraction 
10: Bitwise AND 
11: Bitwise XOR 

Project Directory:

design.sv
interface.sv
transaction.sv
generator.sv
driver.sv
monitor.sv
reference_model.sv
scoreboard.sv
environment.sv
alu_pkg.sv
coverage.sv
testbench.sv
README.md

Verification Components:

Transaction:
- Contains randomized ALU inputs
- Defines ALU operation type
- Includes print method for debugging

Generator:
- Generates 20 constrained-random transactions
- Sends transactions to Driver using mailbox

Driver:
- Receives transactions
- Drives DUT inputs through virtual interface
- Performs DUT reset

Monitor:
- Samples DUT inputs and outputs
- Sends observed transactions to Reference Model and Scoreboard

Reference Model:
- Computes expected ALU output
- Sends expected results to Scoreboard

Scoreboard:
- Compares expected and actual outputs
- Reports PASS or FAIL
- Displays final verification summary

Environment:
- Instantiates all verification components
- Connects mailboxes
- Starts and controls simulation

Coverage:
- Run the simulation
- Generate the coverage report
- Analyze coverage percentage


 Simulation Flow
- Reset DUT
- Generate random ALU transactions
- Drive transactions to DUT
- Monitor DUT outputs
- Generate expected outputs
- Compare expected vs actual results
- Display verification summary
- Analysing the function coverage


Sample Simulation Output:
Total transaction : 20
Passed transaction: 20
Failed transaction: 0

Learning Outcomes:
- Layered Verification Architecture
- Virtual Interfaces
- Mailboxes
- Constrained Random Verification
- Object-Oriented Programming in SystemVerilog
- Self-Checking Testbench
- Reference Model Development
- Scoreboard Design
- Debugging using Vivado XSim


Future Enhancements:
- Assertions (SVA)
- Coverage-driven Verification
- UVM-based Verification Environment
- Parameterized ALU Width
- Additional ALU Operations
- Regression Testing
