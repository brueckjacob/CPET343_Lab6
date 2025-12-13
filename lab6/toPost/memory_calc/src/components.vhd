-------------------------------------------------------------------------------
-- Component declarations for memory calculator project
-------------------------------------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

package components is

  -- ALU component
  component alu is
    port (
      clk           : in  std_logic;
      reset         : in  std_logic;
      a             : in  std_logic_vector(7 downto 0); 
      b             : in  std_logic_vector(7 downto 0);
      op            : in  std_logic_vector(1 downto 0);
      result        : out std_logic_vector(7 downto 0)
    );  
  end component;

  -- Memory component
  component memory is
    port(
      clk   : in std_logic;
      addr  : in std_logic_vector(1 downto 0);
      we    : in std_logic;
      din   : in std_logic_vector(7 downto 0);
      dout  : out std_logic_vector(7 downto 0)
    );
  end component;

  -- Calculator component
  component calculator is
    port (
      sw_syn      : in  std_logic_vector(7 downto 0);
      op_sw_syn   : in  std_logic_vector(1 downto 0);
      clk         : in  std_logic;
      reset       : in  std_logic;
      execute_btn : in  std_logic;
      mr_btn      : in  std_logic;
      ms_btn      : in  std_logic;
      display_val : out std_logic_vector(11 downto 0);
      state_led   : out std_logic
    );
  end component;

  -- Binary to BCD converter component
  component bin_to_bcd is
    port(
      bin_in       : in  std_logic_vector(11 downto 0);
      ones_bcd     : out std_logic_vector(3 downto 0);
      tens_bcd     : out std_logic_vector(3 downto 0);
      hundreds_bcd : out std_logic_vector(3 downto 0)
    );
  end component;

  -- Seven segment display component
  component seven_seg is
    port (
      clk           : in std_logic;
      reset         : in std_logic;
      bcd           : in std_logic_vector(3 downto 0);
      seven_seg_out : out std_logic_vector(6 downto 0)
    );
  end component;

  -- Rising edge synchronizer component
  component rising_edge_synchronizer is 
    port (
      clk   : in std_logic;
      reset : in std_logic;
      input : in std_logic;
      edge  : out std_logic
    );
  end component;

  -- 8-bit synchronizer component
  component synchronizer_8bit is
    generic (
      bits : integer := 8
    );
    port (
      clk      : in  std_logic;
      reset    : in  std_logic;
      async_in : in  std_logic_vector(bits-1 downto 0);
      sync_out : out std_logic_vector(bits-1 downto 0)
    );
  end component;

end package components;
