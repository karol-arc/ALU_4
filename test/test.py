import cocotb
from cocotb.clock import Clock
from cocotb.triggers import ClockCycles


@cocotb.test()
async def test_project(dut):
    dut._log.info("Iniciando pruebas de tt_um_ALU")

    # Configura el reloj (40 ns = 25 MHz)
    clock = Clock(dut.clk, 40, unit="ns")
    cocotb.start_soon(clock.start())

    # Reset inicial
    dut.ena.value = 1
    dut.ui_in.value = 0
    dut.uio_in.value = 0
    dut.rst_n.value = 0
    await ClockCycles(dut.clk, 5)
    dut.rst_n.value = 1
    await ClockCycles(dut.clk, 2)

    # Función auxiliar: A en ui_in[3:0], B en ui_in[7:4], CTRL en uio_in[2:0]
    async def check_op(a, b, ctrl, expected, name):
        dut.ui_in.value = ((b & 0xF) << 4) | (a & 0xF)
        dut.uio_in.value = ctrl & 0x7
        await ClockCycles(dut.clk, 2)
        actual = int(dut.uo_out.value) & 0xF
        dut._log.info(f"{name}: A={a}, B={b}, CTRL={ctrl:03b} -> esperado={expected}, obtenido={actual}")
        assert actual == expected, f"Error en {name}: se esperaba {expected}, se obtuvo {actual}"

    # Prueba cada operación de la ALU
    await check_op(0b1100, 0b1010, 0b000, 0b1000, "AND")            # 12 & 10 = 8
    await check_op(0b1100, 0b1010, 0b001, 0b1110, "OR")             # 12 | 10 = 14
    await check_op(5,      3,      0b010, 8,      "SUMA")           # 5 + 3 = 8
    await check_op(9,      4,      0b100, 5,      "RESTA")          # 9 - 4 = 5
    await check_op(3,      4,      0b011, 12,     "MULTIPLICACION") # 3 * 4 = 12
    await check_op(0b1100, 0b1010, 0b101, 0b0110, "XOR")            # 12 ^ 10 = 6

    dut._log.info("Todas las pruebas de la ALU pasaron correctamente")
