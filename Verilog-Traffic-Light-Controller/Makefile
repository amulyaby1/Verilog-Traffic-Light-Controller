all:
	iverilog -o traffic_sim traffic_light.v tb_traffic_light.v

run: all
	vvp traffic_sim

wave: run
	gtkwave traffic_light.vcd

clean:
	rm -f traffic_sim traffic_light.vcd
