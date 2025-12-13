library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity memory is
  port(
    clk   : in std_logic;
    addr  : in std_logic_vector(1 downto 0);
    we    : in std_logic;   -- Write enable
    din   : in std_logic_vector(7 downto 0);    -- Value to save
    dout  : out std_logic_vector(7 downto 0)    -- Loaded save value
  );
end memory;

architecture arch of memory is

  type ram_t is array(0 to 3) of std_logic_vector(7 downto 0);
  signal ram : ram_t := (others => (others => '0'));
  
begin
  process(clk)
  begin
    if rising_edge(clk) then
      if we = '1' then
        ram(to_integer(unsigned(addr))) <= din;
      end if;
      dout <= ram(to_integer(unsigned(addr)));
    end if;
  end process;
end arch;