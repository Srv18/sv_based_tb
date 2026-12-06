// Code your testbench here
// or browse Examples
`include "ram_pkg.sv"
import ram_pkg ::*;
class env;
  
  mailbox #(ram_trans) gen2rd,gen2wr;
  mailbox #(ram_trans) rdmon2rm,wrmon2rm,rdmon2sb;
  
  virtual ram_if.RD_DRV_MP rd_drv_if;
  virtual ram_if.WR_DRV_MP wr_drv_if;
  virtual ram_if.RD_MON_MP rd_mon_if;
  virtual ram_if.WR_MON_MP wr_mon_if;

 
  
  
  function new();
    gen2rd = new();
    gen2wr = new();
    rdmon2rm = new();
    wrmon2rm = new();
    rdmon2sb = new();
    
  endfunction

  
endclass