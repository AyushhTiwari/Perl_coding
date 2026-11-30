// Code your testbench here
// or browse Examples
// Code your testbench here
// or browse Examples
// Code your testbench here
// or browse Examples
// Code your testbench here
// or browse Examples
// Code your testbench here
// or browse Examples
// Code your testbench here
// or browse Examples
interface ram_if(input clk);
  logic rst;
  logic we;
  logic re;
  logic[6:0] addr;
  logic[7:0] wdata;
  logic[7:0] rdata;
  logic valid;
  
  // clocking block for write driver
  
  clocking wr_cb@(posedge clk)
    default input #1 output #1;
    output we;
    output addr;
    output wdata;
    input rdata;
    input valid;
  endclocking
  
  //Clocking block for read driver
  
  clocking rd_cb@(posedge clk)
    default input #1 output #1;
    output re;
    output addr;
    input rdata;
    input valid;
  endclocking
  
  clocking mon_cb@(posedge clk)
    default input #1;
    
    input we;
    input re;
    input addr;
    input wdata;
    input rdata;
    input valid;
  endclocking
   // in case of clocking block we gave input and outputs with respect to my testbench not with respect to design
  
  modport WRITE_DRV(clocking wr_cb,input clk);
    modport READ_DRV(clocking rd_cb,input clk);
      modport WR_MON(clocking mon_cb,input clk);
        modport RD_MON(clocking mon_cb,input clk);
  
          //Modport is required in your write and read driver
          
endinterface



// transaction file
class transaction;
  
  typedef enum{WRITE , READ} op_t;
  
  rand op_t op;
  
  rand logic[6:0] addr;
  rand logic[7:0] wdata;
  logic[7:0] rdata;
  logic valid;
  
  
  function new();
    op =WRITE;
    addr = 7'h00;
    wdata = 8'h00;
    rdata = 8'h00;
    valid = 1'b0;
  endfunction
  
  function void print(string tag = "");
    $display("%0t : %s | op = %s addr = %0h wdata = %0h rdata = %0h valid = %b",$time,op,addr,wdata,rdata,valid);
  
endclass
    
    class ram_generator;
      
      //Mailboxes
      
      local mailbox #(ram_transaction) wr_mbx;//data to write driver
      local mailbox #(ram_transaction) rd_mbx;//data to read driver
      local maillbox #(bit) wr_done_mbx; //getting ack from the
      
      //Constructor 
      
      
//       int unsigned num_writes;
//       int unsigned num_reads;
      
      function new(mailbox #(ram_transaction) wr_mbox,
                   mailbox #(ram_transaction) rd_mbox,
                   mailbox #(bit) wr_done_mbox,
                  int unsigned num_writes =32,
                   int unsigned num_read = 32);
        this.wr_mbox = wr_mbox;
        this.rd_mbox = rd_mbox;
        this.wr_done_mbox = wr_done_mbox;
//         this.num_read = num_read;
//         this.num_write = num_writes;
        
      endfunction
      
      //Internal API ? onlly run() calls these
      
      local task send_write send_write(input logic [6:0] addr, input logic [7:0] data);
        ram_transaction txn = new();
        txn.op = WRITE;
        txn.addr = addr;
        txn.wdata = data;
        txn.print("[GEN_WR]");
        wr_mbx.put;
      endtask
      
      local task wait_writes_done(input int unsigned n);
        bit tok;
        repeat (n) wr_done_mbx.get(tok);
      endtask
      
      local task send_read(input logic [6:0] addr);
        ram_transaction txn = new();
        txn.op = READ;
        txn.addr = addr;
        txn.print("[GEN-RD]");
        rd mbx.put(txn);
      endtask
      
      task run(
        input logic [6:0]wr_addrs[],
        input logic [7:0]wr_datas[],
        input int unsigned n_writes,
        input logic [6:0] rd_addrs [],
        input bit randomize_txns = 0
      );
        
        //writes
        $display("[GEN] Sending %0d writes",n_writes);
        if(randomize_txns)begin
          for(int i = 0; i< n_writes; i++) begin
            ram_transaction txn = new();
            if (!txn.randomize() with { op == WRITE; })
              $fatal(1,"[GEN] randomize() failed for WRITE %0d", i);
            send_write(txn.addr, txn.wdata);
          end
          
        end else begin
          for(int i = 0 ; i < n_writes; i++)
            send_write(wr_addrs[i],wr_datas[i]);
        end
        
        wait_writes_done(n_writes);
        $display("[GEN] All writes done");
        
        //Reads
        $display("[GEN] Sending %0d reads",n_reads);
        if(randomize_txns) begin
          for(int i = 0; i < n_reads; i++) begin
            ram_transaction txn = new();
            if(!txn.randomize() with { op == READ; })
              $fatal(1,"[GEN] randomize() failed for READ %0d",i);
            sned_read(rnx.addr);
          end
        end else begin
          for (int i = 0; i < n_reads;i++)
            send_read(rd_addrs[i]);
        end
        
        $display("[GEN] Done");
        
      endtask
      
    endclass: ram_generator
    
    //Extra Code
      
      
