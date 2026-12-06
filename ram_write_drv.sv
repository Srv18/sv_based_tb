class ram_write_drv;
  virtual ram_if.WR_DRV_MP wr_drv_if;
  ram_trans data2duv;
  mailbox #(ram_trans) gen2wr;
  
  function new(virtual ram_if.WR_DRV_MP wr_drv_if , mailbox #(ram_trans) gen2wr);
    this.wr_drv_if = wr_drv_if;
    this.gen2wr = gen2wr;
  endfunction
  
  virtual task drive();
 @(wr_drv_if.wr_drv_cb);
           wr_drv_if.wr_drv_cb.data_in    <= data2duv.data;
           wr_drv_if.wr_drv_cb.wr_address <= data2duv.wr_address;
           wr_drv_if.wr_drv_cb.write      <= data2duv.write;

           // Wait for two clock cycles after applying all the inputs
           // if write is high, atleast one clock cycle will be required to write the data
                repeat(2)
                   @(wr_drv_if.wr_drv_cb);

           // Disable the write signal
           wr_drv_if.wr_drv_cb.write <= '0;
    
  endtask;
  
  virtual task start();
    fork 
      begin
        forever begin
          gen2wr.get(data2duv);
          drive();
        end
      end
    join_none
  endtask
  
  
endclass