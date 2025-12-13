library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;


entity calculator is
  port (
    sw_syn      : in  std_logic_vector(7 downto 0); -- value switch bus (synchronized)
    op_sw_syn   : in  std_logic_vector(1 downto 0); -- operation switch bus (synchronized)
    clk         : in  std_logic;
    reset       : in  std_logic;
    execute_btn : in  std_logic;
    mr_btn      : in  std_logic;
    ms_btn      : in  std_logic;
    display_val : out std_logic_vector(11 downto 0);
    state_led   : out std_logic
  );
end entity calculator;

architecture beh of calculator is

  -- Memory component declaration
  component memory is
    port(
      clk   : in std_logic;
      addr  : in std_logic_vector(1 downto 0);
      we    : in std_logic;
      din   : in std_logic_vector(7 downto 0);
      dout  : out std_logic_vector(7 downto 0)
    );
  end component;

  -- ALU component declaration
  component alu is
    port(
      clk    : in  std_logic;
      reset  : in  std_logic;
      a      : in  std_logic_vector(7 downto 0);
      b      : in  std_logic_vector(7 downto 0);
      op     : in  std_logic_vector(1 downto 0);
      result : out std_logic_vector(7 downto 0)
    );
  end component;

  type state_type is (calculator, recall);
  signal current_state, next_state : state_type;
  signal stored_value : std_logic_vector(7 downto 0);  -- register to hold first number
  
  -- Memory interface signals
  signal mem_addr : std_logic_vector(1 downto 0);
  signal mem_we   : std_logic;
  signal mem_din  : std_logic_vector(7 downto 0);
  signal mem_dout : std_logic_vector(7 downto 0);
  
  -- ALU interface signals
  signal alu_a      : std_logic_vector(7 downto 0);
  signal alu_b      : std_logic_vector(7 downto 0);
  signal alu_op     : std_logic_vector(1 downto 0);
  signal alu_result : std_logic_vector(7 downto 0);
  
  -- Accumulator to hold running result
  signal accumulator : std_logic_vector(7 downto 0);
  
begin

  -- Instantiate memory
  mem_inst : memory
    port map(
      clk  => clk,
      addr => mem_addr,
      we   => mem_we,
      din  => mem_din,
      dout => mem_dout
    );

  -- Instantiate ALU
  alu_inst : alu
    port map(
      clk    => clk,
      reset  => reset,
      a      => alu_a,
      b      => alu_b,
      op     => alu_op,
      result => alu_result
    );

  -- Accumulator register process
  process(clk, reset)
  begin
    if reset = '1' then
      accumulator <= (others => '0');
    elsif rising_edge(clk) then
      -- Update accumulator with ALU result when execute_btn is pressed in calculator state
      if execute_btn = '1' and current_state = calculator then
        accumulator <= alu_result;
      end if;
    end if;
  end process;
  
  -- State register process
  process(clk, reset)
  begin
    if reset = '1' then
      current_state <= calculator;
      stored_value <= (others => '0');
    elsif rising_edge(clk) then
      -- Update state
      current_state <= next_state;
      
      -- Store memory value when entering recall state
      if current_state = calculator and next_state = recall then
        stored_value <= mem_dout;
      end if;
    end if;
  end process;
  
  -- Output assignments - combinational, always driven
  display_val <= "0000" & accumulator when current_state = calculator else
                 "0000" & stored_value;
  
  state_led <= '1' when current_state = calculator else '0';

  -- Next state logic process
  process(current_state, mr_btn, execute_btn)
  begin
    next_state <= current_state;
    
    case current_state is
      when calculator =>
        if mr_btn = '1' then
          next_state <= recall;
        end if;
        
      when recall =>
        if execute_btn = '1' then
          next_state <= calculator;
        end if;
        
    end case;
  end process;

  -- Combinational logic for ALU inputs and memory control
  process(current_state, sw_syn, op_sw_syn, ms_btn, accumulator)
  begin
    -- Default outputs
    mem_we <= '0';
    mem_din <= (others => '0');
    mem_addr <= sw_syn(1 downto 0);  -- Always use lower 2 bits of switch as address
    
    -- ALU inputs: Feed ALU with accumulator and switch values
    alu_a <= accumulator;
    alu_b <= sw_syn;
    alu_op <= op_sw_syn;  -- Use separate operation switches
    
    -- Memory save logic
    if current_state = calculator and ms_btn = '1' then
      mem_we <= '1';
      mem_din <= accumulator;
    end if;
  end process;

end architecture beh;