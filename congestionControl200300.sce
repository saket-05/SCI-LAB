clc;
clear;
clf();

function congestion = arc_congestion(A, threshold)
    n = size(A,1);
    congestion = zeros(1,n);

    for i = 1:n
        load = sum(A(i,:));

        if load > threshold then
            congestion(i) = load - threshold;
        else
            congestion(i) = 0;
        end
    end
endfunction


nodes_list = [200 300];
duration_list = [];

for n = nodes_list
    A = grand(n,n,"uin",0,10);
    A = triu(A,1);
    A = A + A';

    threshold = 300;

    tic();
    cong = arc_congestion(A, threshold);
    t = toc();

    duration_list = [duration_list t*1000];

    figure();
    plot2d(cong);
    xlabel("Node Index");
    ylabel("Congestion Level");
    title("Congestion Map for "+string(n)+" Nodes");
end


figure();
plot(nodes_list, duration_list);
xlabel("Number of Nodes");
ylabel("Time (milliseconds)");
title("Congestion Control Duration (200 vs 300 Nodes)");


methods = ["Random","Full","Ring","Star","Sparse"];
sizes = [500 400 300 200 100];

all_times = zeros(length(methods), length(sizes));


for m = 1:length(methods)

    for s = 1:length(sizes)

        n = sizes(s);

        // -------- Generate Topology --------
        select methods(m)

        case "Random" then
            A = grand(n,n,"uin",0,10);

        case "Full" then
            A = ones(n,n)*5;

        case "Ring" then
            A = zeros(n,n);
            for i = 1:n-1
                A(i,i+1) = 5;
                A(i+1,i) = 5;
            end
            A(n,1) = 5;
            A(1,n) = 5;

        case "Star" then
            A = zeros(n,n);
            for i = 2:n
                A(1,i) = 5;
                A(i,1) = 5;
            end

        case "Sparse" then
            A = grand(n,n,"uin",0,3);

        end

        threshold = 300;

        tic();
        cong = arc_congestion(A, threshold);
        t = toc();

        all_times(m,s) = t*1000; // milliseconds

        // -------- Visualize congestion map --------
        figure();
        plot2d(cong);
        xlabel("Node Index");
        ylabel("Congestion Level");
        title(methods(m)+" Topology - "+string(n)+" Nodes");

    end
end


figure();
for m = 1:length(methods)
    plot(sizes, all_times(m,:));
end

legend(methods);
xlabel("Number of Nodes");
ylabel("Time (milliseconds)");
title("Congestion Control Time for 5 Topologies");
