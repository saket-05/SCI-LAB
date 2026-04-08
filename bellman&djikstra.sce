clc;
clear;
clf;

node_counts = 5:5:100;
bf_time = [];
dj_time = [];

L = 1000;
dmax = 120;

for n = node_counts

    g = NL_T_LocalityConnex(n, L, dmax);
    source = grand(1,1,"uin",1,length(g.node_x));

    for i = 1:5
        timer();
        [d1,p1] = NL_R_BellmanFord(g, source);
        t(i) = timer();
    end
    bf_time = [bf_time mean(t)];

    for i = 1:5
        timer();
        [d2,p2] = NL_R_Dijkstra(g, source);
        t2(i) = timer();
    end
    dj_time = [dj_time mean(t2)];

end

clf;
NL_G_ShowGraph(g, source);
xtitle("Network Topology (100 Nodes)");

figure();
plot(node_counts, bf_time, 'r-o');
plot(node_counts, dj_time, 'b-*');
xlabel("Number of Nodes");
ylabel("Execution Time");
title("Bellman-Ford vs Dijkstra");
legend("Bellman-Ford","Dijkstra");
