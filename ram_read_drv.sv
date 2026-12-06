class ram_read_drv;
  virtual ram_if.RD_DRV_MP rd_drv_if;
  ram_trans data2duv;
  mailbox #(ram_trans) gen2rd;
  
  function new(virtual ram_if.RD_DRV_MP rd_drv_if, mailbox #(ram_trans) gen2rd);
    this.rd_drv_if = rd_drv_if;
    this.gen2rd = gen2rd;
  endfunction
  
  
  virtual task drive();
    data2duv.display("Read Driver Got This");
    @(rd_drv_if.rd_drv_cb);
    rd_drv_if.rd_drv_cb.rd_address <= data2duv.rd_address;
    rd_drv_if.rd_drv_cb.read       <=  data2duv.read;
    // Wait for two clock cycles after applying all the inputs
    // if read is high, atleast one clock cycle will be required to read the data
    repeat(2)
      @(rd_drv_if.rd_drv_cb);
    // Disable the read signal
    rd_drv_if.rd_drv_cb.read <= '0;

   endtask: drive

  
  
  task start();
    fork
      begin
        forever begin
          gen2rd.get(data2duv);
          drive();
        end
      end
    join_none
  endtask
  
endclass