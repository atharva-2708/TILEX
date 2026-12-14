import random
import cocotb
from cocotb.clock import Clock
from cocotb.triggers import RisingEdge, FallingEdge, Timer

INT8_WIDTH = 8
INT32_WIDTH = 32

RANDOM_TESTS=100
RANDOM_SEED=20261213

def encode_signed(value, width):
    return value & ((1 << width) - 1)

def read_signed(signal, width):
    value = int(signal.value)
    if value & (1 << (width - 1)):
        value -= (1 << width)
    return value

def matmul_reference(A,B):
    C=[[0,0],[0,0]]
    for i in range(2):
        for j in range(2):
            for k in range(2):
                C[i][j] += A[i][k] * B[k][j]
    return C

async def reset_dut(dut):
    await FallingEdge(dut.clk)
    dut.rst.value = 1
    dut.en.value = 1
    dut.a_row0.value = 0
    dut.a_row1.value = 0
    dut.b_col0.value = 0
    dut.b_col1.value = 0

    await RisingEdge(dut.clk)
    await Timer(1, unit="ns")


async def run_matmul(dut, A, B):
    await reset_dut(dut)

    await FallingEdge(dut.clk)
    dut.rst.value = 0
    dut.en.value = 1
    dut.a_row0.value = encode_signed(A[0][0], INT8_WIDTH)
    dut.a_row1.value = encode_signed(A[1][0], INT8_WIDTH)
    dut.b_col0.value = encode_signed(B[0][0], INT8_WIDTH)
    dut.b_col1.value = encode_signed(B[0][1], INT8_WIDTH)
    await RisingEdge(dut.clk)

    await FallingEdge(dut.clk)
    dut.a_row0.value = encode_signed(A[0][1], INT8_WIDTH)
    dut.a_row1.value = encode_signed(A[1][1], INT8_WIDTH)
    dut.b_col0.value = encode_signed(B[1][0], INT8_WIDTH)
    dut.b_col1.value = encode_signed(B[1][1], INT8_WIDTH)
    await RisingEdge(dut.clk)

    await FallingEdge(dut.clk)
    dut.a_row0.value = 0
    dut.a_row1.value = 0
    dut.b_col0.value = 0
    dut.b_col1.value = 0
    await RisingEdge(dut.clk)

    await FallingEdge(dut.clk)
    dut.a_row0.value = 0
    dut.a_row1.value = 0
    dut.b_col0.value = 0
    dut.b_col1.value = 0
    await RisingEdge(dut.clk)

    await Timer(1, unit="ns")

    return [
        [read_signed(dut.c00, INT32_WIDTH), read_signed(dut.c01, INT32_WIDTH)],
        [read_signed(dut.c10, INT32_WIDTH), read_signed(dut.c11, INT32_WIDTH)],
    ]

@cocotb.test()
async def test_systolic_array_2x2(dut):
    cocotb.start_soon(Clock(dut.clk, 10, unit="ns").start())

    directed_tests = [
        ([[1, 2], [3, 4]], [[5, 6], [7, 8]]),
        ([[-2, 3], [4, -5]], [[6, -7], [8, 9]]),
        ([[-128, -128], [-128, -128]], [[-128, -128], [-128, -128]]),
        ([[-128, -128], [-128, -128]], [[127, 127], [127, 127]]),
        ([[0, 0], [0, 0]], [[12, -34], [56, -78]]),
        ([[127, 127], [-128, -128]], [[127, -128], [-128, 127]]),
    ]

    for idx, (A, B) in enumerate(directed_tests, start=1):
        expected = matmul_reference(A, B)
        actual = await run_matmul(dut, A, B)
        assert actual == expected, (
            f"Directed test {idx} FAILED! A={A}, B={B}, Expected={expected}, Actual={actual}"
        )
        cocotb.log.info(f"PASS: Directed test {idx} -> {actual}")

    rng = random.Random(RANDOM_SEED)
    for idx in range(1, RANDOM_TESTS + 1):
        A = [[rng.randint(-128, 127) for _ in range(2)] for _ in range(2)]
        B = [[rng.randint(-128, 127) for _ in range(2)] for _ in range(2)]
        expected = matmul_reference(A, B)
        actual = await run_matmul(dut, A, B)
        assert actual == expected, (
            f"Random test {idx} FAILED! A={A}, B={B}, Expected={expected}, Actual={actual}"
        )
        if idx % 10 == 0:
            cocotb.log.info(f"Random tests passed: {idx}/{RANDOM_TESTS}")

    cocotb.log.info(f"ALL {len(directed_tests) + RANDOM_TESTS} TESTS PASSED!")


