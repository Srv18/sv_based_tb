class ram_trans;
  rand logic [63:0] data;
  rand logic [11:0] rd_address,wr_address;
  rand logic read,write;
  logic [63:0] data_out;
  
  static int trans_id,no_of_read_trans,no_of_write_trans,no_of_RW_trans;
  
  constraint no_conflict {rd_address != wr_address;}
  constraint always_rd_or_wrt {{read,write} != 2'b00;}
  constraint limited {data inside {[1:4294]};}
  
  virtual function void display(string msg);
    $display("------------Ram_Trans_Object-----------");
    $display("%0s",msg);
    $display("Data [%0d] ", this.data);
    $display("Read address [%0d] ", this.rd_address);
    $display("Write address [%0d] ", this.wr_address);
    $display("Read [%0d] ", this.read);
    $display("Write [%0d] ", this.write);
    $display("Data_out [%0d] ", this.data_out);
    $display("trans_id [%0d] ", this.trans_id);
    $display("Read_trans_no [%0d] ", this.no_of_read_trans);
    $display("Write_trans_no [%0d] ", this.no_of_write_trans);
    $display("Read/Write_trans_no [%0d] ", this.no_of_RW_trans);

  endfunction
  
  
  function void post_randomize();
    trans_id++;
    if({this.read,this.write}==2'b10) no_of_read_trans++;
    else if({this.read,this.write}==2'b01) no_of_write_trans++;
    else if({this.read,this.write}==2'b11) no_of_RW_trans++;
    display("Post_Randomized_ppty's");
  endfunction
  
  
endclass