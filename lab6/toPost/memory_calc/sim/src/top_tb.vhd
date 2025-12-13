-------------------------------------------------------------------------------
-- Testbench for top level memory calculator
-------------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity top_tb is
end entity top_tb;

architecture testbench of top_tb is

  -- Component declaration
  component top is
    port (
      clk         : in  std_logic;
      reset       : in  std_logic;
      sw          : in  std_logic_vector(7 downto 0);
      op_sw       : in  std_logic_vector(1 downto 0);
      execute_btn : in  std_logic;
      mr_btn      : in  std_logic;
      ms_btn      : in  std_logic;
      state_led   : out std_logic;
      seg_ones    : out std_logic_vector(6 downto 0);
      seg_tens    : out std_logic_vector(6 downto 0);
      seg_hunds   : out std_logic_vector(6 downto 0)
    );
  end component;

  -- Clock period
  constant CLK_PERIOD : time := 10 ns;

  -- Testbench signals
  signal clk         : std_logic := '0';
  signal reset       : std_logic := '0';
  signal sw          : std_logic_vector(7 downto 0) := (others => '0');
  signal op_sw       : std_logic_vector(1 downto 0) := (others => '0');
  signal execute_btn : std_logic := '0';
  signal mr_btn      : std_logic := '0';
  signal ms_btn      : std_logic := '0';
  signal state_led   : std_logic;
  signal seg_ones    : std_logic_vector(6 downto 0);
  signal seg_tens    : std_logic_vector(6 downto 0);
  signal seg_hunds   : std_logic_vector(6 downto 0);

  -- Test control
  signal sim_done    : boolean := false;

begin

  -- Instantiate DUT (Device Under Test)
  dut : top
    port map (
      clk         => clk,
      reset       => reset,
      sw          => sw,
      op_sw       => op_sw,
      execute_btn => execute_btn,
      mr_btn      => mr_btn,
      ms_btn      => ms_btn,
      state_led   => state_led,
      seg_ones    => seg_ones,
      seg_tens    => seg_tens,
      seg_hunds   => seg_hunds
    );

  -- Clock generation
  clk_process : process
  begin
    while not sim_done loop
      clk <= '0';
      wait for CLK_PERIOD / 2;
      clk <= '1';
      wait for CLK_PERIOD / 2;
    end loop;
    wait;
  end process;

  -- Stimulus process
  stimulus : process
  begin
    -- Initial reset
    report "Starting testbench...";
    reset <= '1';
    wait for CLK_PERIOD * 5;
    reset <= '0';
    wait for CLK_PERIOD * 5;
    
    report "Test 1: Add 10 to accumulator (0 + 10 = 10)";
    op_sw <= "00";  -- add operation
    sw <= "00001010";  -- value=10
    wait for CLK_PERIOD * 5;
    execute_btn <= '1';
    wait for CLK_PERIOD * 2;
    execute_btn <= '0';
    wait for CLK_PERIOD * 10;
    
    report "Test 2: Add 5 to accumulator (10 + 5 = 15)";
    op_sw <= "00";  -- add operation
    sw <= "00000101";  -- value=5
    wait for CLK_PERIOD * 5;
    execute_btn <= '1';
    wait for CLK_PERIOD * 2;
    execute_btn <= '0';
    wait for CLK_PERIOD * 10;
    
    report "Test 3: Subtract 3 from accumulator (15 - 3 = 12)";
    op_sw <= "01";  -- subtract operation
    sw <= "00000011";  -- value=3
    wait for CLK_PERIOD * 5;
    execute_btn <= '1';
    wait for CLK_PERIOD * 2;
    execute_btn <= '0';
    wait for CLK_PERIOD * 10;
    
    report "Test 4: Multiply accumulator by 2 (12 * 2 = 24)";
    op_sw <= "10";  -- multiply operation
    sw <= "00000010";  -- value=2
    wait for CLK_PERIOD * 5;
    execute_btn <= '1';
    wait for CLK_PERIOD * 2;
    execute_btn <= '0';
    wait for CLK_PERIOD * 10;
    
    report "Test 5: Divide accumulator by 4 (24 / 4 = 6)";
    op_sw <= "11";  -- divide operation
    sw <= "00000100";  -- value=4
    wait for CLK_PERIOD * 5;
    execute_btn <= '1';
    wait for CLK_PERIOD * 2;
    execute_btn <= '0';
    wait for CLK_PERIOD * 10;
    
    report "Test 6: Save accumulator to memory address 0";
    sw <= "00000000";  -- addr=00
    wait for CLK_PERIOD * 5;
    ms_btn <= '1';
    wait for CLK_PERIOD * 2;
    ms_btn <= '0';
    wait for CLK_PERIOD * 10;
    
    report "Test 7: Add 10 to accumulator (6 + 10 = 16)";
    op_sw <= "00";  -- add operation
    sw <= "00001010";  -- value=10
    wait for CLK_PERIOD * 5;
    execute_btn <= '1';
    wait for CLK_PERIOD * 2;
    execute_btn <= '0';
    wait for CLK_PERIOD * 10;
    
    report "Test 8: Save accumulator to memory address 1";
    sw <= "00000001";  -- addr=01
    wait for CLK_PERIOD * 5;
    ms_btn <= '1';
    wait for CLK_PERIOD * 2;
    ms_btn <= '0';
    wait for CLK_PERIOD * 10;
    
    report "Test 9: Switch to recall state";
    mr_btn <= '1';
    wait for CLK_PERIOD * 2;
    mr_btn <= '0';
    wait for CLK_PERIOD * 10;
    
    report "Test 10: Recall from memory address 0 (should be 6)";
    sw <= "00000000";  -- addr=00
    wait for CLK_PERIOD * 10;
    mr_btn <= '1';
    wait for CLK_PERIOD * 2;
    mr_btn <= '0';
    wait for CLK_PERIOD * 10;
    
    report "Test 11: Recall from memory address 1 (should be 16)";
    sw <= "00000001";  -- addr=01
    wait for CLK_PERIOD * 10;
    mr_btn <= '1';
    wait for CLK_PERIOD * 2;
    mr_btn <= '0';
    wait for CLK_PERIOD * 10;
    
    report "Test 12: Return to calculator state";
    execute_btn <= '1';
    wait for CLK_PERIOD * 2;
    execute_btn <= '0';
    wait for CLK_PERIOD * 10;
    
    report "Test 13: Reset system";
    reset <= '1';
    wait for CLK_PERIOD * 5;
    reset <= '0';
    wait for CLK_PERIOD * 10;
    
    report "Testbench complete!";
    sim_done <= true;
    wait;
  end process;

end architecture testbench;
