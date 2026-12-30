import cocotb
from cocotb.clock import Clock
from cocotb.triggers import ClockCycles, FallingEdge

@cocotb.test()
async def test_project(dut):
    cocotb.start_soon(Clock(dut.clk, 10, unit="us").start())
    dut.ena.value = 1
    dut.ui_in.value = 0
    dut.uio_in.value = 0
    dut.rst_n.value = 0
    await ClockCycles(dut.clk, 5)
    await FallingEdge(dut.clk)
    dut.rst_n.value = 1

    # (operation, number, expected answer)
    for op, value, answer in [(0, 5, 5), (1, 3, 8), (2, 2, 6), (3, 3, 2)]:
        dut.ui_in.value = (op << 4) | value
        await FallingEdge(dut.clk)
        assert dut.uo_out.value == answer
