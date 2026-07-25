class coverage;

virtual alu_if.mon_mp mon_vif;

covergroup alu_cg @(mon_vif.mon_cb);

cp_op:coverpoint mon_vif.mon_cb.op
{
    bins add = {2'b00};
    bins sub = {2'b01};
    bins and_op = {2'b10};
    bins xor_op = {2'b11};  
}

cp_a : coverpoint mon_vif.mon_cb.a
{
    bins low  = {[0:85]};
    bins mid  = {[86:170]};
    bins high = {[171:255]};
}

cp_b : coverpoint mon_vif.mon_cb.b
{
    bins low  = {[0:85]};
    bins mid  = {[86:170]};
    bins high = {[171:255]};
}

cp_a_op_b : cross cp_op,cp_a,cp_b;

endgroup

function new(virtual alu_if.mon_mp mon_vif);

this.mon_vif = mon_vif;
alu_cg = new();
endfunction
endclass