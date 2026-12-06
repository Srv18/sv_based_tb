class ram_write_mon;
  virtual ram_if.WR_MON_MP wr_mon_if;
  mailbox #(ram_trans) mon2rm;
  ram_trans wr_data, data2rm;
  
  function new(virtual ram_if.WR_MON_MP wr_mon_if,mailbox #(ram_trans) mon2rm);
    this.wr_mon_if = wr_mon_if;
    this.mon2rm = mon2rm;
    wr_data = new();
  endfunction
  
  virtual task monitor();
       @(wr_mon_if.wr_mon_cb)
           wait(wr_mon_if.wr_mon_cb.write==1)
      @(wr_mon_if.wr_mon_cb);
           begin
                   wrdata.write      = wr_mon_if.wr_mon_cb.write;
                   wrdata.wr_address = wr_mon_if.wr_mon_cb.wr_address;
                   wrdata.data       = wr_mon_if.wr_mon_cb.data_in;
                   //call the display of ram_trans to display the monitor data
                   wrdata.display("DATA FROM WRITE MONITOR");

           end

  endtask
  
  virtual task start();
    fork
      begin
        forever begin
          monitor();
          data2rm = new wr_data;
          mon2rm.put(data2rm);
        end
      end
    join_none
  endtask
  
endclass