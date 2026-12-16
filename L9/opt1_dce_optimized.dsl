process net;
process db { depends_on: net };
process cache { depends_on: net };
process api { depends_on: db, cache };

group data_tier = [db, cache];

enable(net);
start(net);

for (node in data_tier) {
    if (autostart(node) == false) {
        enable(node);
    }
    start(node);
}

disable(api);

if (status(db) == RUNNING) {
    start(api);
}
