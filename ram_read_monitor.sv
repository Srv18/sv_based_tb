class ram_read_mon;
  ram_trans rd_data,data2rm,data2sb;
  virtual ram_if.RD_MON_MP rd_mon_if;
  mailbox #(ram_trans) mon2rm,mon2sb;
  
  function new( virtual ram_if.RD_MON_MP rd_mon_if,   mailbox #(ram_trans) mon2rm, mon2sb);
    this.mon2rm = mon2rm;
    this.mon2sb = mon2sb;
    this.rd_mon_if = rd_mon_if;
    this.rd_data = new();
  endfunction
  
  virtual task monitor();
   @(rd_mon_if.rd_mon_cb);
           wait (rd_mon_if.rd_mon_cb.read==1);
      @(rd_mon_if.rd_mon_cb);
           begin
                   rddata.read       = rd_mon_if.rd_mon_cb.read;
                   rddata.rd_address = rd_mon_if.rd_mon_cb.rd_address;
                   rddata.data_out   = rd_mon_if.rd_mon_cb.data_out;
                   //call the display of the ram_trans to display the monitor data
                   rddata.display("DATA FROM READ MONITOR");

      end

    
  endtask
  
  virtual task start();
    fork
      begin
        forever begin
          monitor();
          data2rm = new rd_data;
          data2sb = new rd_data;
          mon2rm.put(data2rm);
          mon2sb.put(data2sb);
        end
      end
    join_none
  
  endtask
  
endclass