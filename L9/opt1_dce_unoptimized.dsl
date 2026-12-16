process net;
process db { depends_on: net };
process cache { depends_on: net };
process api { depends_on: db, cache };

group data_tier = [db, cache];
group unused_backup = [net, api];

enable(net);
if (autostart(net) == false) {
    enable(net);
    start(net);
}

if (autostart(net) == true) {
    start(net);
} else {
    disable(net);
}

for (node in data_tier) {
    if (autostart(node) == false) {
        enable(node);
    }
    start(node);
}

disable(api);
if (autostart(api) == true) {
    disable(api);
}

if (status(db) == RUNNING) {
    start(api);
}
