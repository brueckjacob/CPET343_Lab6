-------------------------------------------------------------------------------
-- Top level module for memory calculator
-------------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;
use work.components.all;

entity top is
  port (
    clk         : in  std_logic;
    reset       : in  std_logic;
    sw          : in  std_logic_vector(7 downto 0);  -- Input switches for values
    op_sw       : in  std_logic_vector(1 downto 0);  -- Operation switches
    execute_btn : in  std_logic;                      -- Execute button (raw)
    mr_btn      : in  std_logic;                      -- Memory recall button (raw)
    ms_btn      : in  std_logic;                      -- Memory store button (raw)
    state_led   : out std_logic;                      -- State indicator LED
    seg_ones    : out std_logic_vector(6 downto 0);  -- Ones digit display
    seg_tens    : out std_logic_vector(6 downto 0);  -- Tens digit display
    seg_hunds   : out std_logic_vector(6 downto 0)   -- Hundreds digit display
  );
end entity top;

architecture structural of top is

  -- Internal signals
  signal sw_syn         : std_logic_vector(7 downto 0);
  signal op_sw_syn      : std_logic_vector(1 downto 0);
  signal execute_sync   : std_logic;
  signal mr_sync        : std_logic;
  signal ms_sync        : std_logic;
  signal display_val    : std_logic_vector(11 downto 0);
  signal ones_bcd       : std_logic_vector(3 downto 0);
  signal tens_bcd       : std_logic_vector(3 downto 0);
  signal hundreds_bcd   : std_logic_vector(3 downto 0);

begin

  -- Synchronize value switch inputs
  sw_synchronizer : synchronizer_8bit
    generic map (
      bits => 8
    )
    port map (
      clk      => clk,
      reset    => reset,
      async_in => sw,
      sync_out => sw_syn
    );

  -- Synchronize operation switch inputs
  op_synchronizer : synchronizer_8bit
    generic map (
      bits => 2
    )
    port map (
      clk      => clk,
      reset    => reset,
      async_in => op_sw,
      sync_out => op_sw_syn
    );

  -- Synchronize execute button
  execute_synchronizer : rising_edge_synchronizer
    port map (
      clk   => clk,
      reset => reset,
      input => execute_btn,
      edge  => execute_sync
    );

  -- Synchronize memory recall button
  mr_synchronizer : rising_edge_synchronizer
    port map (
      clk   => clk,
      reset => reset,
      input => mr_btn,
      edge  => mr_sync
    );

  -- Synchronize memory store button
  ms_synchronizer : rising_edge_synchronizer
    port map (
      clk   => clk,
      reset => reset,
      input => ms_btn,
      edge  => ms_sync
    );

  -- Calculator module
  calc_inst : calculator
    port map (
      sw_syn      => sw_syn,
      op_sw_syn   => op_sw_syn,
      clk         => clk,
      reset       => reset,
      execute_btn => execute_sync,
      mr_btn      => mr_sync,
      ms_btn      => ms_sync,
      display_val => display_val,
      state_led   => state_led
    );

  -- Binary to BCD converter
  bcd_converter : bin_to_bcd
    port map (
      bin_in       => display_val,
      ones_bcd     => ones_bcd,
      tens_bcd     => tens_bcd,
      hundreds_bcd => hundreds_bcd
    );

  -- Seven segment display for ones digit
  seg_ones_inst : seven_seg
    port map (
      clk           => clk,
      reset         => reset,
      bcd           => ones_bcd,
      seven_seg_out => seg_ones
    );

  -- Seven segment display for tens digit
  seg_tens_inst : seven_seg
    port map (
      clk           => clk,
      reset         => reset,
      bcd           => tens_bcd,
      seven_seg_out => seg_tens
    );

  -- Seven segment display for hundreds digit
  seg_hunds_inst : seven_seg
    port map (
      clk           => clk,
      reset         => reset,
      bcd           => hundreds_bcd,
      seven_seg_out => seg_hunds
    );

end architecture structural;
