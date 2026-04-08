clear;
clc;

NameOfNetwork = "Hybrid Topology (Mesh + Ring + Bus)";
NumberOfNodes = 25;

StartNodesOfEdge = [1 1 1 1 2 2 2 3 3 4 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 5 13];

EndingNodesOfEdge = [2 3 4 5 3 4 5 4 5 5 7 8 9 10 11 12 13 6 15 16 17 18 19 20 21 22 23 24 25 6 14];

XCoordinatesOfNodes = [100 150 200 150 100 350 400 450 500 450 400 350 300 600 650 700 750 800 850 900 950 1000 1050 1100 1150];

YCoordinatesOfNodes = [600 650 600 550 550 650 700 650 600 550 600 650 700 500 500 500 500 500 500 500 500 500 500 500 500];

TopologyGraph = NL_G_MakeGraph(NameOfNetwork,NumberOfNodes,EndingNodesOfEdge,StartNodesOfEdge,XCoordinatesOfNodes,YCoordinatesOfNodes);

NL_G_ShowGraph(TopologyGraph,1);
NL_G_ShowGraphNE(TopologyGraph,2);

[go,f] = NL_G_HighlightNodes(TopologyGraph,1:25,5,8,20,3);

Degrees = zeros(1,NumberOfNodes);
for i=1:length(StartNodesOfEdge)
    Degrees(StartNodesOfEdge(i)) = Degrees(StartNodesOfEdge(i)) + 1;
    Degrees(EndingNodesOfEdge(i)) = Degrees(EndingNodesOfEdge(i)) + 1;
end

disp("Node    Number of Edges");
for i=1:NumberOfNodes
    disp(string(i) + "        " + string(Degrees(i)));
end

[maxDeg,nodeMax] = max(Degrees);
disp("Node with maximum edges:");
disp(nodeMax);
disp("Maximum number of edges:");
disp(maxDeg);

[TotalNodes,TotalEdges] = NL_G_GraphSize(TopologyGraph);
disp("Total number of nodes:");
disp(TotalNodes);
disp("Total number of edges:");
disp(TotalEdges);
