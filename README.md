Task 01: Specify Logic

VLSI Design Internship – Swynex Technologies

1. Project Objective

In this task, I specified the logic of a simulated digital controller using a truth table and a Boolean expression, then verified the logic through Verilog RTL simulation.

The supplied practice dataset contains all 16 possible combinations of four binary inputs: Reset, Enable, Input_A and Input_B.

The objective was to analyse the supplied data, derive the required Boolean expression, implement the logic in Verilog HDL, and validate the results.

2. Tools Used

Microsoft Excel: Truth table preparation, dataset analysis and input validation.

Xilinx Vivado 2018.2: Verilog RTL design and behavioural simulation.

Visual Studio Code: README preparation and project documentation.

3. Inputs and Output

The controller consists of four input signals and one output signal.

Signal

Description

Reset

Active-HIGH reset input

Enable

Enables normal operation

Input_A

First logic input

Input_B

Second logic input

Output_Y

Result of the specified logic

All four inputs are expected to be binary values (0 or 1).

4. Boolean Expression

From the supplied practice dataset, the following Boolean expression was derived:

Y = NOT(Reset) AND Enable AND Input_A AND Input_B

In standard Boolean notation:

Y = R̅ · E · A · B

Where:

R = Reset

E = Enable

A = Input_A

B = Input_B

Y = Output_Y

The output becomes HIGH only when Reset = 0, Enable = 1, Input_A = 1 and Input_B = 1.

For every other input combination, the output remains LOW.

5. Dataset Analysis and Logic Derivation

The supplied practice dataset contains 16 records, covering every possible combination of the four binary inputs.

After analysing the expected_output column, I identified that the output is HIGH for only one combination:

Reset = 0

Enable = 1

Input_A = 1

Input_B = 1

All the remaining 15 combinations have an expected output of 0.

Based on this observation, the Boolean expression was derived as:

Y = R̅ · E · A · B

The derived expression was evaluated against all 16 supplied records and matched every expected output.

Clock and Reset Assumptions

Reset is active HIGH.

When Reset = 1, the output is forced LOW.

When Reset = 0, the logic operates normally.

The supplied dataset does not specify a clock input or clock frequency.

Therefore, the design is treated as purely combinational.

Synchronous and asynchronous reset timing are not defined in this specification.

6. RTL Implementation

The derived Boolean expression was implemented using Verilog HDL in Xilinx Vivado 2018.2.

A continuous assignment was used to describe the combinational logic.

Verilog RTL Code

module logic_controller (
    input reset,
    input enable,
    input input_a,
    input input_b,
    output output_y
);

assign output_y = (~reset) & enable & input_a & input_b;

endmodule

The RTL implementation directly represents the derived Boolean expression.

7. Functional Verification

A Verilog testbench was developed to verify the functionality of the logic controller.

The testbench applied all 16 possible input combinations and compared the observed output against the expected output.

Each combination was checked individually to identify any mismatch.

Simulation Results

Parameter

Result

Total combinations tested

16

Passed

16

Failed

0

Verification status

SUCCESSFUL

The simulation results confirmed that the RTL implementation produces the expected output for all 16 input combinations.

8. Input Validation

In addition to functional verification, three input validation scenarios were performed using Microsoft Excel.

These checks were used to identify missing and invalid input values.

Test ID

Description

Expected Result

Observed Result

V01

Valid binary inputs

Accept input

VALID

V02

Missing input value

Detect missing input

MISSING INPUT

V03

Non-binary input value (2)

Reject invalid input

INVALID INPUT

The validation was implemented using Excel formulas to:

Detect blank input cells.

Check whether the number of required inputs is present.

Verify that all input values belong to the permitted binary range (0 and 1).

Identify invalid input combinations.

The additional validation examples were synthetic and were kept separate from the original 16 practice records.

Note: Missing-input and invalid-input validation was performed in Excel and is not part of the Verilog RTL hardware implementation.

9. Project Workflow

The following workflow was followed to complete the assignment:

Opened the supplied practice-data.csv and data-dictionary.csv files.

Preserved the original input files without modifying them.

Analysed the 16 input combinations and their expected outputs.

Derived the Boolean expression from the supplied practice data.

Prepared the truth table using Microsoft Excel.

Implemented the derived Boolean expression using Verilog HDL.

Developed a Verilog testbench in Xilinx Vivado 2018.2.

Simulated all 16 input combinations and verified the outputs.

Performed missing-input and invalid-input validation using Excel.

Recorded the validation results and captured supporting screenshots.

Prepared the README and organised the final submission files.

10. Reproducibility

The project files are organised to allow another person to reproduce the work.

The following steps can be followed:

Open the original practice dataset files in Microsoft Excel.

Review the input fields and their definitions using the data dictionary.

Generate or inspect the truth table and verify the Boolean expression.

Open the Verilog RTL and testbench files in Xilinx Vivado 2018.2.

Run behavioural simulation using the supplied testbench.

Compare the observed outputs with the expected truth table values.

Open the validation workbook to reproduce the missing-input and invalid-input checks.

Refer to the Evidence folder for screenshots of the results.

The original practice input files and the generated output files are maintained separately to preserve the original-to-output workflow.

11. Limitations

This is a simulated practice project and not a real client implementation.

The design implements combinational logic only.

No clocked or sequential logic is included.

Missing-input and invalid-input checks were performed in Excel, not in the Verilog RTL.

No FPGA hardware testing was performed.

No synthesis-to-layout or physical implementation was performed.

The design behaviour is based on the supplied fictional practice dataset and documented assumptions.

12. Conclusion

In this task, I specified the logic of a simulated digital controller using a truth table and a Boolean expression.

The derived logic was implemented using Verilog HDL and functionally verified through behavioural simulation in Xilinx Vivado 2018.2.

All 16 possible input combinations produced the expected outputs, resulting in 16 successful test cases and zero failures.

I also performed basic input validation using Microsoft Excel to identify missing and invalid input values.

Through this project, I gained practical experience in digital logic specification, Boolean expression derivation, truth table preparation, Verilog RTL coding, functional simulation, input validation and technical documentation.

The project successfully demonstrates the specification and functional verification of a simple combinational digital controller.