process net;
process audit;
process db { depends_on: net };
process cache { depends_on: net };
process worker { depends_on: net };
process api { depends_on: db, cache };

group data_tier = [db, cache, worker];

for (node in data_tier) {
    if (status(net) == STOPPED) {
        enable(net);
        start(net);
    }
    if (autostart(audit) == false) {
        enable(audit);
    }
    if (autostart(node) == false) {
        enable(node);
    }
    start(node);
}

if (status(db) == RUNNING) {
    enable(api);
    start(api);
}