//       task run();
//         transaction txn;
//         logic [6:0] written_addr [];
//         written_addr = new[];
        
//         //phase 1 : writing the data
//         for(int i = 0;i<num_writes;i++)
//           txn = new();
//         txn.op = WRITE;
        
//         if(!txn.randomize() with {op == WRITE;})begin
          
//           $display("randomization failed");
          
//         end
        
//         written_addr = txn.addr;
//         wr_mbx.put(txn);
        
//         end
        
//         begin
//           bit tok;
//           for(int i = 0;i<num_writes;i++)
//             wr_done_mbox.get(tok);
//         end
          
//         //Phase 2 : Direct reading from the address
        
//         for(int i = 0;i < number_writes;i++)
//           txn = new();
//         txn.op = READ;
        
//         txn.addr = written_addr[i];
        
//         rd_mbox.put(txn);
  
    
//   //Phase - 3 : Random Read address 
//         for(int i = 0;i<num_read;i++)
//           txn = new();
//         txn.op = READ;
        
//         if(!txn.randomize() with {op == READ;}) begin
//           $display("Randomization failed");
//         end
//         rd_mbx.put(txn);
        
//         end
//       endtask
//     endclass

class ram_wr_driver;//class is dynamic in nature
  //where is interface is static in nature
  
  
  virtual ram_if.WR_DRV vif;
  
  
  
  mailbox #(transaction)wr_mbox;
  
  maibox #(bit) wr_done_mbox;
  
  int unsigned txn_count;
  
  function new(virtual ram_if vif,mailbox #(transaction) wr_mbox,maibox #(bit)wr_done_mbox,int unsigned txn_count);
    
    this.vif = vif;
    this.wr_mbox = wr_mbox;
    this.wr_done_mbox = wr_done_mbox;
    this.txn_count = txn_count;
    
  endfunction
  
  task reset(int cycles = 4);
    
    $display("appying reset task");
    
    vif.rst <= 0;
    
    vif.we <= 1'b0;
    
    vif.wdata <= 0;
    
    repeat(cycles)@(vif.wr_cb)
      vif.rst = 1'b1;
    $display("reset deasserted");
  endtask
  
  
  task drive(transaction txn);
    
    @(vif.wr_cb);
    
    vif.wr_cb.we <= 1'b1;
    vif.wr_cb.addr <= txn.addr;
    vif.wr_cb.wdata <= txn.wdata;
    
    @(vif.wr_cb);
    
    vif.wr_cb.we <= 1'b0;
    vif.wr_cb.addr <= 0;
    vif.wr_cb.wdata <= 0;
    
    //display all the control address and data values
    
  endtask
  
  task run();//this will be called by env
    
    transaction txn;
    forever begin
      wr_mbx.get(txn);
      drive(txn);
      txn_count ++;
      wr_done_mbox.put(1'b1);
      
    end
  endtask
      
  
endclass
    
    class ram_read_driver;
      virtua ram_if.READ_DRV vif;
      
      mailbox #(transaction) rd_box;
      mailbox #(ram_transaction) rd_done_mbx;
      
      int unsigned txt_count;
      function new(ram_if.READ_DRV vif,maillbox #(transaction) rd_mbox,
                   mailbox#(ram_transaction) rd_done_mbx);
        
        this.vif = vif;
        this.rd_mbx = rd_mbx;
        this.rd_done_mbx = rd_done_mbx;
        
      endfunction
      
      task drive(ram_transaction txn);
        
        @(vif.rd_cb);
        vif.rd_cb.re <= 1'b1;
        vif.rd_cb.addr <= txn.addr;
        
        @(vif.rd_cb)
        
        vif.rd_cb.re <= 1'b0;
        vif.rd_cb.addr <= 7'h00;
        
      endtask
      
      task run();
        ram_transaction txn;
        
        forever begin
          
          rd_mbx.get(txn);
          drive(txn);
          
          txn_count ++;
        end
      endtask
      endclass
         
    class write_monitor;
      virtual ram_if.WR_MON vif;
      mailbox #(transaction) sb_wr_mbox;
      
      mailbox #(transaction) rm_wr_mbox;
      
      int unsigned observed_count;
      
      function new(virtual ram_if.WR_MON vif,
                   mailbox #(transaction) sb_wr_mbx,
                   mailbox #(transaction) rm_wr_mbx);
        this.vif = vif;
        this.sb_wr_mbx = sb_wr_mbx;
        this.rm_wr_mbx = rm_wr_mbx;
        
      endfunction
      
      task run();
        
        transaction txn;
        $display("WR_MON started");
        
        forever begin
          @(vif.mon_cb)
          
          if(vif.mon_cb.we == 1'b1)
            begin
              txn = new();
              txn.op = WRITE;
              
              txn.addr = vif.mon_cb.addr;
              txn.wdata = vif.mon_cb.wdata;
              txn.valid = 1'b0;
              
              observed_count ++;
              
              txn.print("wr_mon");
              
              sb_wr_mbx.put(txt);
              rm_wr_mbx.put(txt);
              
            end
          
        end
      endtask
    endclass
        
        class ram_read_monitor;
          
          virtual ram_if.RD_MON vif;
          
          mailbox #(transaction) sb_rd_mbox;
          mailbox #(transaction) sb_wr_mbox;
          
          int unsigned observed_count;
          
          function new(virtual ram_if.RD_MON vif,maillbox #(transaction) sb_rd_mbox,
                       mailbox #(transaction) sb_wr_mbox);
            
            this.vif = vif;
            this.sb_rd_mbox = sb_rd_mbox;
            this.sb_wr_mbox = sb_wr_mbox;
            
            endfunction
          
          task run();
            
            transaction txn;
            forever begin
              @(posedge vif.clk);
              #2;
              
              txn.rdata = vif.rdata;
              txn.valid = vif.valid;
              txn.re = vif.re;
              
              if(txn.valid == 0) begin
                $display("valid not generated waiting for valid ");
                
              end
              
              observed_count++;
              txn.print("rd_mon");
              
              sb_rd_mbx.put(txn);
              rm_rd_mbx.put(txn);
              
            end
          endtask
        endclass
    
    class ram_ref_model;
      logic [7:0] mem[0:127];
      
      mailbox #(transaction) rm_wr_mbx;
      mailbox #(transaction) rm_rd_mbx;
      mailbox #(transaction) sb_exp_mbx;
      
      int unsigned wr_processed;
      int unsigned rd_processed;
      
      function new(mailbox #(transaction) rm_wr_mbx,
                   mailbox #(transaction) rm_rd_mbx,
                   mailbox #(transaction) sb_exp_mbx);
        
        this.rm_wr_mbx = rm_wr_mbx;
        this.rm_rd_mbx = rm_rd_mbx;
        
        this.sb_exp_mbx = sb_exp_mbx;
        
      endfunction
      
      task run_writes();
        transaction txn;
        $display("[Rm]write task started");
        
        forever begin
          rm_wr_mbx.get(txn);
          mem[txn.addr] = txn.wdata;
          
          wr_processed++;
          $display("[RM] wr addr = %0h data is %h block is %d",txn.addr,txn.wdata,txn.addr[6:5]);
        end
        
      endtask
      
      task run_reads();
        ram_transaction txn;
        $display("RM read task started");
        
        forever begin
          rm_rd_mbx.get(txt);
          txn.rdata = mem[txn.addr];
          txn.valid = 1'b1;
          
          rd_processed++;
        end
      endtask
      
    endclass
    
    class ram_scoreboard;
      
      mailbox #(transaction) sb_rd_mbx;
      mailbox #(transaction) sb_exp_mbx;
      mailbox #(transaction) sb_wr_mbx;
      
      int unsigned pass_count;
      int unsigned fail_count;
      
      function new(mailbox #(transaction) sb_rd_mbx;
                   mailbox #(transaction) sb_exp_mbx;
                   mailbox #(transaction) sb_wr_mbx);
      
      this.sb_rd_mbx = sb_rd_mbx;
      this.sb_exp_mbx = sb_exp_mbx;
      this.sb_wr_mbx = sb_wr_mbx;
      
      endfunction
      
      task run_check();
        transaction actual,expected;
        
        $display("sb started");
        
        forever begin
          sb_rd_mbx.get(actual);
          sb_exp_mbx.get(expected);
          
          check(actual,expected);
          
        end
      endtask
      
      function void check(transaction actual,transaction expected);
        
        bit addr_match;
        bit data_match;
        bit valid_match;
        
        addr_match = (actual.addr == expected.addr);
        data_match = (actual.data == expected.data);
        valid_match = (actual.valid == expected.valid);
        
        if(addr_match && data_match && valid_match) begin
          pass_count++;
        $display("Sb passed addr = %0d,data = %d",actual.addr,actual.data);
        end
        
        else begin
          
          fail_count++;
          if(!addr_match)
            $display("address mismatch");
          
          else if(!data_match)
            $display("data mismatch");
          
        end
        
      endfunction
      
      
      class ram_env;
        
        ram_generator gen;
        ram_write_driver wr_dev;
        ram_read_driver rd_drv;
        ram_write_monitor wr_mon;
        ram_read_monitor rd_mon;
        ram_ref_model rm;
        ram_scoreboard sb;
        
        local mailbox #(ram_transaction) wr_mbx;
        local mailbox #(ram_transaction) rd_mbx;
        local mailbox #(bit) wr_done_mbx;
        local mailbox #(ram_transaction) rd_done_mbx;
        local mailbox #(ram_transaction) rm_wr_mbx;
        local mailbox #(ram_transaction) rm_rd_mbx;
        local mailbox #(ram_transaction) sb_wr_mbx;
        local mailbox #(ram_transaction) sb_rd_mbx;
        local mailbox #(ram_transaction) sb_exp_mbx;
        
        //Virtual interface handles
        
        virtual ram_if.WRITE_DRV wr_vif;
        virtual ram_if.READ_DRV rd_vif;
        virtual ram_if.WR_MON wr_mon_vif;
        virtual ram_if.RD_MON rd_mon_vif;
        
        //Constructor 
        
        function new(virtual ram_if.WRITE_DRV wr_vif,
                    virtual ram_if.READ_DRV rd_vif,
                    virtual ram_if.WR_MON wr_mon_vif,
                    virtual ram_if.WR_MON wr_mon_vif);
          
          this.wr_vif = wr_vif;
          this.rd_vif = rd_vif;
          this.wr_mon_vif = wr_mon_vif;
          this.rd_mon_vif = rd_mon_vif;
          
          wr_mbx = new();
          rd_mbx = new();
          wr_done_mbx = new();
          rd_done_mbx = new();
          rm_wr_mbx = new();
          sb_wr_mbx = new();
          sb_rd_mbx = new();
          sb_exp_mbx = new();
          
        endfunction
        
        //build() ? wire all components Mailboxes never touched
        //after this point
        
        function void build ();
          gen = new(wr_mbx, rd_mbx, wr_done_mbx);
          wr_drv = new(wr_vif, wr_mbx, wr_done_mbx);
          rd_drv = new(rd_vif, rd_mbx, rd_done_mbx);
          wr_mon = new(wr_mon_vif, sb_wr_mbx, rm_wr_mbx);
          rd_mon = new(rd_mon_vif, rd_done_mbx, sb_exp_mbx);
          rm = new(rm_wr_mbx, rm_rd_mbx, sb_exp_mbx);
          sb = new(sb_rd_mbx, sb_exp_mbx, sb_wr_mbx);
          $display("[ENV] All components built");
        endfunction
        
        
        // Start() ? fork all background threads and reset DUT.
        // called once by the tst before any stimulus
        
        task start();
          fork
            wr_drv.run();
            rd_drv.run();
            wr_mon.run();
            rd_mon.run();
            rm.run_writes();
            rm.run_reads();
            sb.run_check();
//             sb.run_wr_sink();
            
          join_none
          wr_drv.reset(4);
          $display("[ENV] All threads started, DUT reset done");
        endtask
        
        //Run() ? singe stimuus entry point
        // Receieves arrays and counts from test,
        //passes  them straight to gen.run(). No logic added
        
        task run(
          input logic [6:0] wr_addrs [],
          input logic [7:0]wr_datas [],
          input int unsigned n_writes,
          input logic [6:0] rd_addrs [],
          input int unsigned n_reads,
          input bit randomize_txns = 0
        
        );
          
          gen.run(wr_addrs, wr_datas, n_writes,
                 rd_addrs, n_reads,
                  randomize_txns);
        endtask
        
        //Report()
        
        function void report();
          sb.report();
        endfunction
        
      endclass: ram_env
      
      
      `endif //RAM_ENV_SV
        
        
        
        
          
        
        
        
        
        
      
      
        
      
      
          
      
      
            
          
        
        
  
  