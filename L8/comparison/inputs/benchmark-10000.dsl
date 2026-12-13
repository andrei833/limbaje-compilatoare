process net0;
process db0 { depends_on: net0 };
process api0 { depends_on: net0, db0 };
group core0 = [net0, db0, api0];
if (autostart(api0) == true) { start(api0); }
for (member0 in core0) { if (status(member0) == RUNNING) {
    stop(member0);
} else {
    start(member0);
} }

process net1;
process db1 { depends_on: net1 };
process api1 { depends_on: net1, db1 };
group core1 = [net1, db1, api1];
if (autostart(api1) == false) { stop(api1); }
for (member1 in core1) { if (status(member1) == STOPPED) {
    stop(member1);
} else {
    start(member1);
} }

process net2;
process db2 { depends_on: net2 };
process api2 { depends_on: net2, db2 };
group core2 = [net2, db2, api2];
if (autostart(api2) == true) { enable(api2); }
for (member2 in core2) { if (status(member2) == ERROR) {
    stop(member2);
} else {
    start(member2);
} }

process net3;
process db3 { depends_on: net3 };
process api3 { depends_on: net3, db3 };
group core3 = [net3, db3, api3];
if (autostart(api3) == false) { disable(api3); }
for (member3 in core3) { if (status(member3) == RUNNING) {
    stop(member3);
} else {
    start(member3);
} }

process net4;
process db4 { depends_on: net4 };
process api4 { depends_on: net4, db4 };
group core4 = [net4, db4, api4];
if (autostart(api4) == true) { start(api4); }
for (member4 in core4) { if (status(member4) == STOPPED) {
    stop(member4);
} else {
    start(member4);
} }

process net5;
process db5 { depends_on: net5 };
process api5 { depends_on: net5, db5 };
group core5 = [net5, db5, api5];
if (autostart(api5) == false) { stop(api5); }
for (member5 in core5) { if (status(member5) == ERROR) {
    stop(member5);
} else {
    start(member5);
} }

process net6;
process db6 { depends_on: net6 };
process api6 { depends_on: net6, db6 };
group core6 = [net6, db6, api6];
if (autostart(api6) == true) { enable(api6); }
for (member6 in core6) { if (status(member6) == RUNNING) {
    stop(member6);
} else {
    start(member6);
} }

process net7;
process db7 { depends_on: net7 };
process api7 { depends_on: net7, db7 };
group core7 = [net7, db7, api7];
if (autostart(api7) == false) { disable(api7); }
for (member7 in core7) { if (status(member7) == STOPPED) {
    stop(member7);
} else {
    start(member7);
} }

process net8;
process db8 { depends_on: net8 };
process api8 { depends_on: net8, db8 };
group core8 = [net8, db8, api8];
if (autostart(api8) == true) { start(api8); }
for (member8 in core8) { if (status(member8) == ERROR) {
    stop(member8);
} else {
    start(member8);
} }

process net9;
process db9 { depends_on: net9 };
process api9 { depends_on: net9, db9 };
group core9 = [net9, db9, api9];
if (autostart(api9) == false) { stop(api9); }
for (member9 in core9) { if (status(member9) == RUNNING) {
    stop(member9);
} else {
    start(member9);
} }

process net10;
process db10 { depends_on: net10 };
process api10 { depends_on: net10, db10 };
group core10 = [net10, db10, api10];
if (autostart(api10) == true) { enable(api10); }
for (member10 in core10) { if (status(member10) == STOPPED) {
    stop(member10);
} else {
    start(member10);
} }

process net11;
process db11 { depends_on: net11 };
process api11 { depends_on: net11, db11 };
group core11 = [net11, db11, api11];
if (autostart(api11) == false) { disable(api11); }
for (member11 in core11) { if (status(member11) == ERROR) {
    stop(member11);
} else {
    start(member11);
} }

process net12;
process db12 { depends_on: net12 };
process api12 { depends_on: net12, db12 };
group core12 = [net12, db12, api12];
if (autostart(api12) == true) { start(api12); }
for (member12 in core12) { if (status(member12) == RUNNING) {
    stop(member12);
} else {
    start(member12);
} }

process net13;
process db13 { depends_on: net13 };
process api13 { depends_on: net13, db13 };
group core13 = [net13, db13, api13];
if (autostart(api13) == false) { stop(api13); }
for (member13 in core13) { if (status(member13) == STOPPED) {
    stop(member13);
} else {
    start(member13);
} }

process net14;
process db14 { depends_on: net14 };
process api14 { depends_on: net14, db14 };
group core14 = [net14, db14, api14];
if (autostart(api14) == true) { enable(api14); }
for (member14 in core14) { if (status(member14) == ERROR) {
    stop(member14);
} else {
    start(member14);
} }

process net15;
process db15 { depends_on: net15 };
process api15 { depends_on: net15, db15 };
group core15 = [net15, db15, api15];
if (autostart(api15) == false) { disable(api15); }
for (member15 in core15) { if (status(member15) == RUNNING) {
    stop(member15);
} else {
    start(member15);
} }

process net16;
process db16 { depends_on: net16 };
process api16 { depends_on: net16, db16 };
group core16 = [net16, db16, api16];
if (autostart(api16) == true) { start(api16); }
for (member16 in core16) { if (status(member16) == STOPPED) {
    stop(member16);
} else {
    start(member16);
} }

process net17;
process db17 { depends_on: net17 };
process api17 { depends_on: net17, db17 };
group core17 = [net17, db17, api17];
if (autostart(api17) == false) { stop(api17); }
for (member17 in core17) { if (status(member17) == ERROR) {
    stop(member17);
} else {
    start(member17);
} }

process net18;
process db18 { depends_on: net18 };
process api18 { depends_on: net18, db18 };
group core18 = [net18, db18, api18];
if (autostart(api18) == true) { enable(api18); }
for (member18 in core18) { if (status(member18) == RUNNING) {
    stop(member18);
} else {
    start(member18);
} }

process net19;
process db19 { depends_on: net19 };
process api19 { depends_on: net19, db19 };
group core19 = [net19, db19, api19];
if (autostart(api19) == false) { disable(api19); }
for (member19 in core19) { if (status(member19) == STOPPED) {
    stop(member19);
} else {
    start(member19);
} }

process net20;
process db20 { depends_on: net20 };
process api20 { depends_on: net20, db20 };
group core20 = [net20, db20, api20];
if (autostart(api20) == true) { start(api20); }
for (member20 in core20) { if (status(member20) == ERROR) {
    stop(member20);
} else {
    start(member20);
} }

process net21;
process db21 { depends_on: net21 };
process api21 { depends_on: net21, db21 };
group core21 = [net21, db21, api21];
if (autostart(api21) == false) { stop(api21); }
for (member21 in core21) { if (status(member21) == RUNNING) {
    stop(member21);
} else {
    start(member21);
} }

process net22;
process db22 { depends_on: net22 };
process api22 { depends_on: net22, db22 };
group core22 = [net22, db22, api22];
if (autostart(api22) == true) { enable(api22); }
for (member22 in core22) { if (status(member22) == STOPPED) {
    stop(member22);
} else {
    start(member22);
} }

process net23;
process db23 { depends_on: net23 };
process api23 { depends_on: net23, db23 };
group core23 = [net23, db23, api23];
if (autostart(api23) == false) { disable(api23); }
for (member23 in core23) { if (status(member23) == ERROR) {
    stop(member23);
} else {
    start(member23);
} }

process net24;
process db24 { depends_on: net24 };
process api24 { depends_on: net24, db24 };
group core24 = [net24, db24, api24];
if (autostart(api24) == true) { start(api24); }
for (member24 in core24) { if (status(member24) == RUNNING) {
    stop(member24);
} else {
    start(member24);
} }

process net25;
process db25 { depends_on: net25 };
process api25 { depends_on: net25, db25 };
group core25 = [net25, db25, api25];
if (autostart(api25) == false) { stop(api25); }
for (member25 in core25) { if (status(member25) == STOPPED) {
    stop(member25);
} else {
    start(member25);
} }

process net26;
process db26 { depends_on: net26 };
process api26 { depends_on: net26, db26 };
group core26 = [net26, db26, api26];
if (autostart(api26) == true) { enable(api26); }
for (member26 in core26) { if (status(member26) == ERROR) {
    stop(member26);
} else {
    start(member26);
} }

process net27;
process db27 { depends_on: net27 };
process api27 { depends_on: net27, db27 };
group core27 = [net27, db27, api27];
if (autostart(api27) == false) { disable(api27); }
for (member27 in core27) { if (status(member27) == RUNNING) {
    stop(member27);
} else {
    start(member27);
} }

process net28;
process db28 { depends_on: net28 };
process api28 { depends_on: net28, db28 };
group core28 = [net28, db28, api28];
if (autostart(api28) == true) { start(api28); }
for (member28 in core28) { if (status(member28) == STOPPED) {
    stop(member28);
} else {
    start(member28);
} }

process net29;
process db29 { depends_on: net29 };
process api29 { depends_on: net29, db29 };
group core29 = [net29, db29, api29];
if (autostart(api29) == false) { stop(api29); }
for (member29 in core29) { if (status(member29) == ERROR) {
    stop(member29);
} else {
    start(member29);
} }

process net30;
process db30 { depends_on: net30 };
process api30 { depends_on: net30, db30 };
group core30 = [net30, db30, api30];
if (autostart(api30) == true) { enable(api30); }
for (member30 in core30) { if (status(member30) == RUNNING) {
    stop(member30);
} else {
    start(member30);
} }

process net31;
process db31 { depends_on: net31 };
process api31 { depends_on: net31, db31 };
group core31 = [net31, db31, api31];
if (autostart(api31) == false) { disable(api31); }
for (member31 in core31) { if (status(member31) == STOPPED) {
    stop(member31);
} else {
    start(member31);
} }

process net32;
process db32 { depends_on: net32 };
process api32 { depends_on: net32, db32 };
group core32 = [net32, db32, api32];
if (autostart(api32) == true) { start(api32); }
for (member32 in core32) { if (status(member32) == ERROR) {
    stop(member32);
} else {
    start(member32);
} }

process net33;
process db33 { depends_on: net33 };
process api33 { depends_on: net33, db33 };
group core33 = [net33, db33, api33];
if (autostart(api33) == false) { stop(api33); }
for (member33 in core33) { if (status(member33) == RUNNING) {
    stop(member33);
} else {
    start(member33);
} }

process net34;
process db34 { depends_on: net34 };
process api34 { depends_on: net34, db34 };
group core34 = [net34, db34, api34];
if (autostart(api34) == true) { enable(api34); }
for (member34 in core34) { if (status(member34) == STOPPED) {
    stop(member34);
} else {
    start(member34);
} }

process net35;
process db35 { depends_on: net35 };
process api35 { depends_on: net35, db35 };
group core35 = [net35, db35, api35];
if (autostart(api35) == false) { disable(api35); }
for (member35 in core35) { if (status(member35) == ERROR) {
    stop(member35);
} else {
    start(member35);
} }

process net36;
process db36 { depends_on: net36 };
process api36 { depends_on: net36, db36 };
group core36 = [net36, db36, api36];
if (autostart(api36) == true) { start(api36); }
for (member36 in core36) { if (status(member36) == RUNNING) {
    stop(member36);
} else {
    start(member36);
} }

process net37;
process db37 { depends_on: net37 };
process api37 { depends_on: net37, db37 };
group core37 = [net37, db37, api37];
if (autostart(api37) == false) { stop(api37); }
for (member37 in core37) { if (status(member37) == STOPPED) {
    stop(member37);
} else {
    start(member37);
} }

process net38;
process db38 { depends_on: net38 };
process api38 { depends_on: net38, db38 };
group core38 = [net38, db38, api38];
if (autostart(api38) == true) { enable(api38); }
for (member38 in core38) { if (status(member38) == ERROR) {
    stop(member38);
} else {
    start(member38);
} }

process net39;
process db39 { depends_on: net39 };
process api39 { depends_on: net39, db39 };
group core39 = [net39, db39, api39];
if (autostart(api39) == false) { disable(api39); }
for (member39 in core39) { if (status(member39) == RUNNING) {
    stop(member39);
} else {
    start(member39);
} }

process net40;
process db40 { depends_on: net40 };
process api40 { depends_on: net40, db40 };
group core40 = [net40, db40, api40];
if (autostart(api40) == true) { start(api40); }
for (member40 in core40) { if (status(member40) == STOPPED) {
    stop(member40);
} else {
    start(member40);
} }

process net41;
process db41 { depends_on: net41 };
process api41 { depends_on: net41, db41 };
group core41 = [net41, db41, api41];
if (autostart(api41) == false) { stop(api41); }
for (member41 in core41) { if (status(member41) == ERROR) {
    stop(member41);
} else {
    start(member41);
} }

process net42;
process db42 { depends_on: net42 };
process api42 { depends_on: net42, db42 };
group core42 = [net42, db42, api42];
if (autostart(api42) == true) { enable(api42); }
for (member42 in core42) { if (status(member42) == RUNNING) {
    stop(member42);
} else {
    start(member42);
} }

process net43;
process db43 { depends_on: net43 };
process api43 { depends_on: net43, db43 };
group core43 = [net43, db43, api43];
if (autostart(api43) == false) { disable(api43); }
for (member43 in core43) { if (status(member43) == STOPPED) {
    stop(member43);
} else {
    start(member43);
} }

process net44;
process db44 { depends_on: net44 };
process api44 { depends_on: net44, db44 };
group core44 = [net44, db44, api44];
if (autostart(api44) == true) { start(api44); }
for (member44 in core44) { if (status(member44) == ERROR) {
    stop(member44);
} else {
    start(member44);
} }

process net45;
process db45 { depends_on: net45 };
process api45 { depends_on: net45, db45 };
group core45 = [net45, db45, api45];
if (autostart(api45) == false) { stop(api45); }
for (member45 in core45) { if (status(member45) == RUNNING) {
    stop(member45);
} else {
    start(member45);
} }

process net46;
process db46 { depends_on: net46 };
process api46 { depends_on: net46, db46 };
group core46 = [net46, db46, api46];
if (autostart(api46) == true) { enable(api46); }
for (member46 in core46) { if (status(member46) == STOPPED) {
    stop(member46);
} else {
    start(member46);
} }

process net47;
process db47 { depends_on: net47 };
process api47 { depends_on: net47, db47 };
group core47 = [net47, db47, api47];
if (autostart(api47) == false) { disable(api47); }
for (member47 in core47) { if (status(member47) == ERROR) {
    stop(member47);
} else {
    start(member47);
} }

process net48;
process db48 { depends_on: net48 };
process api48 { depends_on: net48, db48 };
group core48 = [net48, db48, api48];
if (autostart(api48) == true) { start(api48); }
for (member48 in core48) { if (status(member48) == RUNNING) {
    stop(member48);
} else {
    start(member48);
} }

process net49;
process db49 { depends_on: net49 };
process api49 { depends_on: net49, db49 };
group core49 = [net49, db49, api49];
if (autostart(api49) == false) { stop(api49); }
for (member49 in core49) { if (status(member49) == STOPPED) {
    stop(member49);
} else {
    start(member49);
} }

process net50;
process db50 { depends_on: net50 };
process api50 { depends_on: net50, db50 };
group core50 = [net50, db50, api50];
if (autostart(api50) == true) { enable(api50); }
for (member50 in core50) { if (status(member50) == ERROR) {
    stop(member50);
} else {
    start(member50);
} }

process net51;
process db51 { depends_on: net51 };
process api51 { depends_on: net51, db51 };
group core51 = [net51, db51, api51];
if (autostart(api51) == false) { disable(api51); }
for (member51 in core51) { if (status(member51) == RUNNING) {
    stop(member51);
} else {
    start(member51);
} }

process net52;
process db52 { depends_on: net52 };
process api52 { depends_on: net52, db52 };
group core52 = [net52, db52, api52];
if (autostart(api52) == true) { start(api52); }
for (member52 in core52) { if (status(member52) == STOPPED) {
    stop(member52);
} else {
    start(member52);
} }

process net53;
process db53 { depends_on: net53 };
process api53 { depends_on: net53, db53 };
group core53 = [net53, db53, api53];
if (autostart(api53) == false) { stop(api53); }
for (member53 in core53) { if (status(member53) == ERROR) {
    stop(member53);
} else {
    start(member53);
} }

process net54;
process db54 { depends_on: net54 };
process api54 { depends_on: net54, db54 };
group core54 = [net54, db54, api54];
if (autostart(api54) == true) { enable(api54); }
for (member54 in core54) { if (status(member54) == RUNNING) {
    stop(member54);
} else {
    start(member54);
} }

process net55;
process db55 { depends_on: net55 };
process api55 { depends_on: net55, db55 };
group core55 = [net55, db55, api55];
if (autostart(api55) == false) { disable(api55); }
for (member55 in core55) { if (status(member55) == STOPPED) {
    stop(member55);
} else {
    start(member55);
} }

process net56;
process db56 { depends_on: net56 };
process api56 { depends_on: net56, db56 };
group core56 = [net56, db56, api56];
if (autostart(api56) == true) { start(api56); }
for (member56 in core56) { if (status(member56) == ERROR) {
    stop(member56);
} else {
    start(member56);
} }

process net57;
process db57 { depends_on: net57 };
process api57 { depends_on: net57, db57 };
group core57 = [net57, db57, api57];
if (autostart(api57) == false) { stop(api57); }
for (member57 in core57) { if (status(member57) == RUNNING) {
    stop(member57);
} else {
    start(member57);
} }

process net58;
process db58 { depends_on: net58 };
process api58 { depends_on: net58, db58 };
group core58 = [net58, db58, api58];
if (autostart(api58) == true) { enable(api58); }
for (member58 in core58) { if (status(member58) == STOPPED) {
    stop(member58);
} else {
    start(member58);
} }

process net59;
process db59 { depends_on: net59 };
process api59 { depends_on: net59, db59 };
group core59 = [net59, db59, api59];
if (autostart(api59) == false) { disable(api59); }
for (member59 in core59) { if (status(member59) == ERROR) {
    stop(member59);
} else {
    start(member59);
} }

process net60;
process db60 { depends_on: net60 };
process api60 { depends_on: net60, db60 };
group core60 = [net60, db60, api60];
if (autostart(api60) == true) { start(api60); }
for (member60 in core60) { if (status(member60) == RUNNING) {
    stop(member60);
} else {
    start(member60);
} }

process net61;
process db61 { depends_on: net61 };
process api61 { depends_on: net61, db61 };
group core61 = [net61, db61, api61];
if (autostart(api61) == false) { stop(api61); }
for (member61 in core61) { if (status(member61) == STOPPED) {
    stop(member61);
} else {
    start(member61);
} }

process net62;
process db62 { depends_on: net62 };
process api62 { depends_on: net62, db62 };
group core62 = [net62, db62, api62];
if (autostart(api62) == true) { enable(api62); }
for (member62 in core62) { if (status(member62) == ERROR) {
    stop(member62);
} else {
    start(member62);
} }

process net63;
process db63 { depends_on: net63 };
process api63 { depends_on: net63, db63 };
group core63 = [net63, db63, api63];
if (autostart(api63) == false) { disable(api63); }
for (member63 in core63) { if (status(member63) == RUNNING) {
    stop(member63);
} else {
    start(member63);
} }

process net64;
process db64 { depends_on: net64 };
process api64 { depends_on: net64, db64 };
group core64 = [net64, db64, api64];
if (autostart(api64) == true) { start(api64); }
for (member64 in core64) { if (status(member64) == STOPPED) {
    stop(member64);
} else {
    start(member64);
} }

process net65;
process db65 { depends_on: net65 };
process api65 { depends_on: net65, db65 };
group core65 = [net65, db65, api65];
if (autostart(api65) == false) { stop(api65); }
for (member65 in core65) { if (status(member65) == ERROR) {
    stop(member65);
} else {
    start(member65);
} }

process net66;
process db66 { depends_on: net66 };
process api66 { depends_on: net66, db66 };
group core66 = [net66, db66, api66];
if (autostart(api66) == true) { enable(api66); }
for (member66 in core66) { if (status(member66) == RUNNING) {
    stop(member66);
} else {
    start(member66);
} }

process net67;
process db67 { depends_on: net67 };
process api67 { depends_on: net67, db67 };
group core67 = [net67, db67, api67];
if (autostart(api67) == false) { disable(api67); }
for (member67 in core67) { if (status(member67) == STOPPED) {
    stop(member67);
} else {
    start(member67);
} }

process net68;
process db68 { depends_on: net68 };
process api68 { depends_on: net68, db68 };
group core68 = [net68, db68, api68];
if (autostart(api68) == true) { start(api68); }
for (member68 in core68) { if (status(member68) == ERROR) {
    stop(member68);
} else {
    start(member68);
} }

process net69;
process db69 { depends_on: net69 };
process api69 { depends_on: net69, db69 };
group core69 = [net69, db69, api69];
if (autostart(api69) == false) { stop(api69); }
for (member69 in core69) { if (status(member69) == RUNNING) {
    stop(member69);
} else {
    start(member69);
} }

process net70;
process db70 { depends_on: net70 };
process api70 { depends_on: net70, db70 };
group core70 = [net70, db70, api70];
if (autostart(api70) == true) { enable(api70); }
for (member70 in core70) { if (status(member70) == STOPPED) {
    stop(member70);
} else {
    start(member70);
} }

process net71;
process db71 { depends_on: net71 };
process api71 { depends_on: net71, db71 };
group core71 = [net71, db71, api71];
if (autostart(api71) == false) { disable(api71); }
for (member71 in core71) { if (status(member71) == ERROR) {
    stop(member71);
} else {
    start(member71);
} }

process net72;
process db72 { depends_on: net72 };
process api72 { depends_on: net72, db72 };
group core72 = [net72, db72, api72];
if (autostart(api72) == true) { start(api72); }
for (member72 in core72) { if (status(member72) == RUNNING) {
    stop(member72);
} else {
    start(member72);
} }

process net73;
process db73 { depends_on: net73 };
process api73 { depends_on: net73, db73 };
group core73 = [net73, db73, api73];
if (autostart(api73) == false) { stop(api73); }
for (member73 in core73) { if (status(member73) == STOPPED) {
    stop(member73);
} else {
    start(member73);
} }

process net74;
process db74 { depends_on: net74 };
process api74 { depends_on: net74, db74 };
group core74 = [net74, db74, api74];
if (autostart(api74) == true) { enable(api74); }
for (member74 in core74) { if (status(member74) == ERROR) {
    stop(member74);
} else {
    start(member74);
} }

process net75;
process db75 { depends_on: net75 };
process api75 { depends_on: net75, db75 };
group core75 = [net75, db75, api75];
if (autostart(api75) == false) { disable(api75); }
for (member75 in core75) { if (status(member75) == RUNNING) {
    stop(member75);
} else {
    start(member75);
} }

process net76;
process db76 { depends_on: net76 };
process api76 { depends_on: net76, db76 };
group core76 = [net76, db76, api76];
if (autostart(api76) == true) { start(api76); }
for (member76 in core76) { if (status(member76) == STOPPED) {
    stop(member76);
} else {
    start(member76);
} }

process net77;
process db77 { depends_on: net77 };
process api77 { depends_on: net77, db77 };
group core77 = [net77, db77, api77];
if (autostart(api77) == false) { stop(api77); }
for (member77 in core77) { if (status(member77) == ERROR) {
    stop(member77);
} else {
    start(member77);
} }

process net78;
process db78 { depends_on: net78 };
process api78 { depends_on: net78, db78 };
group core78 = [net78, db78, api78];
if (autostart(api78) == true) { enable(api78); }
for (member78 in core78) { if (status(member78) == RUNNING) {
    stop(member78);
} else {
    start(member78);
} }

process net79;
process db79 { depends_on: net79 };
process api79 { depends_on: net79, db79 };
group core79 = [net79, db79, api79];
if (autostart(api79) == false) { disable(api79); }
for (member79 in core79) { if (status(member79) == STOPPED) {
    stop(member79);
} else {
    start(member79);
} }

process net80;
process db80 { depends_on: net80 };
process api80 { depends_on: net80, db80 };
group core80 = [net80, db80, api80];
if (autostart(api80) == true) { start(api80); }
for (member80 in core80) { if (status(member80) == ERROR) {
    stop(member80);
} else {
    start(member80);
} }

process net81;
process db81 { depends_on: net81 };
process api81 { depends_on: net81, db81 };
group core81 = [net81, db81, api81];
if (autostart(api81) == false) { stop(api81); }
for (member81 in core81) { if (status(member81) == RUNNING) {
    stop(member81);
} else {
    start(member81);
} }

process net82;
process db82 { depends_on: net82 };
process api82 { depends_on: net82, db82 };
group core82 = [net82, db82, api82];
if (autostart(api82) == true) { enable(api82); }
for (member82 in core82) { if (status(member82) == STOPPED) {
    stop(member82);
} else {
    start(member82);
} }

process net83;
process db83 { depends_on: net83 };
process api83 { depends_on: net83, db83 };
group core83 = [net83, db83, api83];
if (autostart(api83) == false) { disable(api83); }
for (member83 in core83) { if (status(member83) == ERROR) {
    stop(member83);
} else {
    start(member83);
} }

process net84;
process db84 { depends_on: net84 };
process api84 { depends_on: net84, db84 };
group core84 = [net84, db84, api84];
if (autostart(api84) == true) { start(api84); }
for (member84 in core84) { if (status(member84) == RUNNING) {
    stop(member84);
} else {
    start(member84);
} }

process net85;
process db85 { depends_on: net85 };
process api85 { depends_on: net85, db85 };
group core85 = [net85, db85, api85];
if (autostart(api85) == false) { stop(api85); }
for (member85 in core85) { if (status(member85) == STOPPED) {
    stop(member85);
} else {
    start(member85);
} }

process net86;
process db86 { depends_on: net86 };
process api86 { depends_on: net86, db86 };
group core86 = [net86, db86, api86];
if (autostart(api86) == true) { enable(api86); }
for (member86 in core86) { if (status(member86) == ERROR) {
    stop(member86);
} else {
    start(member86);
} }

process net87;
process db87 { depends_on: net87 };
process api87 { depends_on: net87, db87 };
group core87 = [net87, db87, api87];
if (autostart(api87) == false) { disable(api87); }
for (member87 in core87) { if (status(member87) == RUNNING) {
    stop(member87);
} else {
    start(member87);
} }

process net88;
process db88 { depends_on: net88 };
process api88 { depends_on: net88, db88 };
group core88 = [net88, db88, api88];
if (autostart(api88) == true) { start(api88); }
for (member88 in core88) { if (status(member88) == STOPPED) {
    stop(member88);
} else {
    start(member88);
} }

process net89;
process db89 { depends_on: net89 };
process api89 { depends_on: net89, db89 };
group core89 = [net89, db89, api89];
if (autostart(api89) == false) { stop(api89); }
for (member89 in core89) { if (status(member89) == ERROR) {
    stop(member89);
} else {
    start(member89);
} }

process net90;
process db90 { depends_on: net90 };
process api90 { depends_on: net90, db90 };
group core90 = [net90, db90, api90];
if (autostart(api90) == true) { enable(api90); }
for (member90 in core90) { if (status(member90) == RUNNING) {
    stop(member90);
} else {
    start(member90);
} }

process net91;
process db91 { depends_on: net91 };
process api91 { depends_on: net91, db91 };
group core91 = [net91, db91, api91];
if (autostart(api91) == false) { disable(api91); }
for (member91 in core91) { if (status(member91) == STOPPED) {
    stop(member91);
} else {
    start(member91);
} }

process net92;
process db92 { depends_on: net92 };
process api92 { depends_on: net92, db92 };
group core92 = [net92, db92, api92];
if (autostart(api92) == true) { start(api92); }
for (member92 in core92) { if (status(member92) == ERROR) {
    stop(member92);
} else {
    start(member92);
} }

process net93;
process db93 { depends_on: net93 };
process api93 { depends_on: net93, db93 };
group core93 = [net93, db93, api93];
if (autostart(api93) == false) { stop(api93); }
for (member93 in core93) { if (status(member93) == RUNNING) {
    stop(member93);
} else {
    start(member93);
} }

process net94;
process db94 { depends_on: net94 };
process api94 { depends_on: net94, db94 };
group core94 = [net94, db94, api94];
if (autostart(api94) == true) { enable(api94); }
for (member94 in core94) { if (status(member94) == STOPPED) {
    stop(member94);
} else {
    start(member94);
} }

process net95;
process db95 { depends_on: net95 };
process api95 { depends_on: net95, db95 };
group core95 = [net95, db95, api95];
if (autostart(api95) == false) { disable(api95); }
for (member95 in core95) { if (status(member95) == ERROR) {
    stop(member95);
} else {
    start(member95);
} }

process net96;
process db96 { depends_on: net96 };
process api96 { depends_on: net96, db96 };
group core96 = [net96, db96, api96];
if (autostart(api96) == true) { start(api96); }
for (member96 in core96) { if (status(member96) == RUNNING) {
    stop(member96);
} else {
    start(member96);
} }

process net97;
process db97 { depends_on: net97 };
process api97 { depends_on: net97, db97 };
group core97 = [net97, db97, api97];
if (autostart(api97) == false) { stop(api97); }
for (member97 in core97) { if (status(member97) == STOPPED) {
    stop(member97);
} else {
    start(member97);
} }

process net98;
process db98 { depends_on: net98 };
process api98 { depends_on: net98, db98 };
group core98 = [net98, db98, api98];
if (autostart(api98) == true) { enable(api98); }
for (member98 in core98) { if (status(member98) == ERROR) {
    stop(member98);
} else {
    start(member98);
} }

process net99;
process db99 { depends_on: net99 };
process api99 { depends_on: net99, db99 };
group core99 = [net99, db99, api99];
if (autostart(api99) == false) { disable(api99); }
for (member99 in core99) { if (status(member99) == RUNNING) {
    stop(member99);
} else {
    start(member99);
} }

process net100;
process db100 { depends_on: net100 };
process api100 { depends_on: net100, db100 };
group core100 = [net100, db100, api100];
if (autostart(api100) == true) { start(api100); }
for (member100 in core100) { if (status(member100) == STOPPED) {
    stop(member100);
} else {
    start(member100);
} }

process net101;
process db101 { depends_on: net101 };
process api101 { depends_on: net101, db101 };
group core101 = [net101, db101, api101];
if (autostart(api101) == false) { stop(api101); }
for (member101 in core101) { if (status(member101) == ERROR) {
    stop(member101);
} else {
    start(member101);
} }

process net102;
process db102 { depends_on: net102 };
process api102 { depends_on: net102, db102 };
group core102 = [net102, db102, api102];
if (autostart(api102) == true) { enable(api102); }
for (member102 in core102) { if (status(member102) == RUNNING) {
    stop(member102);
} else {
    start(member102);
} }

process net103;
process db103 { depends_on: net103 };
process api103 { depends_on: net103, db103 };
group core103 = [net103, db103, api103];
if (autostart(api103) == false) { disable(api103); }
for (member103 in core103) { if (status(member103) == STOPPED) {
    stop(member103);
} else {
    start(member103);
} }

process net104;
process db104 { depends_on: net104 };
process api104 { depends_on: net104, db104 };
group core104 = [net104, db104, api104];
if (autostart(api104) == true) { start(api104); }
for (member104 in core104) { if (status(member104) == ERROR) {
    stop(member104);
} else {
    start(member104);
} }

process net105;
process db105 { depends_on: net105 };
process api105 { depends_on: net105, db105 };
group core105 = [net105, db105, api105];
if (autostart(api105) == false) { stop(api105); }
for (member105 in core105) { if (status(member105) == RUNNING) {
    stop(member105);
} else {
    start(member105);
} }

process net106;
process db106 { depends_on: net106 };
process api106 { depends_on: net106, db106 };
group core106 = [net106, db106, api106];
if (autostart(api106) == true) { enable(api106); }
for (member106 in core106) { if (status(member106) == STOPPED) {
    stop(member106);
} else {
    start(member106);
} }

process net107;
process db107 { depends_on: net107 };
process api107 { depends_on: net107, db107 };
group core107 = [net107, db107, api107];
if (autostart(api107) == false) { disable(api107); }
for (member107 in core107) { if (status(member107) == ERROR) {
    stop(member107);
} else {
    start(member107);
} }

process net108;
process db108 { depends_on: net108 };
process api108 { depends_on: net108, db108 };
group core108 = [net108, db108, api108];
if (autostart(api108) == true) { start(api108); }
for (member108 in core108) { if (status(member108) == RUNNING) {
    stop(member108);
} else {
    start(member108);
} }

process net109;
process db109 { depends_on: net109 };
process api109 { depends_on: net109, db109 };
group core109 = [net109, db109, api109];
if (autostart(api109) == false) { stop(api109); }
for (member109 in core109) { if (status(member109) == STOPPED) {
    stop(member109);
} else {
    start(member109);
} }

process net110;
process db110 { depends_on: net110 };
process api110 { depends_on: net110, db110 };
group core110 = [net110, db110, api110];
if (autostart(api110) == true) { enable(api110); }
for (member110 in core110) { if (status(member110) == ERROR) {
    stop(member110);
} else {
    start(member110);
} }

process net111;
process db111 { depends_on: net111 };
process api111 { depends_on: net111, db111 };
group core111 = [net111, db111, api111];
if (autostart(api111) == false) { disable(api111); }
for (member111 in core111) { if (status(member111) == RUNNING) {
    stop(member111);
} else {
    start(member111);
} }

process net112;
process db112 { depends_on: net112 };
process api112 { depends_on: net112, db112 };
group core112 = [net112, db112, api112];
if (autostart(api112) == true) { start(api112); }
for (member112 in core112) { if (status(member112) == STOPPED) {
    stop(member112);
} else {
    start(member112);
} }

process net113;
process db113 { depends_on: net113 };
process api113 { depends_on: net113, db113 };
group core113 = [net113, db113, api113];
if (autostart(api113) == false) { stop(api113); }
for (member113 in core113) { if (status(member113) == ERROR) {
    stop(member113);
} else {
    start(member113);
} }

process net114;
process db114 { depends_on: net114 };
process api114 { depends_on: net114, db114 };
group core114 = [net114, db114, api114];
if (autostart(api114) == true) { enable(api114); }
for (member114 in core114) { if (status(member114) == RUNNING) {
    stop(member114);
} else {
    start(member114);
} }

process net115;
process db115 { depends_on: net115 };
process api115 { depends_on: net115, db115 };
group core115 = [net115, db115, api115];
if (autostart(api115) == false) { disable(api115); }
for (member115 in core115) { if (status(member115) == STOPPED) {
    stop(member115);
} else {
    start(member115);
} }

process net116;
process db116 { depends_on: net116 };
process api116 { depends_on: net116, db116 };
group core116 = [net116, db116, api116];
if (autostart(api116) == true) { start(api116); }
for (member116 in core116) { if (status(member116) == ERROR) {
    stop(member116);
} else {
    start(member116);
} }

process net117;
process db117 { depends_on: net117 };
process api117 { depends_on: net117, db117 };
group core117 = [net117, db117, api117];
if (autostart(api117) == false) { stop(api117); }
for (member117 in core117) { if (status(member117) == RUNNING) {
    stop(member117);
} else {
    start(member117);
} }

process net118;
process db118 { depends_on: net118 };
process api118 { depends_on: net118, db118 };
group core118 = [net118, db118, api118];
if (autostart(api118) == true) { enable(api118); }
for (member118 in core118) { if (status(member118) == STOPPED) {
    stop(member118);
} else {
    start(member118);
} }

process net119;
process db119 { depends_on: net119 };
process api119 { depends_on: net119, db119 };
group core119 = [net119, db119, api119];
if (autostart(api119) == false) { disable(api119); }
for (member119 in core119) { if (status(member119) == ERROR) {
    stop(member119);
} else {
    start(member119);
} }

process net120;
process db120 { depends_on: net120 };
process api120 { depends_on: net120, db120 };
group core120 = [net120, db120, api120];
if (autostart(api120) == true) { start(api120); }
for (member120 in core120) { if (status(member120) == RUNNING) {
    stop(member120);
} else {
    start(member120);
} }

process net121;
process db121 { depends_on: net121 };
process api121 { depends_on: net121, db121 };
group core121 = [net121, db121, api121];
if (autostart(api121) == false) { stop(api121); }
for (member121 in core121) { if (status(member121) == STOPPED) {
    stop(member121);
} else {
    start(member121);
} }

process net122;
process db122 { depends_on: net122 };
process api122 { depends_on: net122, db122 };
group core122 = [net122, db122, api122];
if (autostart(api122) == true) { enable(api122); }
for (member122 in core122) { if (status(member122) == ERROR) {
    stop(member122);
} else {
    start(member122);
} }

process net123;
process db123 { depends_on: net123 };
process api123 { depends_on: net123, db123 };
group core123 = [net123, db123, api123];
if (autostart(api123) == false) { disable(api123); }
for (member123 in core123) { if (status(member123) == RUNNING) {
    stop(member123);
} else {
    start(member123);
} }

process net124;
process db124 { depends_on: net124 };
process api124 { depends_on: net124, db124 };
group core124 = [net124, db124, api124];
if (autostart(api124) == true) { start(api124); }
for (member124 in core124) { if (status(member124) == STOPPED) {
    stop(member124);
} else {
    start(member124);
} }

process net125;
process db125 { depends_on: net125 };
process api125 { depends_on: net125, db125 };
group core125 = [net125, db125, api125];
if (autostart(api125) == false) { stop(api125); }
for (member125 in core125) { if (status(member125) == ERROR) {
    stop(member125);
} else {
    start(member125);
} }

process net126;
process db126 { depends_on: net126 };
process api126 { depends_on: net126, db126 };
group core126 = [net126, db126, api126];
if (autostart(api126) == true) { enable(api126); }
for (member126 in core126) { if (status(member126) == RUNNING) {
    stop(member126);
} else {
    start(member126);
} }

process net127;
process db127 { depends_on: net127 };
process api127 { depends_on: net127, db127 };
group core127 = [net127, db127, api127];
if (autostart(api127) == false) { disable(api127); }
for (member127 in core127) { if (status(member127) == STOPPED) {
    stop(member127);
} else {
    start(member127);
} }

process net128;
process db128 { depends_on: net128 };
process api128 { depends_on: net128, db128 };
group core128 = [net128, db128, api128];
if (autostart(api128) == true) { start(api128); }
for (member128 in core128) { if (status(member128) == ERROR) {
    stop(member128);
} else {
    start(member128);
} }

process net129;
process db129 { depends_on: net129 };
process api129 { depends_on: net129, db129 };
group core129 = [net129, db129, api129];
if (autostart(api129) == false) { stop(api129); }
for (member129 in core129) { if (status(member129) == RUNNING) {
    stop(member129);
} else {
    start(member129);
} }

process net130;
process db130 { depends_on: net130 };
process api130 { depends_on: net130, db130 };
group core130 = [net130, db130, api130];
if (autostart(api130) == true) { enable(api130); }
for (member130 in core130) { if (status(member130) == STOPPED) {
    stop(member130);
} else {
    start(member130);
} }

process net131;
process db131 { depends_on: net131 };
process api131 { depends_on: net131, db131 };
group core131 = [net131, db131, api131];
if (autostart(api131) == false) { disable(api131); }
for (member131 in core131) { if (status(member131) == ERROR) {
    stop(member131);
} else {
    start(member131);
} }

process net132;
process db132 { depends_on: net132 };
process api132 { depends_on: net132, db132 };
group core132 = [net132, db132, api132];
if (autostart(api132) == true) { start(api132); }
for (member132 in core132) { if (status(member132) == RUNNING) {
    stop(member132);
} else {
    start(member132);
} }

process net133;
process db133 { depends_on: net133 };
process api133 { depends_on: net133, db133 };
group core133 = [net133, db133, api133];
if (autostart(api133) == false) { stop(api133); }
for (member133 in core133) { if (status(member133) == STOPPED) {
    stop(member133);
} else {
    start(member133);
} }

process net134;
process db134 { depends_on: net134 };
process api134 { depends_on: net134, db134 };
group core134 = [net134, db134, api134];
if (autostart(api134) == true) { enable(api134); }
for (member134 in core134) { if (status(member134) == ERROR) {
    stop(member134);
} else {
    start(member134);
} }

process net135;
process db135 { depends_on: net135 };
process api135 { depends_on: net135, db135 };
group core135 = [net135, db135, api135];
if (autostart(api135) == false) { disable(api135); }
for (member135 in core135) { if (status(member135) == RUNNING) {
    stop(member135);
} else {
    start(member135);
} }

process net136;
process db136 { depends_on: net136 };
process api136 { depends_on: net136, db136 };
group core136 = [net136, db136, api136];
if (autostart(api136) == true) { start(api136); }
for (member136 in core136) { if (status(member136) == STOPPED) {
    stop(member136);
} else {
    start(member136);
} }

process net137;
process db137 { depends_on: net137 };
process api137 { depends_on: net137, db137 };
group core137 = [net137, db137, api137];
if (autostart(api137) == false) { stop(api137); }
for (member137 in core137) { if (status(member137) == ERROR) {
    stop(member137);
} else {
    start(member137);
} }

process net138;
process db138 { depends_on: net138 };
process api138 { depends_on: net138, db138 };
group core138 = [net138, db138, api138];
if (autostart(api138) == true) { enable(api138); }
for (member138 in core138) { if (status(member138) == RUNNING) {
    stop(member138);
} else {
    start(member138);
} }

process net139;
process db139 { depends_on: net139 };
process api139 { depends_on: net139, db139 };
group core139 = [net139, db139, api139];
if (autostart(api139) == false) { disable(api139); }
for (member139 in core139) { if (status(member139) == STOPPED) {
    stop(member139);
} else {
    start(member139);
} }

process net140;
process db140 { depends_on: net140 };
process api140 { depends_on: net140, db140 };
group core140 = [net140, db140, api140];
if (autostart(api140) == true) { start(api140); }
for (member140 in core140) { if (status(member140) == ERROR) {
    stop(member140);
} else {
    start(member140);
} }

process net141;
process db141 { depends_on: net141 };
process api141 { depends_on: net141, db141 };
group core141 = [net141, db141, api141];
if (autostart(api141) == false) { stop(api141); }
for (member141 in core141) { if (status(member141) == RUNNING) {
    stop(member141);
} else {
    start(member141);
} }

process net142;
process db142 { depends_on: net142 };
process api142 { depends_on: net142, db142 };
group core142 = [net142, db142, api142];
if (autostart(api142) == true) { enable(api142); }
for (member142 in core142) { if (status(member142) == STOPPED) {
    stop(member142);
} else {
    start(member142);
} }

process net143;
process db143 { depends_on: net143 };
process api143 { depends_on: net143, db143 };
group core143 = [net143, db143, api143];
if (autostart(api143) == false) { disable(api143); }
for (member143 in core143) { if (status(member143) == ERROR) {
    stop(member143);
} else {
    start(member143);
} }

process net144;
process db144 { depends_on: net144 };
process api144 { depends_on: net144, db144 };
group core144 = [net144, db144, api144];
if (autostart(api144) == true) { start(api144); }
for (member144 in core144) { if (status(member144) == RUNNING) {
    stop(member144);
} else {
    start(member144);
} }

process net145;
process db145 { depends_on: net145 };
process api145 { depends_on: net145, db145 };
group core145 = [net145, db145, api145];
if (autostart(api145) == false) { stop(api145); }
for (member145 in core145) { if (status(member145) == STOPPED) {
    stop(member145);
} else {
    start(member145);
} }

process net146;
process db146 { depends_on: net146 };
process api146 { depends_on: net146, db146 };
group core146 = [net146, db146, api146];
if (autostart(api146) == true) { enable(api146); }
for (member146 in core146) { if (status(member146) == ERROR) {
    stop(member146);
} else {
    start(member146);
} }

process net147;
process db147 { depends_on: net147 };
process api147 { depends_on: net147, db147 };
group core147 = [net147, db147, api147];
if (autostart(api147) == false) { disable(api147); }
for (member147 in core147) { if (status(member147) == RUNNING) {
    stop(member147);
} else {
    start(member147);
} }

process net148;
process db148 { depends_on: net148 };
process api148 { depends_on: net148, db148 };
group core148 = [net148, db148, api148];
if (autostart(api148) == true) { start(api148); }
for (member148 in core148) { if (status(member148) == STOPPED) {
    stop(member148);
} else {
    start(member148);
} }

process net149;
process db149 { depends_on: net149 };
process api149 { depends_on: net149, db149 };
group core149 = [net149, db149, api149];
if (autostart(api149) == false) { stop(api149); }
for (member149 in core149) { if (status(member149) == ERROR) {
    stop(member149);
} else {
    start(member149);
} }

process net150;
process db150 { depends_on: net150 };
process api150 { depends_on: net150, db150 };
group core150 = [net150, db150, api150];
if (autostart(api150) == true) { enable(api150); }
for (member150 in core150) { if (status(member150) == RUNNING) {
    stop(member150);
} else {
    start(member150);
} }

process net151;
process db151 { depends_on: net151 };
process api151 { depends_on: net151, db151 };
group core151 = [net151, db151, api151];
if (autostart(api151) == false) { disable(api151); }
for (member151 in core151) { if (status(member151) == STOPPED) {
    stop(member151);
} else {
    start(member151);
} }

process net152;
process db152 { depends_on: net152 };
process api152 { depends_on: net152, db152 };
group core152 = [net152, db152, api152];
if (autostart(api152) == true) { start(api152); }
for (member152 in core152) { if (status(member152) == ERROR) {
    stop(member152);
} else {
    start(member152);
} }

process net153;
process db153 { depends_on: net153 };
process api153 { depends_on: net153, db153 };
group core153 = [net153, db153, api153];
if (autostart(api153) == false) { stop(api153); }
for (member153 in core153) { if (status(member153) == RUNNING) {
    stop(member153);
} else {
    start(member153);
} }

process net154;
process db154 { depends_on: net154 };
process api154 { depends_on: net154, db154 };
group core154 = [net154, db154, api154];
if (autostart(api154) == true) { enable(api154); }
for (member154 in core154) { if (status(member154) == STOPPED) {
    stop(member154);
} else {
    start(member154);
} }

process net155;
process db155 { depends_on: net155 };
process api155 { depends_on: net155, db155 };
group core155 = [net155, db155, api155];
if (autostart(api155) == false) { disable(api155); }
for (member155 in core155) { if (status(member155) == ERROR) {
    stop(member155);
} else {
    start(member155);
} }

process net156;
process db156 { depends_on: net156 };
process api156 { depends_on: net156, db156 };
group core156 = [net156, db156, api156];
if (autostart(api156) == true) { start(api156); }
for (member156 in core156) { if (status(member156) == RUNNING) {
    stop(member156);
} else {
    start(member156);
} }

process net157;
process db157 { depends_on: net157 };
process api157 { depends_on: net157, db157 };
group core157 = [net157, db157, api157];
if (autostart(api157) == false) { stop(api157); }
for (member157 in core157) { if (status(member157) == STOPPED) {
    stop(member157);
} else {
    start(member157);
} }

process net158;
process db158 { depends_on: net158 };
process api158 { depends_on: net158, db158 };
group core158 = [net158, db158, api158];
if (autostart(api158) == true) { enable(api158); }
for (member158 in core158) { if (status(member158) == ERROR) {
    stop(member158);
} else {
    start(member158);
} }

process net159;
process db159 { depends_on: net159 };
process api159 { depends_on: net159, db159 };
group core159 = [net159, db159, api159];
if (autostart(api159) == false) { disable(api159); }
for (member159 in core159) { if (status(member159) == RUNNING) {
    stop(member159);
} else {
    start(member159);
} }

process net160;
process db160 { depends_on: net160 };
process api160 { depends_on: net160, db160 };
group core160 = [net160, db160, api160];
if (autostart(api160) == true) { start(api160); }
for (member160 in core160) { if (status(member160) == STOPPED) {
    stop(member160);
} else {
    start(member160);
} }

process net161;
process db161 { depends_on: net161 };
process api161 { depends_on: net161, db161 };
group core161 = [net161, db161, api161];
if (autostart(api161) == false) { stop(api161); }
for (member161 in core161) { if (status(member161) == ERROR) {
    stop(member161);
} else {
    start(member161);
} }

process net162;
process db162 { depends_on: net162 };
process api162 { depends_on: net162, db162 };
group core162 = [net162, db162, api162];
if (autostart(api162) == true) { enable(api162); }
for (member162 in core162) { if (status(member162) == RUNNING) {
    stop(member162);
} else {
    start(member162);
} }

process net163;
process db163 { depends_on: net163 };
process api163 { depends_on: net163, db163 };
group core163 = [net163, db163, api163];
if (autostart(api163) == false) { disable(api163); }
for (member163 in core163) { if (status(member163) == STOPPED) {
    stop(member163);
} else {
    start(member163);
} }

process net164;
process db164 { depends_on: net164 };
process api164 { depends_on: net164, db164 };
group core164 = [net164, db164, api164];
if (autostart(api164) == true) { start(api164); }
for (member164 in core164) { if (status(member164) == ERROR) {
    stop(member164);
} else {
    start(member164);
} }

process net165;
process db165 { depends_on: net165 };
process api165 { depends_on: net165, db165 };
group core165 = [net165, db165, api165];
if (autostart(api165) == false) { stop(api165); }
for (member165 in core165) { if (status(member165) == RUNNING) {
    stop(member165);
} else {
    start(member165);
} }

process net166;
process db166 { depends_on: net166 };
process api166 { depends_on: net166, db166 };
group core166 = [net166, db166, api166];
if (autostart(api166) == true) { enable(api166); }
for (member166 in core166) { if (status(member166) == STOPPED) {
    stop(member166);
} else {
    start(member166);
} }

process net167;
process db167 { depends_on: net167 };
process api167 { depends_on: net167, db167 };
group core167 = [net167, db167, api167];
if (autostart(api167) == false) { disable(api167); }
for (member167 in core167) { if (status(member167) == ERROR) {
    stop(member167);
} else {
    start(member167);
} }

process net168;
process db168 { depends_on: net168 };
process api168 { depends_on: net168, db168 };
group core168 = [net168, db168, api168];
if (autostart(api168) == true) { start(api168); }
for (member168 in core168) { if (status(member168) == RUNNING) {
    stop(member168);
} else {
    start(member168);
} }

process net169;
process db169 { depends_on: net169 };
process api169 { depends_on: net169, db169 };
group core169 = [net169, db169, api169];
if (autostart(api169) == false) { stop(api169); }
for (member169 in core169) { if (status(member169) == STOPPED) {
    stop(member169);
} else {
    start(member169);
} }

process net170;
process db170 { depends_on: net170 };
process api170 { depends_on: net170, db170 };
group core170 = [net170, db170, api170];
if (autostart(api170) == true) { enable(api170); }
for (member170 in core170) { if (status(member170) == ERROR) {
    stop(member170);
} else {
    start(member170);
} }

process net171;
process db171 { depends_on: net171 };
process api171 { depends_on: net171, db171 };
group core171 = [net171, db171, api171];
if (autostart(api171) == false) { disable(api171); }
for (member171 in core171) { if (status(member171) == RUNNING) {
    stop(member171);
} else {
    start(member171);
} }

process net172;
process db172 { depends_on: net172 };
process api172 { depends_on: net172, db172 };
group core172 = [net172, db172, api172];
if (autostart(api172) == true) { start(api172); }
for (member172 in core172) { if (status(member172) == STOPPED) {
    stop(member172);
} else {
    start(member172);
} }

process net173;
process db173 { depends_on: net173 };
process api173 { depends_on: net173, db173 };
group core173 = [net173, db173, api173];
if (autostart(api173) == false) { stop(api173); }
for (member173 in core173) { if (status(member173) == ERROR) {
    stop(member173);
} else {
    start(member173);
} }

process net174;
process db174 { depends_on: net174 };
process api174 { depends_on: net174, db174 };
group core174 = [net174, db174, api174];
if (autostart(api174) == true) { enable(api174); }
for (member174 in core174) { if (status(member174) == RUNNING) {
    stop(member174);
} else {
    start(member174);
} }

process net175;
process db175 { depends_on: net175 };
process api175 { depends_on: net175, db175 };
group core175 = [net175, db175, api175];
if (autostart(api175) == false) { disable(api175); }
for (member175 in core175) { if (status(member175) == STOPPED) {
    stop(member175);
} else {
    start(member175);
} }

process net176;
process db176 { depends_on: net176 };
process api176 { depends_on: net176, db176 };
group core176 = [net176, db176, api176];
if (autostart(api176) == true) { start(api176); }
for (member176 in core176) { if (status(member176) == ERROR) {
    stop(member176);
} else {
    start(member176);
} }

process net177;
process db177 { depends_on: net177 };
process api177 { depends_on: net177, db177 };
group core177 = [net177, db177, api177];
if (autostart(api177) == false) { stop(api177); }
for (member177 in core177) { if (status(member177) == RUNNING) {
    stop(member177);
} else {
    start(member177);
} }

process net178;
process db178 { depends_on: net178 };
process api178 { depends_on: net178, db178 };
group core178 = [net178, db178, api178];
if (autostart(api178) == true) { enable(api178); }
for (member178 in core178) { if (status(member178) == STOPPED) {
    stop(member178);
} else {
    start(member178);
} }

process net179;
process db179 { depends_on: net179 };
process api179 { depends_on: net179, db179 };
group core179 = [net179, db179, api179];
if (autostart(api179) == false) { disable(api179); }
for (member179 in core179) { if (status(member179) == ERROR) {
    stop(member179);
} else {
    start(member179);
} }

process net180;
process db180 { depends_on: net180 };
process api180 { depends_on: net180, db180 };
group core180 = [net180, db180, api180];
if (autostart(api180) == true) { start(api180); }
for (member180 in core180) { if (status(member180) == RUNNING) {
    stop(member180);
} else {
    start(member180);
} }

process net181;
process db181 { depends_on: net181 };
process api181 { depends_on: net181, db181 };
group core181 = [net181, db181, api181];
if (autostart(api181) == false) { stop(api181); }
for (member181 in core181) { if (status(member181) == STOPPED) {
    stop(member181);
} else {
    start(member181);
} }

process net182;
process db182 { depends_on: net182 };
process api182 { depends_on: net182, db182 };
group core182 = [net182, db182, api182];
if (autostart(api182) == true) { enable(api182); }
for (member182 in core182) { if (status(member182) == ERROR) {
    stop(member182);
} else {
    start(member182);
} }

process net183;
process db183 { depends_on: net183 };
process api183 { depends_on: net183, db183 };
group core183 = [net183, db183, api183];
if (autostart(api183) == false) { disable(api183); }
for (member183 in core183) { if (status(member183) == RUNNING) {
    stop(member183);
} else {
    start(member183);
} }

process net184;
process db184 { depends_on: net184 };
process api184 { depends_on: net184, db184 };
group core184 = [net184, db184, api184];
if (autostart(api184) == true) { start(api184); }
for (member184 in core184) { if (status(member184) == STOPPED) {
    stop(member184);
} else {
    start(member184);
} }

process net185;
process db185 { depends_on: net185 };
process api185 { depends_on: net185, db185 };
group core185 = [net185, db185, api185];
if (autostart(api185) == false) { stop(api185); }
for (member185 in core185) { if (status(member185) == ERROR) {
    stop(member185);
} else {
    start(member185);
} }

process net186;
process db186 { depends_on: net186 };
process api186 { depends_on: net186, db186 };
group core186 = [net186, db186, api186];
if (autostart(api186) == true) { enable(api186); }
for (member186 in core186) { if (status(member186) == RUNNING) {
    stop(member186);
} else {
    start(member186);
} }

process net187;
process db187 { depends_on: net187 };
process api187 { depends_on: net187, db187 };
group core187 = [net187, db187, api187];
if (autostart(api187) == false) { disable(api187); }
for (member187 in core187) { if (status(member187) == STOPPED) {
    stop(member187);
} else {
    start(member187);
} }

process net188;
process db188 { depends_on: net188 };
process api188 { depends_on: net188, db188 };
group core188 = [net188, db188, api188];
if (autostart(api188) == true) { start(api188); }
for (member188 in core188) { if (status(member188) == ERROR) {
    stop(member188);
} else {
    start(member188);
} }

process net189;
process db189 { depends_on: net189 };
process api189 { depends_on: net189, db189 };
group core189 = [net189, db189, api189];
if (autostart(api189) == false) { stop(api189); }
for (member189 in core189) { if (status(member189) == RUNNING) {
    stop(member189);
} else {
    start(member189);
} }

process net190;
process db190 { depends_on: net190 };
process api190 { depends_on: net190, db190 };
group core190 = [net190, db190, api190];
if (autostart(api190) == true) { enable(api190); }
for (member190 in core190) { if (status(member190) == STOPPED) {
    stop(member190);
} else {
    start(member190);
} }

process net191;
process db191 { depends_on: net191 };
process api191 { depends_on: net191, db191 };
group core191 = [net191, db191, api191];
if (autostart(api191) == false) { disable(api191); }
for (member191 in core191) { if (status(member191) == ERROR) {
    stop(member191);
} else {
    start(member191);
} }

process net192;
process db192 { depends_on: net192 };
process api192 { depends_on: net192, db192 };
group core192 = [net192, db192, api192];
if (autostart(api192) == true) { start(api192); }
for (member192 in core192) { if (status(member192) == RUNNING) {
    stop(member192);
} else {
    start(member192);
} }

process net193;
process db193 { depends_on: net193 };
process api193 { depends_on: net193, db193 };
group core193 = [net193, db193, api193];
if (autostart(api193) == false) { stop(api193); }
for (member193 in core193) { if (status(member193) == STOPPED) {
    stop(member193);
} else {
    start(member193);
} }

process net194;
process db194 { depends_on: net194 };
process api194 { depends_on: net194, db194 };
group core194 = [net194, db194, api194];
if (autostart(api194) == true) { enable(api194); }
for (member194 in core194) { if (status(member194) == ERROR) {
    stop(member194);
} else {
    start(member194);
} }

process net195;
process db195 { depends_on: net195 };
process api195 { depends_on: net195, db195 };
group core195 = [net195, db195, api195];
if (autostart(api195) == false) { disable(api195); }
for (member195 in core195) { if (status(member195) == RUNNING) {
    stop(member195);
} else {
    start(member195);
} }

process net196;
process db196 { depends_on: net196 };
process api196 { depends_on: net196, db196 };
group core196 = [net196, db196, api196];
if (autostart(api196) == true) { start(api196); }
for (member196 in core196) { if (status(member196) == STOPPED) {
    stop(member196);
} else {
    start(member196);
} }

process net197;
process db197 { depends_on: net197 };
process api197 { depends_on: net197, db197 };
group core197 = [net197, db197, api197];
if (autostart(api197) == false) { stop(api197); }
for (member197 in core197) { if (status(member197) == ERROR) {
    stop(member197);
} else {
    start(member197);
} }

process net198;
process db198 { depends_on: net198 };
process api198 { depends_on: net198, db198 };
group core198 = [net198, db198, api198];
if (autostart(api198) == true) { enable(api198); }
for (member198 in core198) { if (status(member198) == RUNNING) {
    stop(member198);
} else {
    start(member198);
} }

process net199;
process db199 { depends_on: net199 };
process api199 { depends_on: net199, db199 };
group core199 = [net199, db199, api199];
if (autostart(api199) == false) { disable(api199); }
for (member199 in core199) { if (status(member199) == STOPPED) {
    stop(member199);
} else {
    start(member199);
} }

process net200;
process db200 { depends_on: net200 };
process api200 { depends_on: net200, db200 };
group core200 = [net200, db200, api200];
if (autostart(api200) == true) { start(api200); }
for (member200 in core200) { if (status(member200) == ERROR) {
    stop(member200);
} else {
    start(member200);
} }

process net201;
process db201 { depends_on: net201 };
process api201 { depends_on: net201, db201 };
group core201 = [net201, db201, api201];
if (autostart(api201) == false) { stop(api201); }
for (member201 in core201) { if (status(member201) == RUNNING) {
    stop(member201);
} else {
    start(member201);
} }

process net202;
process db202 { depends_on: net202 };
process api202 { depends_on: net202, db202 };
group core202 = [net202, db202, api202];
if (autostart(api202) == true) { enable(api202); }
for (member202 in core202) { if (status(member202) == STOPPED) {
    stop(member202);
} else {
    start(member202);
} }

process net203;
process db203 { depends_on: net203 };
process api203 { depends_on: net203, db203 };
group core203 = [net203, db203, api203];
if (autostart(api203) == false) { disable(api203); }
for (member203 in core203) { if (status(member203) == ERROR) {
    stop(member203);
} else {
    start(member203);
} }

process net204;
process db204 { depends_on: net204 };
process api204 { depends_on: net204, db204 };
group core204 = [net204, db204, api204];
if (autostart(api204) == true) { start(api204); }
for (member204 in core204) { if (status(member204) == RUNNING) {
    stop(member204);
} else {
    start(member204);
} }

process net205;
process db205 { depends_on: net205 };
process api205 { depends_on: net205, db205 };
group core205 = [net205, db205, api205];
if (autostart(api205) == false) { stop(api205); }
for (member205 in core205) { if (status(member205) == STOPPED) {
    stop(member205);
} else {
    start(member205);
} }

process net206;
process db206 { depends_on: net206 };
process api206 { depends_on: net206, db206 };
group core206 = [net206, db206, api206];
if (autostart(api206) == true) { enable(api206); }
for (member206 in core206) { if (status(member206) == ERROR) {
    stop(member206);
} else {
    start(member206);
} }

process net207;
process db207 { depends_on: net207 };
process api207 { depends_on: net207, db207 };
group core207 = [net207, db207, api207];
if (autostart(api207) == false) { disable(api207); }
for (member207 in core207) { if (status(member207) == RUNNING) {
    stop(member207);
} else {
    start(member207);
} }

process net208;
process db208 { depends_on: net208 };
process api208 { depends_on: net208, db208 };
group core208 = [net208, db208, api208];
if (autostart(api208) == true) { start(api208); }
for (member208 in core208) { if (status(member208) == STOPPED) {
    stop(member208);
} else {
    start(member208);
} }

process net209;
process db209 { depends_on: net209 };
process api209 { depends_on: net209, db209 };
group core209 = [net209, db209, api209];
if (autostart(api209) == false) { stop(api209); }
for (member209 in core209) { if (status(member209) == ERROR) {
    stop(member209);
} else {
    start(member209);
} }

process net210;
process db210 { depends_on: net210 };
process api210 { depends_on: net210, db210 };
group core210 = [net210, db210, api210];
if (autostart(api210) == true) { enable(api210); }
for (member210 in core210) { if (status(member210) == RUNNING) {
    stop(member210);
} else {
    start(member210);
} }

process net211;
process db211 { depends_on: net211 };
process api211 { depends_on: net211, db211 };
group core211 = [net211, db211, api211];
if (autostart(api211) == false) { disable(api211); }
for (member211 in core211) { if (status(member211) == STOPPED) {
    stop(member211);
} else {
    start(member211);
} }

process net212;
process db212 { depends_on: net212 };
process api212 { depends_on: net212, db212 };
group core212 = [net212, db212, api212];
if (autostart(api212) == true) { start(api212); }
for (member212 in core212) { if (status(member212) == ERROR) {
    stop(member212);
} else {
    start(member212);
} }

process net213;
process db213 { depends_on: net213 };
process api213 { depends_on: net213, db213 };
group core213 = [net213, db213, api213];
if (autostart(api213) == false) { stop(api213); }
for (member213 in core213) { if (status(member213) == RUNNING) {
    stop(member213);
} else {
    start(member213);
} }

process net214;
process db214 { depends_on: net214 };
process api214 { depends_on: net214, db214 };
group core214 = [net214, db214, api214];
if (autostart(api214) == true) { enable(api214); }
for (member214 in core214) { if (status(member214) == STOPPED) {
    stop(member214);
} else {
    start(member214);
} }

process net215;
process db215 { depends_on: net215 };
process api215 { depends_on: net215, db215 };
group core215 = [net215, db215, api215];
if (autostart(api215) == false) { disable(api215); }
for (member215 in core215) { if (status(member215) == ERROR) {
    stop(member215);
} else {
    start(member215);
} }

process net216;
process db216 { depends_on: net216 };
process api216 { depends_on: net216, db216 };
group core216 = [net216, db216, api216];
if (autostart(api216) == true) { start(api216); }
for (member216 in core216) { if (status(member216) == RUNNING) {
    stop(member216);
} else {
    start(member216);
} }

process net217;
process db217 { depends_on: net217 };
process api217 { depends_on: net217, db217 };
group core217 = [net217, db217, api217];
if (autostart(api217) == false) { stop(api217); }
for (member217 in core217) { if (status(member217) == STOPPED) {
    stop(member217);
} else {
    start(member217);
} }

process net218;
process db218 { depends_on: net218 };
process api218 { depends_on: net218, db218 };
group core218 = [net218, db218, api218];
if (autostart(api218) == true) { enable(api218); }
for (member218 in core218) { if (status(member218) == ERROR) {
    stop(member218);
} else {
    start(member218);
} }

process net219;
process db219 { depends_on: net219 };
process api219 { depends_on: net219, db219 };
group core219 = [net219, db219, api219];
if (autostart(api219) == false) { disable(api219); }
for (member219 in core219) { if (status(member219) == RUNNING) {
    stop(member219);
} else {
    start(member219);
} }

process net220;
process db220 { depends_on: net220 };
process api220 { depends_on: net220, db220 };
group core220 = [net220, db220, api220];
if (autostart(api220) == true) { start(api220); }
for (member220 in core220) { if (status(member220) == STOPPED) {
    stop(member220);
} else {
    start(member220);
} }

process net221;
process db221 { depends_on: net221 };
process api221 { depends_on: net221, db221 };
group core221 = [net221, db221, api221];
if (autostart(api221) == false) { stop(api221); }
for (member221 in core221) { if (status(member221) == ERROR) {
    stop(member221);
} else {
    start(member221);
} }

process net222;
process db222 { depends_on: net222 };
process api222 { depends_on: net222, db222 };
group core222 = [net222, db222, api222];
if (autostart(api222) == true) { enable(api222); }
for (member222 in core222) { if (status(member222) == RUNNING) {
    stop(member222);
} else {
    start(member222);
} }

process net223;
process db223 { depends_on: net223 };
process api223 { depends_on: net223, db223 };
group core223 = [net223, db223, api223];
if (autostart(api223) == false) { disable(api223); }
for (member223 in core223) { if (status(member223) == STOPPED) {
    stop(member223);
} else {
    start(member223);
} }

process net224;
process db224 { depends_on: net224 };
process api224 { depends_on: net224, db224 };
group core224 = [net224, db224, api224];
if (autostart(api224) == true) { start(api224); }
for (member224 in core224) { if (status(member224) == ERROR) {
    stop(member224);
} else {
    start(member224);
} }

process net225;
process db225 { depends_on: net225 };
process api225 { depends_on: net225, db225 };
group core225 = [net225, db225, api225];
if (autostart(api225) == false) { stop(api225); }
for (member225 in core225) { if (status(member225) == RUNNING) {
    stop(member225);
} else {
    start(member225);
} }

process net226;
process db226 { depends_on: net226 };
process api226 { depends_on: net226, db226 };
group core226 = [net226, db226, api226];
if (autostart(api226) == true) { enable(api226); }
for (member226 in core226) { if (status(member226) == STOPPED) {
    stop(member226);
} else {
    start(member226);
} }

process net227;
process db227 { depends_on: net227 };
process api227 { depends_on: net227, db227 };
group core227 = [net227, db227, api227];
if (autostart(api227) == false) { disable(api227); }
for (member227 in core227) { if (status(member227) == ERROR) {
    stop(member227);
} else {
    start(member227);
} }

process net228;
process db228 { depends_on: net228 };
process api228 { depends_on: net228, db228 };
group core228 = [net228, db228, api228];
if (autostart(api228) == true) { start(api228); }
for (member228 in core228) { if (status(member228) == RUNNING) {
    stop(member228);
} else {
    start(member228);
} }

process net229;
process db229 { depends_on: net229 };
process api229 { depends_on: net229, db229 };
group core229 = [net229, db229, api229];
if (autostart(api229) == false) { stop(api229); }
for (member229 in core229) { if (status(member229) == STOPPED) {
    stop(member229);
} else {
    start(member229);
} }

process net230;
process db230 { depends_on: net230 };
process api230 { depends_on: net230, db230 };
group core230 = [net230, db230, api230];
if (autostart(api230) == true) { enable(api230); }
for (member230 in core230) { if (status(member230) == ERROR) {
    stop(member230);
} else {
    start(member230);
} }

process net231;
process db231 { depends_on: net231 };
process api231 { depends_on: net231, db231 };
group core231 = [net231, db231, api231];
if (autostart(api231) == false) { disable(api231); }
for (member231 in core231) { if (status(member231) == RUNNING) {
    stop(member231);
} else {
    start(member231);
} }

process net232;
process db232 { depends_on: net232 };
process api232 { depends_on: net232, db232 };
group core232 = [net232, db232, api232];
if (autostart(api232) == true) { start(api232); }
for (member232 in core232) { if (status(member232) == STOPPED) {
    stop(member232);
} else {
    start(member232);
} }

process net233;
process db233 { depends_on: net233 };
process api233 { depends_on: net233, db233 };
group core233 = [net233, db233, api233];
if (autostart(api233) == false) { stop(api233); }
for (member233 in core233) { if (status(member233) == ERROR) {
    stop(member233);
} else {
    start(member233);
} }

process net234;
process db234 { depends_on: net234 };
process api234 { depends_on: net234, db234 };
group core234 = [net234, db234, api234];
if (autostart(api234) == true) { enable(api234); }
for (member234 in core234) { if (status(member234) == RUNNING) {
    stop(member234);
} else {
    start(member234);
} }

process net235;
process db235 { depends_on: net235 };
process api235 { depends_on: net235, db235 };
group core235 = [net235, db235, api235];
if (autostart(api235) == false) { disable(api235); }
for (member235 in core235) { if (status(member235) == STOPPED) {
    stop(member235);
} else {
    start(member235);
} }

process net236;
process db236 { depends_on: net236 };
process api236 { depends_on: net236, db236 };
group core236 = [net236, db236, api236];
if (autostart(api236) == true) { start(api236); }
for (member236 in core236) { if (status(member236) == ERROR) {
    stop(member236);
} else {
    start(member236);
} }

process net237;
process db237 { depends_on: net237 };
process api237 { depends_on: net237, db237 };
group core237 = [net237, db237, api237];
if (autostart(api237) == false) { stop(api237); }
for (member237 in core237) { if (status(member237) == RUNNING) {
    stop(member237);
} else {
    start(member237);
} }

process net238;
process db238 { depends_on: net238 };
process api238 { depends_on: net238, db238 };
group core238 = [net238, db238, api238];
if (autostart(api238) == true) { enable(api238); }
for (member238 in core238) { if (status(member238) == STOPPED) {
    stop(member238);
} else {
    start(member238);
} }

process net239;
process db239 { depends_on: net239 };
process api239 { depends_on: net239, db239 };
group core239 = [net239, db239, api239];
if (autostart(api239) == false) { disable(api239); }
for (member239 in core239) { if (status(member239) == ERROR) {
    stop(member239);
} else {
    start(member239);
} }

process net240;
process db240 { depends_on: net240 };
process api240 { depends_on: net240, db240 };
group core240 = [net240, db240, api240];
if (autostart(api240) == true) { start(api240); }
for (member240 in core240) { if (status(member240) == RUNNING) {
    stop(member240);
} else {
    start(member240);
} }

process net241;
process db241 { depends_on: net241 };
process api241 { depends_on: net241, db241 };
group core241 = [net241, db241, api241];
if (autostart(api241) == false) { stop(api241); }
for (member241 in core241) { if (status(member241) == STOPPED) {
    stop(member241);
} else {
    start(member241);
} }

process net242;
process db242 { depends_on: net242 };
process api242 { depends_on: net242, db242 };
group core242 = [net242, db242, api242];
if (autostart(api242) == true) { enable(api242); }
for (member242 in core242) { if (status(member242) == ERROR) {
    stop(member242);
} else {
    start(member242);
} }

process net243;
process db243 { depends_on: net243 };
process api243 { depends_on: net243, db243 };
group core243 = [net243, db243, api243];
if (autostart(api243) == false) { disable(api243); }
for (member243 in core243) { if (status(member243) == RUNNING) {
    stop(member243);
} else {
    start(member243);
} }

process net244;
process db244 { depends_on: net244 };
process api244 { depends_on: net244, db244 };
group core244 = [net244, db244, api244];
if (autostart(api244) == true) { start(api244); }
for (member244 in core244) { if (status(member244) == STOPPED) {
    stop(member244);
} else {
    start(member244);
} }

process net245;
process db245 { depends_on: net245 };
process api245 { depends_on: net245, db245 };
group core245 = [net245, db245, api245];
if (autostart(api245) == false) { stop(api245); }
for (member245 in core245) { if (status(member245) == ERROR) {
    stop(member245);
} else {
    start(member245);
} }

process net246;
process db246 { depends_on: net246 };
process api246 { depends_on: net246, db246 };
group core246 = [net246, db246, api246];
if (autostart(api246) == true) { enable(api246); }
for (member246 in core246) { if (status(member246) == RUNNING) {
    stop(member246);
} else {
    start(member246);
} }

process net247;
process db247 { depends_on: net247 };
process api247 { depends_on: net247, db247 };
group core247 = [net247, db247, api247];
if (autostart(api247) == false) { disable(api247); }
for (member247 in core247) { if (status(member247) == STOPPED) {
    stop(member247);
} else {
    start(member247);
} }

process net248;
process db248 { depends_on: net248 };
process api248 { depends_on: net248, db248 };
group core248 = [net248, db248, api248];
if (autostart(api248) == true) { start(api248); }
for (member248 in core248) { if (status(member248) == ERROR) {
    stop(member248);
} else {
    start(member248);
} }

process net249;
process db249 { depends_on: net249 };
process api249 { depends_on: net249, db249 };
group core249 = [net249, db249, api249];
if (autostart(api249) == false) { stop(api249); }
for (member249 in core249) { if (status(member249) == RUNNING) {
    stop(member249);
} else {
    start(member249);
} }

process net250;
process db250 { depends_on: net250 };
process api250 { depends_on: net250, db250 };
group core250 = [net250, db250, api250];
if (autostart(api250) == true) { enable(api250); }
for (member250 in core250) { if (status(member250) == STOPPED) {
    stop(member250);
} else {
    start(member250);
} }

process net251;
process db251 { depends_on: net251 };
process api251 { depends_on: net251, db251 };
group core251 = [net251, db251, api251];
if (autostart(api251) == false) { disable(api251); }
for (member251 in core251) { if (status(member251) == ERROR) {
    stop(member251);
} else {
    start(member251);
} }

process net252;
process db252 { depends_on: net252 };
process api252 { depends_on: net252, db252 };
group core252 = [net252, db252, api252];
if (autostart(api252) == true) { start(api252); }
for (member252 in core252) { if (status(member252) == RUNNING) {
    stop(member252);
} else {
    start(member252);
} }

process net253;
process db253 { depends_on: net253 };
process api253 { depends_on: net253, db253 };
group core253 = [net253, db253, api253];
if (autostart(api253) == false) { stop(api253); }
for (member253 in core253) { if (status(member253) == STOPPED) {
    stop(member253);
} else {
    start(member253);
} }

process net254;
process db254 { depends_on: net254 };
process api254 { depends_on: net254, db254 };
group core254 = [net254, db254, api254];
if (autostart(api254) == true) { enable(api254); }
for (member254 in core254) { if (status(member254) == ERROR) {
    stop(member254);
} else {
    start(member254);
} }

process net255;
process db255 { depends_on: net255 };
process api255 { depends_on: net255, db255 };
group core255 = [net255, db255, api255];
if (autostart(api255) == false) { disable(api255); }
for (member255 in core255) { if (status(member255) == RUNNING) {
    stop(member255);
} else {
    start(member255);
} }

process net256;
process db256 { depends_on: net256 };
process api256 { depends_on: net256, db256 };
group core256 = [net256, db256, api256];
if (autostart(api256) == true) { start(api256); }
for (member256 in core256) { if (status(member256) == STOPPED) {
    stop(member256);
} else {
    start(member256);
} }

process net257;
process db257 { depends_on: net257 };
process api257 { depends_on: net257, db257 };
group core257 = [net257, db257, api257];
if (autostart(api257) == false) { stop(api257); }
for (member257 in core257) { if (status(member257) == ERROR) {
    stop(member257);
} else {
    start(member257);
} }

process net258;
process db258 { depends_on: net258 };
process api258 { depends_on: net258, db258 };
group core258 = [net258, db258, api258];
if (autostart(api258) == true) { enable(api258); }
for (member258 in core258) { if (status(member258) == RUNNING) {
    stop(member258);
} else {
    start(member258);
} }

process net259;
process db259 { depends_on: net259 };
process api259 { depends_on: net259, db259 };
group core259 = [net259, db259, api259];
if (autostart(api259) == false) { disable(api259); }
for (member259 in core259) { if (status(member259) == STOPPED) {
    stop(member259);
} else {
    start(member259);
} }

process net260;
process db260 { depends_on: net260 };
process api260 { depends_on: net260, db260 };
group core260 = [net260, db260, api260];
if (autostart(api260) == true) { start(api260); }
for (member260 in core260) { if (status(member260) == ERROR) {
    stop(member260);
} else {
    start(member260);
} }

process net261;
process db261 { depends_on: net261 };
process api261 { depends_on: net261, db261 };
group core261 = [net261, db261, api261];
if (autostart(api261) == false) { stop(api261); }
for (member261 in core261) { if (status(member261) == RUNNING) {
    stop(member261);
} else {
    start(member261);
} }

process net262;
process db262 { depends_on: net262 };
process api262 { depends_on: net262, db262 };
group core262 = [net262, db262, api262];
if (autostart(api262) == true) { enable(api262); }
for (member262 in core262) { if (status(member262) == STOPPED) {
    stop(member262);
} else {
    start(member262);
} }

process net263;
process db263 { depends_on: net263 };
process api263 { depends_on: net263, db263 };
group core263 = [net263, db263, api263];
if (autostart(api263) == false) { disable(api263); }
for (member263 in core263) { if (status(member263) == ERROR) {
    stop(member263);
} else {
    start(member263);
} }

process net264;
process db264 { depends_on: net264 };
process api264 { depends_on: net264, db264 };
group core264 = [net264, db264, api264];
if (autostart(api264) == true) { start(api264); }
for (member264 in core264) { if (status(member264) == RUNNING) {
    stop(member264);
} else {
    start(member264);
} }

process net265;
process db265 { depends_on: net265 };
process api265 { depends_on: net265, db265 };
group core265 = [net265, db265, api265];
if (autostart(api265) == false) { stop(api265); }
for (member265 in core265) { if (status(member265) == STOPPED) {
    stop(member265);
} else {
    start(member265);
} }

process net266;
process db266 { depends_on: net266 };
process api266 { depends_on: net266, db266 };
group core266 = [net266, db266, api266];
if (autostart(api266) == true) { enable(api266); }
for (member266 in core266) { if (status(member266) == ERROR) {
    stop(member266);
} else {
    start(member266);
} }

process net267;
process db267 { depends_on: net267 };
process api267 { depends_on: net267, db267 };
group core267 = [net267, db267, api267];
if (autostart(api267) == false) { disable(api267); }
for (member267 in core267) { if (status(member267) == RUNNING) {
    stop(member267);
} else {
    start(member267);
} }

process net268;
process db268 { depends_on: net268 };
process api268 { depends_on: net268, db268 };
group core268 = [net268, db268, api268];
if (autostart(api268) == true) { start(api268); }
for (member268 in core268) { if (status(member268) == STOPPED) {
    stop(member268);
} else {
    start(member268);
} }

process net269;
process db269 { depends_on: net269 };
process api269 { depends_on: net269, db269 };
group core269 = [net269, db269, api269];
if (autostart(api269) == false) { stop(api269); }
for (member269 in core269) { if (status(member269) == ERROR) {
    stop(member269);
} else {
    start(member269);
} }

process net270;
process db270 { depends_on: net270 };
process api270 { depends_on: net270, db270 };
group core270 = [net270, db270, api270];
if (autostart(api270) == true) { enable(api270); }
for (member270 in core270) { if (status(member270) == RUNNING) {
    stop(member270);
} else {
    start(member270);
} }

process net271;
process db271 { depends_on: net271 };
process api271 { depends_on: net271, db271 };
group core271 = [net271, db271, api271];
if (autostart(api271) == false) { disable(api271); }
for (member271 in core271) { if (status(member271) == STOPPED) {
    stop(member271);
} else {
    start(member271);
} }

process net272;
process db272 { depends_on: net272 };
process api272 { depends_on: net272, db272 };
group core272 = [net272, db272, api272];
if (autostart(api272) == true) { start(api272); }
for (member272 in core272) { if (status(member272) == ERROR) {
    stop(member272);
} else {
    start(member272);
} }

process net273;
process db273 { depends_on: net273 };
process api273 { depends_on: net273, db273 };
group core273 = [net273, db273, api273];
if (autostart(api273) == false) { stop(api273); }
for (member273 in core273) { if (status(member273) == RUNNING) {
    stop(member273);
} else {
    start(member273);
} }

process net274;
process db274 { depends_on: net274 };
process api274 { depends_on: net274, db274 };
group core274 = [net274, db274, api274];
if (autostart(api274) == true) { enable(api274); }
for (member274 in core274) { if (status(member274) == STOPPED) {
    stop(member274);
} else {
    start(member274);
} }

process net275;
process db275 { depends_on: net275 };
process api275 { depends_on: net275, db275 };
group core275 = [net275, db275, api275];
if (autostart(api275) == false) { disable(api275); }
for (member275 in core275) { if (status(member275) == ERROR) {
    stop(member275);
} else {
    start(member275);
} }

process net276;
process db276 { depends_on: net276 };
process api276 { depends_on: net276, db276 };
group core276 = [net276, db276, api276];
if (autostart(api276) == true) { start(api276); }
for (member276 in core276) { if (status(member276) == RUNNING) {
    stop(member276);
} else {
    start(member276);
} }

process net277;
process db277 { depends_on: net277 };
process api277 { depends_on: net277, db277 };
group core277 = [net277, db277, api277];
if (autostart(api277) == false) { stop(api277); }
for (member277 in core277) { if (status(member277) == STOPPED) {
    stop(member277);
} else {
    start(member277);
} }

process net278;
process db278 { depends_on: net278 };
process api278 { depends_on: net278, db278 };
group core278 = [net278, db278, api278];
if (autostart(api278) == true) { enable(api278); }
for (member278 in core278) { if (status(member278) == ERROR) {
    stop(member278);
} else {
    start(member278);
} }

process net279;
process db279 { depends_on: net279 };
process api279 { depends_on: net279, db279 };
group core279 = [net279, db279, api279];
if (autostart(api279) == false) { disable(api279); }
for (member279 in core279) { if (status(member279) == RUNNING) {
    stop(member279);
} else {
    start(member279);
} }

process net280;
process db280 { depends_on: net280 };
process api280 { depends_on: net280, db280 };
group core280 = [net280, db280, api280];
if (autostart(api280) == true) { start(api280); }
for (member280 in core280) { if (status(member280) == STOPPED) {
    stop(member280);
} else {
    start(member280);
} }

process net281;
process db281 { depends_on: net281 };
process api281 { depends_on: net281, db281 };
group core281 = [net281, db281, api281];
if (autostart(api281) == false) { stop(api281); }
for (member281 in core281) { if (status(member281) == ERROR) {
    stop(member281);
} else {
    start(member281);
} }

process net282;
process db282 { depends_on: net282 };
process api282 { depends_on: net282, db282 };
group core282 = [net282, db282, api282];
if (autostart(api282) == true) { enable(api282); }
for (member282 in core282) { if (status(member282) == RUNNING) {
    stop(member282);
} else {
    start(member282);
} }

process net283;
process db283 { depends_on: net283 };
process api283 { depends_on: net283, db283 };
group core283 = [net283, db283, api283];
if (autostart(api283) == false) { disable(api283); }
for (member283 in core283) { if (status(member283) == STOPPED) {
    stop(member283);
} else {
    start(member283);
} }

process net284;
process db284 { depends_on: net284 };
process api284 { depends_on: net284, db284 };
group core284 = [net284, db284, api284];
if (autostart(api284) == true) { start(api284); }
for (member284 in core284) { if (status(member284) == ERROR) {
    stop(member284);
} else {
    start(member284);
} }

process net285;
process db285 { depends_on: net285 };
process api285 { depends_on: net285, db285 };
group core285 = [net285, db285, api285];
if (autostart(api285) == false) { stop(api285); }
for (member285 in core285) { if (status(member285) == RUNNING) {
    stop(member285);
} else {
    start(member285);
} }

process net286;
process db286 { depends_on: net286 };
process api286 { depends_on: net286, db286 };
group core286 = [net286, db286, api286];
if (autostart(api286) == true) { enable(api286); }
for (member286 in core286) { if (status(member286) == STOPPED) {
    stop(member286);
} else {
    start(member286);
} }

process net287;
process db287 { depends_on: net287 };
process api287 { depends_on: net287, db287 };
group core287 = [net287, db287, api287];
if (autostart(api287) == false) { disable(api287); }
for (member287 in core287) { if (status(member287) == ERROR) {
    stop(member287);
} else {
    start(member287);
} }

process net288;
process db288 { depends_on: net288 };
process api288 { depends_on: net288, db288 };
group core288 = [net288, db288, api288];
if (autostart(api288) == true) { start(api288); }
for (member288 in core288) { if (status(member288) == RUNNING) {
    stop(member288);
} else {
    start(member288);
} }

process net289;
process db289 { depends_on: net289 };
process api289 { depends_on: net289, db289 };
group core289 = [net289, db289, api289];
if (autostart(api289) == false) { stop(api289); }
for (member289 in core289) { if (status(member289) == STOPPED) {
    stop(member289);
} else {
    start(member289);
} }

process net290;
process db290 { depends_on: net290 };
process api290 { depends_on: net290, db290 };
group core290 = [net290, db290, api290];
if (autostart(api290) == true) { enable(api290); }
for (member290 in core290) { if (status(member290) == ERROR) {
    stop(member290);
} else {
    start(member290);
} }

process net291;
process db291 { depends_on: net291 };
process api291 { depends_on: net291, db291 };
group core291 = [net291, db291, api291];
if (autostart(api291) == false) { disable(api291); }
for (member291 in core291) { if (status(member291) == RUNNING) {
    stop(member291);
} else {
    start(member291);
} }

process net292;
process db292 { depends_on: net292 };
process api292 { depends_on: net292, db292 };
group core292 = [net292, db292, api292];
if (autostart(api292) == true) { start(api292); }
for (member292 in core292) { if (status(member292) == STOPPED) {
    stop(member292);
} else {
    start(member292);
} }

process net293;
process db293 { depends_on: net293 };
process api293 { depends_on: net293, db293 };
group core293 = [net293, db293, api293];
if (autostart(api293) == false) { stop(api293); }
for (member293 in core293) { if (status(member293) == ERROR) {
    stop(member293);
} else {
    start(member293);
} }

process net294;
process db294 { depends_on: net294 };
process api294 { depends_on: net294, db294 };
group core294 = [net294, db294, api294];
if (autostart(api294) == true) { enable(api294); }
for (member294 in core294) { if (status(member294) == RUNNING) {
    stop(member294);
} else {
    start(member294);
} }

process net295;
process db295 { depends_on: net295 };
process api295 { depends_on: net295, db295 };
group core295 = [net295, db295, api295];
if (autostart(api295) == false) { disable(api295); }
for (member295 in core295) { if (status(member295) == STOPPED) {
    stop(member295);
} else {
    start(member295);
} }

process net296;
process db296 { depends_on: net296 };
process api296 { depends_on: net296, db296 };
group core296 = [net296, db296, api296];
if (autostart(api296) == true) { start(api296); }
for (member296 in core296) { if (status(member296) == ERROR) {
    stop(member296);
} else {
    start(member296);
} }

process net297;
process db297 { depends_on: net297 };
process api297 { depends_on: net297, db297 };
group core297 = [net297, db297, api297];
if (autostart(api297) == false) { stop(api297); }
for (member297 in core297) { if (status(member297) == RUNNING) {
    stop(member297);
} else {
    start(member297);
} }

process net298;
process db298 { depends_on: net298 };
process api298 { depends_on: net298, db298 };
group core298 = [net298, db298, api298];
if (autostart(api298) == true) { enable(api298); }
for (member298 in core298) { if (status(member298) == STOPPED) {
    stop(member298);
} else {
    start(member298);
} }

process net299;
process db299 { depends_on: net299 };
process api299 { depends_on: net299, db299 };
group core299 = [net299, db299, api299];
if (autostart(api299) == false) { disable(api299); }
for (member299 in core299) { if (status(member299) == ERROR) {
    stop(member299);
} else {
    start(member299);
} }

process net300;
process db300 { depends_on: net300 };
process api300 { depends_on: net300, db300 };
group core300 = [net300, db300, api300];
if (autostart(api300) == true) { start(api300); }
for (member300 in core300) { if (status(member300) == RUNNING) {
    stop(member300);
} else {
    start(member300);
} }

process net301;
process db301 { depends_on: net301 };
process api301 { depends_on: net301, db301 };
group core301 = [net301, db301, api301];
if (autostart(api301) == false) { stop(api301); }
for (member301 in core301) { if (status(member301) == STOPPED) {
    stop(member301);
} else {
    start(member301);
} }

process net302;
process db302 { depends_on: net302 };
process api302 { depends_on: net302, db302 };
group core302 = [net302, db302, api302];
if (autostart(api302) == true) { enable(api302); }
for (member302 in core302) { if (status(member302) == ERROR) {
    stop(member302);
} else {
    start(member302);
} }

process net303;
process db303 { depends_on: net303 };
process api303 { depends_on: net303, db303 };
group core303 = [net303, db303, api303];
if (autostart(api303) == false) { disable(api303); }
for (member303 in core303) { if (status(member303) == RUNNING) {
    stop(member303);
} else {
    start(member303);
} }

process net304;
process db304 { depends_on: net304 };
process api304 { depends_on: net304, db304 };
group core304 = [net304, db304, api304];
if (autostart(api304) == true) { start(api304); }
for (member304 in core304) { if (status(member304) == STOPPED) {
    stop(member304);
} else {
    start(member304);
} }

process net305;
process db305 { depends_on: net305 };
process api305 { depends_on: net305, db305 };
group core305 = [net305, db305, api305];
if (autostart(api305) == false) { stop(api305); }
for (member305 in core305) { if (status(member305) == ERROR) {
    stop(member305);
} else {
    start(member305);
} }

process net306;
process db306 { depends_on: net306 };
process api306 { depends_on: net306, db306 };
group core306 = [net306, db306, api306];
if (autostart(api306) == true) { enable(api306); }
for (member306 in core306) { if (status(member306) == RUNNING) {
    stop(member306);
} else {
    start(member306);
} }

process net307;
process db307 { depends_on: net307 };
process api307 { depends_on: net307, db307 };
group core307 = [net307, db307, api307];
if (autostart(api307) == false) { disable(api307); }
for (member307 in core307) { if (status(member307) == STOPPED) {
    stop(member307);
} else {
    start(member307);
} }

process net308;
process db308 { depends_on: net308 };
process api308 { depends_on: net308, db308 };
group core308 = [net308, db308, api308];
if (autostart(api308) == true) { start(api308); }
for (member308 in core308) { if (status(member308) == ERROR) {
    stop(member308);
} else {
    start(member308);
} }

process net309;
process db309 { depends_on: net309 };
process api309 { depends_on: net309, db309 };
group core309 = [net309, db309, api309];
if (autostart(api309) == false) { stop(api309); }
for (member309 in core309) { if (status(member309) == RUNNING) {
    stop(member309);
} else {
    start(member309);
} }

process net310;
process db310 { depends_on: net310 };
process api310 { depends_on: net310, db310 };
group core310 = [net310, db310, api310];
if (autostart(api310) == true) { enable(api310); }
for (member310 in core310) { if (status(member310) == STOPPED) {
    stop(member310);
} else {
    start(member310);
} }

process net311;
process db311 { depends_on: net311 };
process api311 { depends_on: net311, db311 };
group core311 = [net311, db311, api311];
if (autostart(api311) == false) { disable(api311); }
for (member311 in core311) { if (status(member311) == ERROR) {
    stop(member311);
} else {
    start(member311);
} }

process net312;
process db312 { depends_on: net312 };
process api312 { depends_on: net312, db312 };
group core312 = [net312, db312, api312];
if (autostart(api312) == true) { start(api312); }
for (member312 in core312) { if (status(member312) == RUNNING) {
    stop(member312);
} else {
    start(member312);
} }

process net313;
process db313 { depends_on: net313 };
process api313 { depends_on: net313, db313 };
group core313 = [net313, db313, api313];
if (autostart(api313) == false) { stop(api313); }
for (member313 in core313) { if (status(member313) == STOPPED) {
    stop(member313);
} else {
    start(member313);
} }

process net314;
process db314 { depends_on: net314 };
process api314 { depends_on: net314, db314 };
group core314 = [net314, db314, api314];
if (autostart(api314) == true) { enable(api314); }
for (member314 in core314) { if (status(member314) == ERROR) {
    stop(member314);
} else {
    start(member314);
} }

process net315;
process db315 { depends_on: net315 };
process api315 { depends_on: net315, db315 };
group core315 = [net315, db315, api315];
if (autostart(api315) == false) { disable(api315); }
for (member315 in core315) { if (status(member315) == RUNNING) {
    stop(member315);
} else {
    start(member315);
} }

process net316;
process db316 { depends_on: net316 };
process api316 { depends_on: net316, db316 };
group core316 = [net316, db316, api316];
if (autostart(api316) == true) { start(api316); }
for (member316 in core316) { if (status(member316) == STOPPED) {
    stop(member316);
} else {
    start(member316);
} }

process net317;
process db317 { depends_on: net317 };
process api317 { depends_on: net317, db317 };
group core317 = [net317, db317, api317];
if (autostart(api317) == false) { stop(api317); }
for (member317 in core317) { if (status(member317) == ERROR) {
    stop(member317);
} else {
    start(member317);
} }

process net318;
process db318 { depends_on: net318 };
process api318 { depends_on: net318, db318 };
group core318 = [net318, db318, api318];
if (autostart(api318) == true) { enable(api318); }
for (member318 in core318) { if (status(member318) == RUNNING) {
    stop(member318);
} else {
    start(member318);
} }

process net319;
process db319 { depends_on: net319 };
process api319 { depends_on: net319, db319 };
group core319 = [net319, db319, api319];
if (autostart(api319) == false) { disable(api319); }
for (member319 in core319) { if (status(member319) == STOPPED) {
    stop(member319);
} else {
    start(member319);
} }

process net320;
process db320 { depends_on: net320 };
process api320 { depends_on: net320, db320 };
group core320 = [net320, db320, api320];
if (autostart(api320) == true) { start(api320); }
for (member320 in core320) { if (status(member320) == ERROR) {
    stop(member320);
} else {
    start(member320);
} }

process net321;
process db321 { depends_on: net321 };
process api321 { depends_on: net321, db321 };
group core321 = [net321, db321, api321];
if (autostart(api321) == false) { stop(api321); }
for (member321 in core321) { if (status(member321) == RUNNING) {
    stop(member321);
} else {
    start(member321);
} }

process net322;
process db322 { depends_on: net322 };
process api322 { depends_on: net322, db322 };
group core322 = [net322, db322, api322];
if (autostart(api322) == true) { enable(api322); }
for (member322 in core322) { if (status(member322) == STOPPED) {
    stop(member322);
} else {
    start(member322);
} }

process net323;
process db323 { depends_on: net323 };
process api323 { depends_on: net323, db323 };
group core323 = [net323, db323, api323];
if (autostart(api323) == false) { disable(api323); }
for (member323 in core323) { if (status(member323) == ERROR) {
    stop(member323);
} else {
    start(member323);
} }

process net324;
process db324 { depends_on: net324 };
process api324 { depends_on: net324, db324 };
group core324 = [net324, db324, api324];
if (autostart(api324) == true) { start(api324); }
for (member324 in core324) { if (status(member324) == RUNNING) {
    stop(member324);
} else {
    start(member324);
} }

process net325;
process db325 { depends_on: net325 };
process api325 { depends_on: net325, db325 };
group core325 = [net325, db325, api325];
if (autostart(api325) == false) { stop(api325); }
for (member325 in core325) { if (status(member325) == STOPPED) {
    stop(member325);
} else {
    start(member325);
} }

process net326;
process db326 { depends_on: net326 };
process api326 { depends_on: net326, db326 };
group core326 = [net326, db326, api326];
if (autostart(api326) == true) { enable(api326); }
for (member326 in core326) { if (status(member326) == ERROR) {
    stop(member326);
} else {
    start(member326);
} }

process net327;
process db327 { depends_on: net327 };
process api327 { depends_on: net327, db327 };
group core327 = [net327, db327, api327];
if (autostart(api327) == false) { disable(api327); }
for (member327 in core327) { if (status(member327) == RUNNING) {
    stop(member327);
} else {
    start(member327);
} }

process net328;
process db328 { depends_on: net328 };
process api328 { depends_on: net328, db328 };
group core328 = [net328, db328, api328];
if (autostart(api328) == true) { start(api328); }
for (member328 in core328) { if (status(member328) == STOPPED) {
    stop(member328);
} else {
    start(member328);
} }

process net329;
process db329 { depends_on: net329 };
process api329 { depends_on: net329, db329 };
group core329 = [net329, db329, api329];
if (autostart(api329) == false) { stop(api329); }
for (member329 in core329) { if (status(member329) == ERROR) {
    stop(member329);
} else {
    start(member329);
} }

process net330;
process db330 { depends_on: net330 };
process api330 { depends_on: net330, db330 };
group core330 = [net330, db330, api330];
if (autostart(api330) == true) { enable(api330); }
for (member330 in core330) { if (status(member330) == RUNNING) {
    stop(member330);
} else {
    start(member330);
} }

process net331;
process db331 { depends_on: net331 };
process api331 { depends_on: net331, db331 };
group core331 = [net331, db331, api331];
if (autostart(api331) == false) { disable(api331); }
for (member331 in core331) { if (status(member331) == STOPPED) {
    stop(member331);
} else {
    start(member331);
} }

process net332;
process db332 { depends_on: net332 };
process api332 { depends_on: net332, db332 };
group core332 = [net332, db332, api332];
if (autostart(api332) == true) { start(api332); }
for (member332 in core332) { if (status(member332) == ERROR) {
    stop(member332);
} else {
    start(member332);
} }

process net333;
process db333 { depends_on: net333 };
process api333 { depends_on: net333, db333 };
group core333 = [net333, db333, api333];
if (autostart(api333) == false) { stop(api333); }
for (member333 in core333) { if (status(member333) == RUNNING) {
    stop(member333);
} else {
    start(member333);
} }

process net334;
process db334 { depends_on: net334 };
process api334 { depends_on: net334, db334 };
group core334 = [net334, db334, api334];
if (autostart(api334) == true) { enable(api334); }
for (member334 in core334) { if (status(member334) == STOPPED) {
    stop(member334);
} else {
    start(member334);
} }

process net335;
process db335 { depends_on: net335 };
process api335 { depends_on: net335, db335 };
group core335 = [net335, db335, api335];
if (autostart(api335) == false) { disable(api335); }
for (member335 in core335) { if (status(member335) == ERROR) {
    stop(member335);
} else {
    start(member335);
} }

process net336;
process db336 { depends_on: net336 };
process api336 { depends_on: net336, db336 };
group core336 = [net336, db336, api336];
if (autostart(api336) == true) { start(api336); }
for (member336 in core336) { if (status(member336) == RUNNING) {
    stop(member336);
} else {
    start(member336);
} }

process net337;
process db337 { depends_on: net337 };
process api337 { depends_on: net337, db337 };
group core337 = [net337, db337, api337];
if (autostart(api337) == false) { stop(api337); }
for (member337 in core337) { if (status(member337) == STOPPED) {
    stop(member337);
} else {
    start(member337);
} }

process net338;
process db338 { depends_on: net338 };
process api338 { depends_on: net338, db338 };
group core338 = [net338, db338, api338];
if (autostart(api338) == true) { enable(api338); }
for (member338 in core338) { if (status(member338) == ERROR) {
    stop(member338);
} else {
    start(member338);
} }

process net339;
process db339 { depends_on: net339 };
process api339 { depends_on: net339, db339 };
group core339 = [net339, db339, api339];
if (autostart(api339) == false) { disable(api339); }
for (member339 in core339) { if (status(member339) == RUNNING) {
    stop(member339);
} else {
    start(member339);
} }

process net340;
process db340 { depends_on: net340 };
process api340 { depends_on: net340, db340 };
group core340 = [net340, db340, api340];
if (autostart(api340) == true) { start(api340); }
for (member340 in core340) { if (status(member340) == STOPPED) {
    stop(member340);
} else {
    start(member340);
} }

process net341;
process db341 { depends_on: net341 };
process api341 { depends_on: net341, db341 };
group core341 = [net341, db341, api341];
if (autostart(api341) == false) { stop(api341); }
for (member341 in core341) { if (status(member341) == ERROR) {
    stop(member341);
} else {
    start(member341);
} }

process net342;
process db342 { depends_on: net342 };
process api342 { depends_on: net342, db342 };
group core342 = [net342, db342, api342];
if (autostart(api342) == true) { enable(api342); }
for (member342 in core342) { if (status(member342) == RUNNING) {
    stop(member342);
} else {
    start(member342);
} }

process net343;
process db343 { depends_on: net343 };
process api343 { depends_on: net343, db343 };
group core343 = [net343, db343, api343];
if (autostart(api343) == false) { disable(api343); }
for (member343 in core343) { if (status(member343) == STOPPED) {
    stop(member343);
} else {
    start(member343);
} }

process net344;
process db344 { depends_on: net344 };
process api344 { depends_on: net344, db344 };
group core344 = [net344, db344, api344];
if (autostart(api344) == true) { start(api344); }
for (member344 in core344) { if (status(member344) == ERROR) {
    stop(member344);
} else {
    start(member344);
} }

process net345;
process db345 { depends_on: net345 };
process api345 { depends_on: net345, db345 };
group core345 = [net345, db345, api345];
if (autostart(api345) == false) { stop(api345); }
for (member345 in core345) { if (status(member345) == RUNNING) {
    stop(member345);
} else {
    start(member345);
} }

process net346;
process db346 { depends_on: net346 };
process api346 { depends_on: net346, db346 };
group core346 = [net346, db346, api346];
if (autostart(api346) == true) { enable(api346); }
for (member346 in core346) { if (status(member346) == STOPPED) {
    stop(member346);
} else {
    start(member346);
} }

process net347;
process db347 { depends_on: net347 };
process api347 { depends_on: net347, db347 };
group core347 = [net347, db347, api347];
if (autostart(api347) == false) { disable(api347); }
for (member347 in core347) { if (status(member347) == ERROR) {
    stop(member347);
} else {
    start(member347);
} }

process net348;
process db348 { depends_on: net348 };
process api348 { depends_on: net348, db348 };
group core348 = [net348, db348, api348];
if (autostart(api348) == true) { start(api348); }
for (member348 in core348) { if (status(member348) == RUNNING) {
    stop(member348);
} else {
    start(member348);
} }

process net349;
process db349 { depends_on: net349 };
process api349 { depends_on: net349, db349 };
group core349 = [net349, db349, api349];
if (autostart(api349) == false) { stop(api349); }
for (member349 in core349) { if (status(member349) == STOPPED) {
    stop(member349);
} else {
    start(member349);
} }

process net350;
process db350 { depends_on: net350 };
process api350 { depends_on: net350, db350 };
group core350 = [net350, db350, api350];
if (autostart(api350) == true) { enable(api350); }
for (member350 in core350) { if (status(member350) == ERROR) {
    stop(member350);
} else {
    start(member350);
} }

process net351;
process db351 { depends_on: net351 };
process api351 { depends_on: net351, db351 };
group core351 = [net351, db351, api351];
if (autostart(api351) == false) { disable(api351); }
for (member351 in core351) { if (status(member351) == RUNNING) {
    stop(member351);
} else {
    start(member351);
} }

process net352;
process db352 { depends_on: net352 };
process api352 { depends_on: net352, db352 };
group core352 = [net352, db352, api352];
if (autostart(api352) == true) { start(api352); }
for (member352 in core352) { if (status(member352) == STOPPED) {
    stop(member352);
} else {
    start(member352);
} }

process net353;
process db353 { depends_on: net353 };
process api353 { depends_on: net353, db353 };
group core353 = [net353, db353, api353];
if (autostart(api353) == false) { stop(api353); }
for (member353 in core353) { if (status(member353) == ERROR) {
    stop(member353);
} else {
    start(member353);
} }

process net354;
process db354 { depends_on: net354 };
process api354 { depends_on: net354, db354 };
group core354 = [net354, db354, api354];
if (autostart(api354) == true) { enable(api354); }
for (member354 in core354) { if (status(member354) == RUNNING) {
    stop(member354);
} else {
    start(member354);
} }

process net355;
process db355 { depends_on: net355 };
process api355 { depends_on: net355, db355 };
group core355 = [net355, db355, api355];
if (autostart(api355) == false) { disable(api355); }
for (member355 in core355) { if (status(member355) == STOPPED) {
    stop(member355);
} else {
    start(member355);
} }

process net356;
process db356 { depends_on: net356 };
process api356 { depends_on: net356, db356 };
group core356 = [net356, db356, api356];
if (autostart(api356) == true) { start(api356); }
for (member356 in core356) { if (status(member356) == ERROR) {
    stop(member356);
} else {
    start(member356);
} }

process net357;
process db357 { depends_on: net357 };
process api357 { depends_on: net357, db357 };
group core357 = [net357, db357, api357];
if (autostart(api357) == false) { stop(api357); }
for (member357 in core357) { if (status(member357) == RUNNING) {
    stop(member357);
} else {
    start(member357);
} }

process net358;
process db358 { depends_on: net358 };
process api358 { depends_on: net358, db358 };
group core358 = [net358, db358, api358];
if (autostart(api358) == true) { enable(api358); }
for (member358 in core358) { if (status(member358) == STOPPED) {
    stop(member358);
} else {
    start(member358);
} }

process net359;
process db359 { depends_on: net359 };
process api359 { depends_on: net359, db359 };
group core359 = [net359, db359, api359];
if (autostart(api359) == false) { disable(api359); }
for (member359 in core359) { if (status(member359) == ERROR) {
    stop(member359);
} else {
    start(member359);
} }

process net360;
process db360 { depends_on: net360 };
process api360 { depends_on: net360, db360 };
group core360 = [net360, db360, api360];
if (autostart(api360) == true) { start(api360); }
for (member360 in core360) { if (status(member360) == RUNNING) {
    stop(member360);
} else {
    start(member360);
} }

process net361;
process db361 { depends_on: net361 };
process api361 { depends_on: net361, db361 };
group core361 = [net361, db361, api361];
if (autostart(api361) == false) { stop(api361); }
for (member361 in core361) { if (status(member361) == STOPPED) {
    stop(member361);
} else {
    start(member361);
} }

process net362;
process db362 { depends_on: net362 };
process api362 { depends_on: net362, db362 };
group core362 = [net362, db362, api362];
if (autostart(api362) == true) { enable(api362); }
for (member362 in core362) { if (status(member362) == ERROR) {
    stop(member362);
} else {
    start(member362);
} }

process net363;
process db363 { depends_on: net363 };
process api363 { depends_on: net363, db363 };
group core363 = [net363, db363, api363];
if (autostart(api363) == false) { disable(api363); }
for (member363 in core363) { if (status(member363) == RUNNING) {
    stop(member363);
} else {
    start(member363);
} }

process net364;
process db364 { depends_on: net364 };
process api364 { depends_on: net364, db364 };
group core364 = [net364, db364, api364];
if (autostart(api364) == true) { start(api364); }
for (member364 in core364) { if (status(member364) == STOPPED) {
    stop(member364);
} else {
    start(member364);
} }

process net365;
process db365 { depends_on: net365 };
process api365 { depends_on: net365, db365 };
group core365 = [net365, db365, api365];
if (autostart(api365) == false) { stop(api365); }
for (member365 in core365) { if (status(member365) == ERROR) {
    stop(member365);
} else {
    start(member365);
} }

process net366;
process db366 { depends_on: net366 };
process api366 { depends_on: net366, db366 };
group core366 = [net366, db366, api366];
if (autostart(api366) == true) { enable(api366); }
for (member366 in core366) { if (status(member366) == RUNNING) {
    stop(member366);
} else {
    start(member366);
} }

process net367;
process db367 { depends_on: net367 };
process api367 { depends_on: net367, db367 };
group core367 = [net367, db367, api367];
if (autostart(api367) == false) { disable(api367); }
for (member367 in core367) { if (status(member367) == STOPPED) {
    stop(member367);
} else {
    start(member367);
} }

process net368;
process db368 { depends_on: net368 };
process api368 { depends_on: net368, db368 };
group core368 = [net368, db368, api368];
if (autostart(api368) == true) { start(api368); }
for (member368 in core368) { if (status(member368) == ERROR) {
    stop(member368);
} else {
    start(member368);
} }

process net369;
process db369 { depends_on: net369 };
process api369 { depends_on: net369, db369 };
group core369 = [net369, db369, api369];
if (autostart(api369) == false) { stop(api369); }
for (member369 in core369) { if (status(member369) == RUNNING) {
    stop(member369);
} else {
    start(member369);
} }

process net370;
process db370 { depends_on: net370 };
process api370 { depends_on: net370, db370 };
group core370 = [net370, db370, api370];
if (autostart(api370) == true) { enable(api370); }
for (member370 in core370) { if (status(member370) == STOPPED) {
    stop(member370);
} else {
    start(member370);
} }

process net371;
process db371 { depends_on: net371 };
process api371 { depends_on: net371, db371 };
group core371 = [net371, db371, api371];
if (autostart(api371) == false) { disable(api371); }
for (member371 in core371) { if (status(member371) == ERROR) {
    stop(member371);
} else {
    start(member371);
} }

process net372;
process db372 { depends_on: net372 };
process api372 { depends_on: net372, db372 };
group core372 = [net372, db372, api372];
if (autostart(api372) == true) { start(api372); }
for (member372 in core372) { if (status(member372) == RUNNING) {
    stop(member372);
} else {
    start(member372);
} }

process net373;
process db373 { depends_on: net373 };
process api373 { depends_on: net373, db373 };
group core373 = [net373, db373, api373];
if (autostart(api373) == false) { stop(api373); }
for (member373 in core373) { if (status(member373) == STOPPED) {
    stop(member373);
} else {
    start(member373);
} }

process net374;
process db374 { depends_on: net374 };
process api374 { depends_on: net374, db374 };
group core374 = [net374, db374, api374];
if (autostart(api374) == true) { enable(api374); }
for (member374 in core374) { if (status(member374) == ERROR) {
    stop(member374);
} else {
    start(member374);
} }

process net375;
process db375 { depends_on: net375 };
process api375 { depends_on: net375, db375 };
group core375 = [net375, db375, api375];
if (autostart(api375) == false) { disable(api375); }
for (member375 in core375) { if (status(member375) == RUNNING) {
    stop(member375);
} else {
    start(member375);
} }

process net376;
process db376 { depends_on: net376 };
process api376 { depends_on: net376, db376 };
group core376 = [net376, db376, api376];
if (autostart(api376) == true) { start(api376); }
for (member376 in core376) { if (status(member376) == STOPPED) {
    stop(member376);
} else {
    start(member376);
} }

process net377;
process db377 { depends_on: net377 };
process api377 { depends_on: net377, db377 };
group core377 = [net377, db377, api377];
if (autostart(api377) == false) { stop(api377); }
for (member377 in core377) { if (status(member377) == ERROR) {
    stop(member377);
} else {
    start(member377);
} }

process net378;
process db378 { depends_on: net378 };
process api378 { depends_on: net378, db378 };
group core378 = [net378, db378, api378];
if (autostart(api378) == true) { enable(api378); }
for (member378 in core378) { if (status(member378) == RUNNING) {
    stop(member378);
} else {
    start(member378);
} }

process net379;
process db379 { depends_on: net379 };
process api379 { depends_on: net379, db379 };
group core379 = [net379, db379, api379];
if (autostart(api379) == false) { disable(api379); }
for (member379 in core379) { if (status(member379) == STOPPED) {
    stop(member379);
} else {
    start(member379);
} }

process net380;
process db380 { depends_on: net380 };
process api380 { depends_on: net380, db380 };
group core380 = [net380, db380, api380];
if (autostart(api380) == true) { start(api380); }
for (member380 in core380) { if (status(member380) == ERROR) {
    stop(member380);
} else {
    start(member380);
} }

process net381;
process db381 { depends_on: net381 };
process api381 { depends_on: net381, db381 };
group core381 = [net381, db381, api381];
if (autostart(api381) == false) { stop(api381); }
for (member381 in core381) { if (status(member381) == RUNNING) {
    stop(member381);
} else {
    start(member381);
} }

process net382;
process db382 { depends_on: net382 };
process api382 { depends_on: net382, db382 };
group core382 = [net382, db382, api382];
if (autostart(api382) == true) { enable(api382); }
for (member382 in core382) { if (status(member382) == STOPPED) {
    stop(member382);
} else {
    start(member382);
} }

process net383;
process db383 { depends_on: net383 };
process api383 { depends_on: net383, db383 };
group core383 = [net383, db383, api383];
if (autostart(api383) == false) { disable(api383); }
for (member383 in core383) { if (status(member383) == ERROR) {
    stop(member383);
} else {
    start(member383);
} }

process net384;
process db384 { depends_on: net384 };
process api384 { depends_on: net384, db384 };
group core384 = [net384, db384, api384];
if (autostart(api384) == true) { start(api384); }
for (member384 in core384) { if (status(member384) == RUNNING) {
    stop(member384);
} else {
    start(member384);
} }

process net385;
process db385 { depends_on: net385 };
process api385 { depends_on: net385, db385 };
group core385 = [net385, db385, api385];
if (autostart(api385) == false) { stop(api385); }
for (member385 in core385) { if (status(member385) == STOPPED) {
    stop(member385);
} else {
    start(member385);
} }

process net386;
process db386 { depends_on: net386 };
process api386 { depends_on: net386, db386 };
group core386 = [net386, db386, api386];
if (autostart(api386) == true) { enable(api386); }
for (member386 in core386) { if (status(member386) == ERROR) {
    stop(member386);
} else {
    start(member386);
} }

process net387;
process db387 { depends_on: net387 };
process api387 { depends_on: net387, db387 };
group core387 = [net387, db387, api387];
if (autostart(api387) == false) { disable(api387); }
for (member387 in core387) { if (status(member387) == RUNNING) {
    stop(member387);
} else {
    start(member387);
} }

process net388;
process db388 { depends_on: net388 };
process api388 { depends_on: net388, db388 };
group core388 = [net388, db388, api388];
if (autostart(api388) == true) { start(api388); }
for (member388 in core388) { if (status(member388) == STOPPED) {
    stop(member388);
} else {
    start(member388);
} }

process net389;
process db389 { depends_on: net389 };
process api389 { depends_on: net389, db389 };
group core389 = [net389, db389, api389];
if (autostart(api389) == false) { stop(api389); }
for (member389 in core389) { if (status(member389) == ERROR) {
    stop(member389);
} else {
    start(member389);
} }

process net390;
process db390 { depends_on: net390 };
process api390 { depends_on: net390, db390 };
group core390 = [net390, db390, api390];
if (autostart(api390) == true) { enable(api390); }
for (member390 in core390) { if (status(member390) == RUNNING) {
    stop(member390);
} else {
    start(member390);
} }

process net391;
process db391 { depends_on: net391 };
process api391 { depends_on: net391, db391 };
group core391 = [net391, db391, api391];
if (autostart(api391) == false) { disable(api391); }
for (member391 in core391) { if (status(member391) == STOPPED) {
    stop(member391);
} else {
    start(member391);
} }

process net392;
process db392 { depends_on: net392 };
process api392 { depends_on: net392, db392 };
group core392 = [net392, db392, api392];
if (autostart(api392) == true) { start(api392); }
for (member392 in core392) { if (status(member392) == ERROR) {
    stop(member392);
} else {
    start(member392);
} }

process net393;
process db393 { depends_on: net393 };
process api393 { depends_on: net393, db393 };
group core393 = [net393, db393, api393];
if (autostart(api393) == false) { stop(api393); }
for (member393 in core393) { if (status(member393) == RUNNING) {
    stop(member393);
} else {
    start(member393);
} }

process net394;
process db394 { depends_on: net394 };
process api394 { depends_on: net394, db394 };
group core394 = [net394, db394, api394];
if (autostart(api394) == true) { enable(api394); }
for (member394 in core394) { if (status(member394) == STOPPED) {
    stop(member394);
} else {
    start(member394);
} }

process net395;
process db395 { depends_on: net395 };
process api395 { depends_on: net395, db395 };
group core395 = [net395, db395, api395];
if (autostart(api395) == false) { disable(api395); }
for (member395 in core395) { if (status(member395) == ERROR) {
    stop(member395);
} else {
    start(member395);
} }

process net396;
process db396 { depends_on: net396 };
process api396 { depends_on: net396, db396 };
group core396 = [net396, db396, api396];
if (autostart(api396) == true) { start(api396); }
for (member396 in core396) { if (status(member396) == RUNNING) {
    stop(member396);
} else {
    start(member396);
} }

process net397;
process db397 { depends_on: net397 };
process api397 { depends_on: net397, db397 };
group core397 = [net397, db397, api397];
if (autostart(api397) == false) { stop(api397); }
for (member397 in core397) { if (status(member397) == STOPPED) {
    stop(member397);
} else {
    start(member397);
} }

process net398;
process db398 { depends_on: net398 };
process api398 { depends_on: net398, db398 };
group core398 = [net398, db398, api398];
if (autostart(api398) == true) { enable(api398); }
for (member398 in core398) { if (status(member398) == ERROR) {
    stop(member398);
} else {
    start(member398);
} }

process net399;
process db399 { depends_on: net399 };
process api399 { depends_on: net399, db399 };
group core399 = [net399, db399, api399];
if (autostart(api399) == false) { disable(api399); }
for (member399 in core399) { if (status(member399) == RUNNING) {
    stop(member399);
} else {
    start(member399);
} }

process net400;
process db400 { depends_on: net400 };
process api400 { depends_on: net400, db400 };
group core400 = [net400, db400, api400];
if (autostart(api400) == true) { start(api400); }
for (member400 in core400) { if (status(member400) == STOPPED) {
    stop(member400);
} else {
    start(member400);
} }

process net401;
process db401 { depends_on: net401 };
process api401 { depends_on: net401, db401 };
group core401 = [net401, db401, api401];
if (autostart(api401) == false) { stop(api401); }
for (member401 in core401) { if (status(member401) == ERROR) {
    stop(member401);
} else {
    start(member401);
} }

process net402;
process db402 { depends_on: net402 };
process api402 { depends_on: net402, db402 };
group core402 = [net402, db402, api402];
if (autostart(api402) == true) { enable(api402); }
for (member402 in core402) { if (status(member402) == RUNNING) {
    stop(member402);
} else {
    start(member402);
} }

process net403;
process db403 { depends_on: net403 };
process api403 { depends_on: net403, db403 };
group core403 = [net403, db403, api403];
if (autostart(api403) == false) { disable(api403); }
for (member403 in core403) { if (status(member403) == STOPPED) {
    stop(member403);
} else {
    start(member403);
} }

process net404;
process db404 { depends_on: net404 };
process api404 { depends_on: net404, db404 };
group core404 = [net404, db404, api404];
if (autostart(api404) == true) { start(api404); }
for (member404 in core404) { if (status(member404) == ERROR) {
    stop(member404);
} else {
    start(member404);
} }

process net405;
process db405 { depends_on: net405 };
process api405 { depends_on: net405, db405 };
group core405 = [net405, db405, api405];
if (autostart(api405) == false) { stop(api405); }
for (member405 in core405) { if (status(member405) == RUNNING) {
    stop(member405);
} else {
    start(member405);
} }

process net406;
process db406 { depends_on: net406 };
process api406 { depends_on: net406, db406 };
group core406 = [net406, db406, api406];
if (autostart(api406) == true) { enable(api406); }
for (member406 in core406) { if (status(member406) == STOPPED) {
    stop(member406);
} else {
    start(member406);
} }

process net407;
process db407 { depends_on: net407 };
process api407 { depends_on: net407, db407 };
group core407 = [net407, db407, api407];
if (autostart(api407) == false) { disable(api407); }
for (member407 in core407) { if (status(member407) == ERROR) {
    stop(member407);
} else {
    start(member407);
} }

process net408;
process db408 { depends_on: net408 };
process api408 { depends_on: net408, db408 };
group core408 = [net408, db408, api408];
if (autostart(api408) == true) { start(api408); }
for (member408 in core408) { if (status(member408) == RUNNING) {
    stop(member408);
} else {
    start(member408);
} }

process net409;
process db409 { depends_on: net409 };
process api409 { depends_on: net409, db409 };
group core409 = [net409, db409, api409];
if (autostart(api409) == false) { stop(api409); }
for (member409 in core409) { if (status(member409) == STOPPED) {
    stop(member409);
} else {
    start(member409);
} }

process net410;
process db410 { depends_on: net410 };
process api410 { depends_on: net410, db410 };
group core410 = [net410, db410, api410];
if (autostart(api410) == true) { enable(api410); }
for (member410 in core410) { if (status(member410) == ERROR) {
    stop(member410);
} else {
    start(member410);
} }

process net411;
process db411 { depends_on: net411 };
process api411 { depends_on: net411, db411 };
group core411 = [net411, db411, api411];
if (autostart(api411) == false) { disable(api411); }
for (member411 in core411) { if (status(member411) == RUNNING) {
    stop(member411);
} else {
    start(member411);
} }

process net412;
process db412 { depends_on: net412 };
process api412 { depends_on: net412, db412 };
group core412 = [net412, db412, api412];
if (autostart(api412) == true) { start(api412); }
for (member412 in core412) { if (status(member412) == STOPPED) {
    stop(member412);
} else {
    start(member412);
} }

process net413;
process db413 { depends_on: net413 };
process api413 { depends_on: net413, db413 };
group core413 = [net413, db413, api413];
if (autostart(api413) == false) { stop(api413); }
for (member413 in core413) { if (status(member413) == ERROR) {
    stop(member413);
} else {
    start(member413);
} }

process net414;
process db414 { depends_on: net414 };
process api414 { depends_on: net414, db414 };
group core414 = [net414, db414, api414];
if (autostart(api414) == true) { enable(api414); }
for (member414 in core414) { if (status(member414) == RUNNING) {
    stop(member414);
} else {
    start(member414);
} }

process net415;
process db415 { depends_on: net415 };
process api415 { depends_on: net415, db415 };
group core415 = [net415, db415, api415];
if (autostart(api415) == false) { disable(api415); }
for (member415 in core415) { if (status(member415) == STOPPED) {
    stop(member415);
} else {
    start(member415);
} }

process net416;
process db416 { depends_on: net416 };
process api416 { depends_on: net416, db416 };
group core416 = [net416, db416, api416];
if (autostart(api416) == true) { start(api416); }
for (member416 in core416) { if (status(member416) == ERROR) {
    stop(member416);
} else {
    start(member416);
} }

process net417;
process db417 { depends_on: net417 };
process api417 { depends_on: net417, db417 };
group core417 = [net417, db417, api417];
if (autostart(api417) == false) { stop(api417); }
for (member417 in core417) { if (status(member417) == RUNNING) {
    stop(member417);
} else {
    start(member417);
} }

process net418;
process db418 { depends_on: net418 };
process api418 { depends_on: net418, db418 };
group core418 = [net418, db418, api418];
if (autostart(api418) == true) { enable(api418); }
for (member418 in core418) { if (status(member418) == STOPPED) {
    stop(member418);
} else {
    start(member418);
} }

process net419;
process db419 { depends_on: net419 };
process api419 { depends_on: net419, db419 };
group core419 = [net419, db419, api419];
if (autostart(api419) == false) { disable(api419); }
for (member419 in core419) { if (status(member419) == ERROR) {
    stop(member419);
} else {
    start(member419);
} }

process net420;
process db420 { depends_on: net420 };
process api420 { depends_on: net420, db420 };
group core420 = [net420, db420, api420];
if (autostart(api420) == true) { start(api420); }
for (member420 in core420) { if (status(member420) == RUNNING) {
    stop(member420);
} else {
    start(member420);
} }

process net421;
process db421 { depends_on: net421 };
process api421 { depends_on: net421, db421 };
group core421 = [net421, db421, api421];
if (autostart(api421) == false) { stop(api421); }
for (member421 in core421) { if (status(member421) == STOPPED) {
    stop(member421);
} else {
    start(member421);
} }

process net422;
process db422 { depends_on: net422 };
process api422 { depends_on: net422, db422 };
group core422 = [net422, db422, api422];
if (autostart(api422) == true) { enable(api422); }
for (member422 in core422) { if (status(member422) == ERROR) {
    stop(member422);
} else {
    start(member422);
} }

process net423;
process db423 { depends_on: net423 };
process api423 { depends_on: net423, db423 };
group core423 = [net423, db423, api423];
if (autostart(api423) == false) { disable(api423); }
for (member423 in core423) { if (status(member423) == RUNNING) {
    stop(member423);
} else {
    start(member423);
} }

process net424;
process db424 { depends_on: net424 };
process api424 { depends_on: net424, db424 };
group core424 = [net424, db424, api424];
if (autostart(api424) == true) { start(api424); }
for (member424 in core424) { if (status(member424) == STOPPED) {
    stop(member424);
} else {
    start(member424);
} }

process net425;
process db425 { depends_on: net425 };
process api425 { depends_on: net425, db425 };
group core425 = [net425, db425, api425];
if (autostart(api425) == false) { stop(api425); }
for (member425 in core425) { if (status(member425) == ERROR) {
    stop(member425);
} else {
    start(member425);
} }

process net426;
process db426 { depends_on: net426 };
process api426 { depends_on: net426, db426 };
group core426 = [net426, db426, api426];
if (autostart(api426) == true) { enable(api426); }
for (member426 in core426) { if (status(member426) == RUNNING) {
    stop(member426);
} else {
    start(member426);
} }

process net427;
process db427 { depends_on: net427 };
process api427 { depends_on: net427, db427 };
group core427 = [net427, db427, api427];
if (autostart(api427) == false) { disable(api427); }
for (member427 in core427) { if (status(member427) == STOPPED) {
    stop(member427);
} else {
    start(member427);
} }

process net428;
process db428 { depends_on: net428 };
process api428 { depends_on: net428, db428 };
group core428 = [net428, db428, api428];
if (autostart(api428) == true) { start(api428); }
for (member428 in core428) { if (status(member428) == ERROR) {
    stop(member428);
} else {
    start(member428);
} }

process net429;
process db429 { depends_on: net429 };
process api429 { depends_on: net429, db429 };
group core429 = [net429, db429, api429];
if (autostart(api429) == false) { stop(api429); }
for (member429 in core429) { if (status(member429) == RUNNING) {
    stop(member429);
} else {
    start(member429);
} }

process net430;
process db430 { depends_on: net430 };
process api430 { depends_on: net430, db430 };
group core430 = [net430, db430, api430];
if (autostart(api430) == true) { enable(api430); }
for (member430 in core430) { if (status(member430) == STOPPED) {
    stop(member430);
} else {
    start(member430);
} }

process net431;
process db431 { depends_on: net431 };
process api431 { depends_on: net431, db431 };
group core431 = [net431, db431, api431];
if (autostart(api431) == false) { disable(api431); }
for (member431 in core431) { if (status(member431) == ERROR) {
    stop(member431);
} else {
    start(member431);
} }

process net432;
process db432 { depends_on: net432 };
process api432 { depends_on: net432, db432 };
group core432 = [net432, db432, api432];
if (autostart(api432) == true) { start(api432); }
for (member432 in core432) { if (status(member432) == RUNNING) {
    stop(member432);
} else {
    start(member432);
} }

process net433;
process db433 { depends_on: net433 };
process api433 { depends_on: net433, db433 };
group core433 = [net433, db433, api433];
if (autostart(api433) == false) { stop(api433); }
for (member433 in core433) { if (status(member433) == STOPPED) {
    stop(member433);
} else {
    start(member433);
} }

process net434;
process db434 { depends_on: net434 };
process api434 { depends_on: net434, db434 };
group core434 = [net434, db434, api434];
if (autostart(api434) == true) { enable(api434); }
for (member434 in core434) { if (status(member434) == ERROR) {
    stop(member434);
} else {
    start(member434);
} }

process net435;
process db435 { depends_on: net435 };
process api435 { depends_on: net435, db435 };
group core435 = [net435, db435, api435];
if (autostart(api435) == false) { disable(api435); }
for (member435 in core435) { if (status(member435) == RUNNING) {
    stop(member435);
} else {
    start(member435);
} }

process net436;
process db436 { depends_on: net436 };
process api436 { depends_on: net436, db436 };
group core436 = [net436, db436, api436];
if (autostart(api436) == true) { start(api436); }
for (member436 in core436) { if (status(member436) == STOPPED) {
    stop(member436);
} else {
    start(member436);
} }

process net437;
process db437 { depends_on: net437 };
process api437 { depends_on: net437, db437 };
group core437 = [net437, db437, api437];
if (autostart(api437) == false) { stop(api437); }
for (member437 in core437) { if (status(member437) == ERROR) {
    stop(member437);
} else {
    start(member437);
} }

process net438;
process db438 { depends_on: net438 };
process api438 { depends_on: net438, db438 };
group core438 = [net438, db438, api438];
if (autostart(api438) == true) { enable(api438); }
for (member438 in core438) { if (status(member438) == RUNNING) {
    stop(member438);
} else {
    start(member438);
} }

process net439;
process db439 { depends_on: net439 };
process api439 { depends_on: net439, db439 };
group core439 = [net439, db439, api439];
if (autostart(api439) == false) { disable(api439); }
for (member439 in core439) { if (status(member439) == STOPPED) {
    stop(member439);
} else {
    start(member439);
} }

process net440;
process db440 { depends_on: net440 };
process api440 { depends_on: net440, db440 };
group core440 = [net440, db440, api440];
if (autostart(api440) == true) { start(api440); }
for (member440 in core440) { if (status(member440) == ERROR) {
    stop(member440);
} else {
    start(member440);
} }

process net441;
process db441 { depends_on: net441 };
process api441 { depends_on: net441, db441 };
group core441 = [net441, db441, api441];
if (autostart(api441) == false) { stop(api441); }
for (member441 in core441) { if (status(member441) == RUNNING) {
    stop(member441);
} else {
    start(member441);
} }

process net442;
process db442 { depends_on: net442 };
process api442 { depends_on: net442, db442 };
group core442 = [net442, db442, api442];
if (autostart(api442) == true) { enable(api442); }
for (member442 in core442) { if (status(member442) == STOPPED) {
    stop(member442);
} else {
    start(member442);
} }

process net443;
process db443 { depends_on: net443 };
process api443 { depends_on: net443, db443 };
group core443 = [net443, db443, api443];
if (autostart(api443) == false) { disable(api443); }
for (member443 in core443) { if (status(member443) == ERROR) {
    stop(member443);
} else {
    start(member443);
} }

process net444;
process db444 { depends_on: net444 };
process api444 { depends_on: net444, db444 };
group core444 = [net444, db444, api444];
if (autostart(api444) == true) { start(api444); }
for (member444 in core444) { if (status(member444) == RUNNING) {
    stop(member444);
} else {
    start(member444);
} }

process net445;
process db445 { depends_on: net445 };
process api445 { depends_on: net445, db445 };
group core445 = [net445, db445, api445];
if (autostart(api445) == false) { stop(api445); }
for (member445 in core445) { if (status(member445) == STOPPED) {
    stop(member445);
} else {
    start(member445);
} }

process net446;
process db446 { depends_on: net446 };
process api446 { depends_on: net446, db446 };
group core446 = [net446, db446, api446];
if (autostart(api446) == true) { enable(api446); }
for (member446 in core446) { if (status(member446) == ERROR) {
    stop(member446);
} else {
    start(member446);
} }

process net447;
process db447 { depends_on: net447 };
process api447 { depends_on: net447, db447 };
group core447 = [net447, db447, api447];
if (autostart(api447) == false) { disable(api447); }
for (member447 in core447) { if (status(member447) == RUNNING) {
    stop(member447);
} else {
    start(member447);
} }

process net448;
process db448 { depends_on: net448 };
process api448 { depends_on: net448, db448 };
group core448 = [net448, db448, api448];
if (autostart(api448) == true) { start(api448); }
for (member448 in core448) { if (status(member448) == STOPPED) {
    stop(member448);
} else {
    start(member448);
} }

process net449;
process db449 { depends_on: net449 };
process api449 { depends_on: net449, db449 };
group core449 = [net449, db449, api449];
if (autostart(api449) == false) { stop(api449); }
for (member449 in core449) { if (status(member449) == ERROR) {
    stop(member449);
} else {
    start(member449);
} }

process net450;
process db450 { depends_on: net450 };
process api450 { depends_on: net450, db450 };
group core450 = [net450, db450, api450];
if (autostart(api450) == true) { enable(api450); }
for (member450 in core450) { if (status(member450) == RUNNING) {
    stop(member450);
} else {
    start(member450);
} }

process net451;
process db451 { depends_on: net451 };
process api451 { depends_on: net451, db451 };
group core451 = [net451, db451, api451];
if (autostart(api451) == false) { disable(api451); }
for (member451 in core451) { if (status(member451) == STOPPED) {
    stop(member451);
} else {
    start(member451);
} }

process net452;
process db452 { depends_on: net452 };
process api452 { depends_on: net452, db452 };
group core452 = [net452, db452, api452];
if (autostart(api452) == true) { start(api452); }
for (member452 in core452) { if (status(member452) == ERROR) {
    stop(member452);
} else {
    start(member452);
} }

process net453;
process db453 { depends_on: net453 };
process api453 { depends_on: net453, db453 };
group core453 = [net453, db453, api453];
if (autostart(api453) == false) { stop(api453); }
for (member453 in core453) { if (status(member453) == RUNNING) {
    stop(member453);
} else {
    start(member453);
} }

process net454;
process db454 { depends_on: net454 };
process api454 { depends_on: net454, db454 };
group core454 = [net454, db454, api454];
if (autostart(api454) == true) { enable(api454); }
for (member454 in core454) { if (status(member454) == STOPPED) {
    stop(member454);
} else {
    start(member454);
} }

process net455;
process db455 { depends_on: net455 };
process api455 { depends_on: net455, db455 };
group core455 = [net455, db455, api455];
if (autostart(api455) == false) { disable(api455); }
for (member455 in core455) { if (status(member455) == ERROR) {
    stop(member455);
} else {
    start(member455);
} }

process net456;
process db456 { depends_on: net456 };
process api456 { depends_on: net456, db456 };
group core456 = [net456, db456, api456];
if (autostart(api456) == true) { start(api456); }
for (member456 in core456) { if (status(member456) == RUNNING) {
    stop(member456);
} else {
    start(member456);
} }

process net457;
process db457 { depends_on: net457 };
process api457 { depends_on: net457, db457 };
group core457 = [net457, db457, api457];
if (autostart(api457) == false) { stop(api457); }
for (member457 in core457) { if (status(member457) == STOPPED) {
    stop(member457);
} else {
    start(member457);
} }

process net458;
process db458 { depends_on: net458 };
process api458 { depends_on: net458, db458 };
group core458 = [net458, db458, api458];
if (autostart(api458) == true) { enable(api458); }
for (member458 in core458) { if (status(member458) == ERROR) {
    stop(member458);
} else {
    start(member458);
} }

process net459;
process db459 { depends_on: net459 };
process api459 { depends_on: net459, db459 };
group core459 = [net459, db459, api459];
if (autostart(api459) == false) { disable(api459); }
for (member459 in core459) { if (status(member459) == RUNNING) {
    stop(member459);
} else {
    start(member459);
} }

process net460;
process db460 { depends_on: net460 };
process api460 { depends_on: net460, db460 };
group core460 = [net460, db460, api460];
if (autostart(api460) == true) { start(api460); }
for (member460 in core460) { if (status(member460) == STOPPED) {
    stop(member460);
} else {
    start(member460);
} }

process net461;
process db461 { depends_on: net461 };
process api461 { depends_on: net461, db461 };
group core461 = [net461, db461, api461];
if (autostart(api461) == false) { stop(api461); }
for (member461 in core461) { if (status(member461) == ERROR) {
    stop(member461);
} else {
    start(member461);
} }

process net462;
process db462 { depends_on: net462 };
process api462 { depends_on: net462, db462 };
group core462 = [net462, db462, api462];
if (autostart(api462) == true) { enable(api462); }
for (member462 in core462) { if (status(member462) == RUNNING) {
    stop(member462);
} else {
    start(member462);
} }

process net463;
process db463 { depends_on: net463 };
process api463 { depends_on: net463, db463 };
group core463 = [net463, db463, api463];
if (autostart(api463) == false) { disable(api463); }
for (member463 in core463) { if (status(member463) == STOPPED) {
    stop(member463);
} else {
    start(member463);
} }

process net464;
process db464 { depends_on: net464 };
process api464 { depends_on: net464, db464 };
group core464 = [net464, db464, api464];
if (autostart(api464) == true) { start(api464); }
for (member464 in core464) { if (status(member464) == ERROR) {
    stop(member464);
} else {
    start(member464);
} }

process net465;
process db465 { depends_on: net465 };
process api465 { depends_on: net465, db465 };
group core465 = [net465, db465, api465];
if (autostart(api465) == false) { stop(api465); }
for (member465 in core465) { if (status(member465) == RUNNING) {
    stop(member465);
} else {
    start(member465);
} }

process net466;
process db466 { depends_on: net466 };
process api466 { depends_on: net466, db466 };
group core466 = [net466, db466, api466];
if (autostart(api466) == true) { enable(api466); }
for (member466 in core466) { if (status(member466) == STOPPED) {
    stop(member466);
} else {
    start(member466);
} }

process net467;
process db467 { depends_on: net467 };
process api467 { depends_on: net467, db467 };
group core467 = [net467, db467, api467];
if (autostart(api467) == false) { disable(api467); }
for (member467 in core467) { if (status(member467) == ERROR) {
    stop(member467);
} else {
    start(member467);
} }

process net468;
process db468 { depends_on: net468 };
process api468 { depends_on: net468, db468 };
group core468 = [net468, db468, api468];
if (autostart(api468) == true) { start(api468); }
for (member468 in core468) { if (status(member468) == RUNNING) {
    stop(member468);
} else {
    start(member468);
} }

process net469;
process db469 { depends_on: net469 };
process api469 { depends_on: net469, db469 };
group core469 = [net469, db469, api469];
if (autostart(api469) == false) { stop(api469); }
for (member469 in core469) { if (status(member469) == STOPPED) {
    stop(member469);
} else {
    start(member469);
} }

process net470;
process db470 { depends_on: net470 };
process api470 { depends_on: net470, db470 };
group core470 = [net470, db470, api470];
if (autostart(api470) == true) { enable(api470); }
for (member470 in core470) { if (status(member470) == ERROR) {
    stop(member470);
} else {
    start(member470);
} }

process net471;
process db471 { depends_on: net471 };
process api471 { depends_on: net471, db471 };
group core471 = [net471, db471, api471];
if (autostart(api471) == false) { disable(api471); }
for (member471 in core471) { if (status(member471) == RUNNING) {
    stop(member471);
} else {
    start(member471);
} }

process net472;
process db472 { depends_on: net472 };
process api472 { depends_on: net472, db472 };
group core472 = [net472, db472, api472];
if (autostart(api472) == true) { start(api472); }
for (member472 in core472) { if (status(member472) == STOPPED) {
    stop(member472);
} else {
    start(member472);
} }

process net473;
process db473 { depends_on: net473 };
process api473 { depends_on: net473, db473 };
group core473 = [net473, db473, api473];
if (autostart(api473) == false) { stop(api473); }
for (member473 in core473) { if (status(member473) == ERROR) {
    stop(member473);
} else {
    start(member473);
} }

process net474;
process db474 { depends_on: net474 };
process api474 { depends_on: net474, db474 };
group core474 = [net474, db474, api474];
if (autostart(api474) == true) { enable(api474); }
for (member474 in core474) { if (status(member474) == RUNNING) {
    stop(member474);
} else {
    start(member474);
} }

process net475;
process db475 { depends_on: net475 };
process api475 { depends_on: net475, db475 };
group core475 = [net475, db475, api475];
if (autostart(api475) == false) { disable(api475); }
for (member475 in core475) { if (status(member475) == STOPPED) {
    stop(member475);
} else {
    start(member475);
} }

process net476;
process db476 { depends_on: net476 };
process api476 { depends_on: net476, db476 };
group core476 = [net476, db476, api476];
if (autostart(api476) == true) { start(api476); }
for (member476 in core476) { if (status(member476) == ERROR) {
    stop(member476);
} else {
    start(member476);
} }

process net477;
process db477 { depends_on: net477 };
process api477 { depends_on: net477, db477 };
group core477 = [net477, db477, api477];
if (autostart(api477) == false) { stop(api477); }
for (member477 in core477) { if (status(member477) == RUNNING) {
    stop(member477);
} else {
    start(member477);
} }

process net478;
process db478 { depends_on: net478 };
process api478 { depends_on: net478, db478 };
group core478 = [net478, db478, api478];
if (autostart(api478) == true) { enable(api478); }
for (member478 in core478) { if (status(member478) == STOPPED) {
    stop(member478);
} else {
    start(member478);
} }

process net479;
process db479 { depends_on: net479 };
process api479 { depends_on: net479, db479 };
group core479 = [net479, db479, api479];
if (autostart(api479) == false) { disable(api479); }
for (member479 in core479) { if (status(member479) == ERROR) {
    stop(member479);
} else {
    start(member479);
} }

process net480;
process db480 { depends_on: net480 };
process api480 { depends_on: net480, db480 };
group core480 = [net480, db480, api480];
if (autostart(api480) == true) { start(api480); }
for (member480 in core480) { if (status(member480) == RUNNING) {
    stop(member480);
} else {
    start(member480);
} }

process net481;
process db481 { depends_on: net481 };
process api481 { depends_on: net481, db481 };
group core481 = [net481, db481, api481];
if (autostart(api481) == false) { stop(api481); }
for (member481 in core481) { if (status(member481) == STOPPED) {
    stop(member481);
} else {
    start(member481);
} }

process net482;
process db482 { depends_on: net482 };
process api482 { depends_on: net482, db482 };
group core482 = [net482, db482, api482];
if (autostart(api482) == true) { enable(api482); }
for (member482 in core482) { if (status(member482) == ERROR) {
    stop(member482);
} else {
    start(member482);
} }

process net483;
process db483 { depends_on: net483 };
process api483 { depends_on: net483, db483 };
group core483 = [net483, db483, api483];
if (autostart(api483) == false) { disable(api483); }
for (member483 in core483) { if (status(member483) == RUNNING) {
    stop(member483);
} else {
    start(member483);
} }

process net484;
process db484 { depends_on: net484 };
process api484 { depends_on: net484, db484 };
group core484 = [net484, db484, api484];
if (autostart(api484) == true) { start(api484); }
for (member484 in core484) { if (status(member484) == STOPPED) {
    stop(member484);
} else {
    start(member484);
} }

process net485;
process db485 { depends_on: net485 };
process api485 { depends_on: net485, db485 };
group core485 = [net485, db485, api485];
if (autostart(api485) == false) { stop(api485); }
for (member485 in core485) { if (status(member485) == ERROR) {
    stop(member485);
} else {
    start(member485);
} }

process net486;
process db486 { depends_on: net486 };
process api486 { depends_on: net486, db486 };
group core486 = [net486, db486, api486];
if (autostart(api486) == true) { enable(api486); }
for (member486 in core486) { if (status(member486) == RUNNING) {
    stop(member486);
} else {
    start(member486);
} }

process net487;
process db487 { depends_on: net487 };
process api487 { depends_on: net487, db487 };
group core487 = [net487, db487, api487];
if (autostart(api487) == false) { disable(api487); }
for (member487 in core487) { if (status(member487) == STOPPED) {
    stop(member487);
} else {
    start(member487);
} }

process net488;
process db488 { depends_on: net488 };
process api488 { depends_on: net488, db488 };
group core488 = [net488, db488, api488];
if (autostart(api488) == true) { start(api488); }
for (member488 in core488) { if (status(member488) == ERROR) {
    stop(member488);
} else {
    start(member488);
} }

process net489;
process db489 { depends_on: net489 };
process api489 { depends_on: net489, db489 };
group core489 = [net489, db489, api489];
if (autostart(api489) == false) { stop(api489); }
for (member489 in core489) { if (status(member489) == RUNNING) {
    stop(member489);
} else {
    start(member489);
} }

process net490;
process db490 { depends_on: net490 };
process api490 { depends_on: net490, db490 };
group core490 = [net490, db490, api490];
if (autostart(api490) == true) { enable(api490); }
for (member490 in core490) { if (status(member490) == STOPPED) {
    stop(member490);
} else {
    start(member490);
} }

process net491;
process db491 { depends_on: net491 };
process api491 { depends_on: net491, db491 };
group core491 = [net491, db491, api491];
if (autostart(api491) == false) { disable(api491); }
for (member491 in core491) { if (status(member491) == ERROR) {
    stop(member491);
} else {
    start(member491);
} }

process net492;
process db492 { depends_on: net492 };
process api492 { depends_on: net492, db492 };
group core492 = [net492, db492, api492];
if (autostart(api492) == true) { start(api492); }
for (member492 in core492) { if (status(member492) == RUNNING) {
    stop(member492);
} else {
    start(member492);
} }

process net493;
process db493 { depends_on: net493 };
process api493 { depends_on: net493, db493 };
group core493 = [net493, db493, api493];
if (autostart(api493) == false) { stop(api493); }
for (member493 in core493) { if (status(member493) == STOPPED) {
    stop(member493);
} else {
    start(member493);
} }

process net494;
process db494 { depends_on: net494 };
process api494 { depends_on: net494, db494 };
group core494 = [net494, db494, api494];
if (autostart(api494) == true) { enable(api494); }
for (member494 in core494) { if (status(member494) == ERROR) {
    stop(member494);
} else {
    start(member494);
} }

process net495;
process db495 { depends_on: net495 };
process api495 { depends_on: net495, db495 };
group core495 = [net495, db495, api495];
if (autostart(api495) == false) { disable(api495); }
for (member495 in core495) { if (status(member495) == RUNNING) {
    stop(member495);
} else {
    start(member495);
} }

process net496;
process db496 { depends_on: net496 };
process api496 { depends_on: net496, db496 };
group core496 = [net496, db496, api496];
if (autostart(api496) == true) { start(api496); }
for (member496 in core496) { if (status(member496) == STOPPED) {
    stop(member496);
} else {
    start(member496);
} }

process net497;
process db497 { depends_on: net497 };
process api497 { depends_on: net497, db497 };
group core497 = [net497, db497, api497];
if (autostart(api497) == false) { stop(api497); }
for (member497 in core497) { if (status(member497) == ERROR) {
    stop(member497);
} else {
    start(member497);
} }

process net498;
process db498 { depends_on: net498 };
process api498 { depends_on: net498, db498 };
group core498 = [net498, db498, api498];
if (autostart(api498) == true) { enable(api498); }
for (member498 in core498) { if (status(member498) == RUNNING) {
    stop(member498);
} else {
    start(member498);
} }

process net499;
process db499 { depends_on: net499 };
process api499 { depends_on: net499, db499 };
group core499 = [net499, db499, api499];
if (autostart(api499) == false) { disable(api499); }
for (member499 in core499) { if (status(member499) == STOPPED) {
    stop(member499);
} else {
    start(member499);
} }

process net500;
process db500 { depends_on: net500 };
process api500 { depends_on: net500, db500 };
group core500 = [net500, db500, api500];
if (autostart(api500) == true) { start(api500); }
for (member500 in core500) { if (status(member500) == ERROR) {
    stop(member500);
} else {
    start(member500);
} }

process net501;
process db501 { depends_on: net501 };
process api501 { depends_on: net501, db501 };
group core501 = [net501, db501, api501];
if (autostart(api501) == false) { stop(api501); }
for (member501 in core501) { if (status(member501) == RUNNING) {
    stop(member501);
} else {
    start(member501);
} }

process net502;
process db502 { depends_on: net502 };
process api502 { depends_on: net502, db502 };
group core502 = [net502, db502, api502];
if (autostart(api502) == true) { enable(api502); }
for (member502 in core502) { if (status(member502) == STOPPED) {
    stop(member502);
} else {
    start(member502);
} }

process net503;
process db503 { depends_on: net503 };
process api503 { depends_on: net503, db503 };
group core503 = [net503, db503, api503];
if (autostart(api503) == false) { disable(api503); }
for (member503 in core503) { if (status(member503) == ERROR) {
    stop(member503);
} else {
    start(member503);
} }

process net504;
process db504 { depends_on: net504 };
process api504 { depends_on: net504, db504 };
group core504 = [net504, db504, api504];
if (autostart(api504) == true) { start(api504); }
for (member504 in core504) { if (status(member504) == RUNNING) {
    stop(member504);
} else {
    start(member504);
} }

process net505;
process db505 { depends_on: net505 };
process api505 { depends_on: net505, db505 };
group core505 = [net505, db505, api505];
if (autostart(api505) == false) { stop(api505); }
for (member505 in core505) { if (status(member505) == STOPPED) {
    stop(member505);
} else {
    start(member505);
} }

process net506;
process db506 { depends_on: net506 };
process api506 { depends_on: net506, db506 };
group core506 = [net506, db506, api506];
if (autostart(api506) == true) { enable(api506); }
for (member506 in core506) { if (status(member506) == ERROR) {
    stop(member506);
} else {
    start(member506);
} }

process net507;
process db507 { depends_on: net507 };
process api507 { depends_on: net507, db507 };
group core507 = [net507, db507, api507];
if (autostart(api507) == false) { disable(api507); }
for (member507 in core507) { if (status(member507) == RUNNING) {
    stop(member507);
} else {
    start(member507);
} }

process net508;
process db508 { depends_on: net508 };
process api508 { depends_on: net508, db508 };
group core508 = [net508, db508, api508];
if (autostart(api508) == true) { start(api508); }
for (member508 in core508) { if (status(member508) == STOPPED) {
    stop(member508);
} else {
    start(member508);
} }

process net509;
process db509 { depends_on: net509 };
process api509 { depends_on: net509, db509 };
group core509 = [net509, db509, api509];
if (autostart(api509) == false) { stop(api509); }
for (member509 in core509) { if (status(member509) == ERROR) {
    stop(member509);
} else {
    start(member509);
} }

process net510;
process db510 { depends_on: net510 };
process api510 { depends_on: net510, db510 };
group core510 = [net510, db510, api510];
if (autostart(api510) == true) { enable(api510); }
for (member510 in core510) { if (status(member510) == RUNNING) {
    stop(member510);
} else {
    start(member510);
} }

process net511;
process db511 { depends_on: net511 };
process api511 { depends_on: net511, db511 };
group core511 = [net511, db511, api511];
if (autostart(api511) == false) { disable(api511); }
for (member511 in core511) { if (status(member511) == STOPPED) {
    stop(member511);
} else {
    start(member511);
} }

process net512;
process db512 { depends_on: net512 };
process api512 { depends_on: net512, db512 };
group core512 = [net512, db512, api512];
if (autostart(api512) == true) { start(api512); }
for (member512 in core512) { if (status(member512) == ERROR) {
    stop(member512);
} else {
    start(member512);
} }

process net513;
process db513 { depends_on: net513 };
process api513 { depends_on: net513, db513 };
group core513 = [net513, db513, api513];
if (autostart(api513) == false) { stop(api513); }
for (member513 in core513) { if (status(member513) == RUNNING) {
    stop(member513);
} else {
    start(member513);
} }

process net514;
process db514 { depends_on: net514 };
process api514 { depends_on: net514, db514 };
group core514 = [net514, db514, api514];
if (autostart(api514) == true) { enable(api514); }
for (member514 in core514) { if (status(member514) == STOPPED) {
    stop(member514);
} else {
    start(member514);
} }

process net515;
process db515 { depends_on: net515 };
process api515 { depends_on: net515, db515 };
group core515 = [net515, db515, api515];
if (autostart(api515) == false) { disable(api515); }
for (member515 in core515) { if (status(member515) == ERROR) {
    stop(member515);
} else {
    start(member515);
} }

process net516;
process db516 { depends_on: net516 };
process api516 { depends_on: net516, db516 };
group core516 = [net516, db516, api516];
if (autostart(api516) == true) { start(api516); }
for (member516 in core516) { if (status(member516) == RUNNING) {
    stop(member516);
} else {
    start(member516);
} }

process net517;
process db517 { depends_on: net517 };
process api517 { depends_on: net517, db517 };
group core517 = [net517, db517, api517];
if (autostart(api517) == false) { stop(api517); }
for (member517 in core517) { if (status(member517) == STOPPED) {
    stop(member517);
} else {
    start(member517);
} }

process net518;
process db518 { depends_on: net518 };
process api518 { depends_on: net518, db518 };
group core518 = [net518, db518, api518];
if (autostart(api518) == true) { enable(api518); }
for (member518 in core518) { if (status(member518) == ERROR) {
    stop(member518);
} else {
    start(member518);
} }

process net519;
process db519 { depends_on: net519 };
process api519 { depends_on: net519, db519 };
group core519 = [net519, db519, api519];
if (autostart(api519) == false) { disable(api519); }
for (member519 in core519) { if (status(member519) == RUNNING) {
    stop(member519);
} else {
    start(member519);
} }

process net520;
process db520 { depends_on: net520 };
process api520 { depends_on: net520, db520 };
group core520 = [net520, db520, api520];
if (autostart(api520) == true) { start(api520); }
for (member520 in core520) { if (status(member520) == STOPPED) {
    stop(member520);
} else {
    start(member520);
} }

process net521;
process db521 { depends_on: net521 };
process api521 { depends_on: net521, db521 };
group core521 = [net521, db521, api521];
if (autostart(api521) == false) { stop(api521); }
for (member521 in core521) { if (status(member521) == ERROR) {
    stop(member521);
} else {
    start(member521);
} }

process net522;
process db522 { depends_on: net522 };
process api522 { depends_on: net522, db522 };
group core522 = [net522, db522, api522];
if (autostart(api522) == true) { enable(api522); }
for (member522 in core522) { if (status(member522) == RUNNING) {
    stop(member522);
} else {
    start(member522);
} }

process net523;
process db523 { depends_on: net523 };
process api523 { depends_on: net523, db523 };
group core523 = [net523, db523, api523];
if (autostart(api523) == false) { disable(api523); }
for (member523 in core523) { if (status(member523) == STOPPED) {
    stop(member523);
} else {
    start(member523);
} }

process net524;
process db524 { depends_on: net524 };
process api524 { depends_on: net524, db524 };
group core524 = [net524, db524, api524];
if (autostart(api524) == true) { start(api524); }
for (member524 in core524) { if (status(member524) == ERROR) {
    stop(member524);
} else {
    start(member524);
} }

process net525;
process db525 { depends_on: net525 };
process api525 { depends_on: net525, db525 };
group core525 = [net525, db525, api525];
if (autostart(api525) == false) { stop(api525); }
for (member525 in core525) { if (status(member525) == RUNNING) {
    stop(member525);
} else {
    start(member525);
} }

process net526;
process db526 { depends_on: net526 };
process api526 { depends_on: net526, db526 };
group core526 = [net526, db526, api526];
if (autostart(api526) == true) { enable(api526); }
for (member526 in core526) { if (status(member526) == STOPPED) {
    stop(member526);
} else {
    start(member526);
} }

process net527;
process db527 { depends_on: net527 };
process api527 { depends_on: net527, db527 };
group core527 = [net527, db527, api527];
if (autostart(api527) == false) { disable(api527); }
for (member527 in core527) { if (status(member527) == ERROR) {
    stop(member527);
} else {
    start(member527);
} }

process net528;
process db528 { depends_on: net528 };
process api528 { depends_on: net528, db528 };
group core528 = [net528, db528, api528];
if (autostart(api528) == true) { start(api528); }
for (member528 in core528) { if (status(member528) == RUNNING) {
    stop(member528);
} else {
    start(member528);
} }

process net529;
process db529 { depends_on: net529 };
process api529 { depends_on: net529, db529 };
group core529 = [net529, db529, api529];
if (autostart(api529) == false) { stop(api529); }
for (member529 in core529) { if (status(member529) == STOPPED) {
    stop(member529);
} else {
    start(member529);
} }

process net530;
process db530 { depends_on: net530 };
process api530 { depends_on: net530, db530 };
group core530 = [net530, db530, api530];
if (autostart(api530) == true) { enable(api530); }
for (member530 in core530) { if (status(member530) == ERROR) {
    stop(member530);
} else {
    start(member530);
} }

process net531;
process db531 { depends_on: net531 };
process api531 { depends_on: net531, db531 };
group core531 = [net531, db531, api531];
if (autostart(api531) == false) { disable(api531); }
for (member531 in core531) { if (status(member531) == RUNNING) {
    stop(member531);
} else {
    start(member531);
} }

process net532;
process db532 { depends_on: net532 };
process api532 { depends_on: net532, db532 };
group core532 = [net532, db532, api532];
if (autostart(api532) == true) { start(api532); }
for (member532 in core532) { if (status(member532) == STOPPED) {
    stop(member532);
} else {
    start(member532);
} }

process net533;
process db533 { depends_on: net533 };
process api533 { depends_on: net533, db533 };
group core533 = [net533, db533, api533];
if (autostart(api533) == false) { stop(api533); }
for (member533 in core533) { if (status(member533) == ERROR) {
    stop(member533);
} else {
    start(member533);
} }

process net534;
process db534 { depends_on: net534 };
process api534 { depends_on: net534, db534 };
group core534 = [net534, db534, api534];
if (autostart(api534) == true) { enable(api534); }
for (member534 in core534) { if (status(member534) == RUNNING) {
    stop(member534);
} else {
    start(member534);
} }

process net535;
process db535 { depends_on: net535 };
process api535 { depends_on: net535, db535 };
group core535 = [net535, db535, api535];
if (autostart(api535) == false) { disable(api535); }
for (member535 in core535) { if (status(member535) == STOPPED) {
    stop(member535);
} else {
    start(member535);
} }

process net536;
process db536 { depends_on: net536 };
process api536 { depends_on: net536, db536 };
group core536 = [net536, db536, api536];
if (autostart(api536) == true) { start(api536); }
for (member536 in core536) { if (status(member536) == ERROR) {
    stop(member536);
} else {
    start(member536);
} }

process net537;
process db537 { depends_on: net537 };
process api537 { depends_on: net537, db537 };
group core537 = [net537, db537, api537];
if (autostart(api537) == false) { stop(api537); }
for (member537 in core537) { if (status(member537) == RUNNING) {
    stop(member537);
} else {
    start(member537);
} }

process net538;
process db538 { depends_on: net538 };
process api538 { depends_on: net538, db538 };
group core538 = [net538, db538, api538];
if (autostart(api538) == true) { enable(api538); }
for (member538 in core538) { if (status(member538) == STOPPED) {
    stop(member538);
} else {
    start(member538);
} }

process net539;
process db539 { depends_on: net539 };
process api539 { depends_on: net539, db539 };
group core539 = [net539, db539, api539];
if (autostart(api539) == false) { disable(api539); }
for (member539 in core539) { if (status(member539) == ERROR) {
    stop(member539);
} else {
    start(member539);
} }

process net540;
process db540 { depends_on: net540 };
process api540 { depends_on: net540, db540 };
group core540 = [net540, db540, api540];
if (autostart(api540) == true) { start(api540); }
for (member540 in core540) { if (status(member540) == RUNNING) {
    stop(member540);
} else {
    start(member540);
} }

process net541;
process db541 { depends_on: net541 };
process api541 { depends_on: net541, db541 };
group core541 = [net541, db541, api541];
if (autostart(api541) == false) { stop(api541); }
for (member541 in core541) { if (status(member541) == STOPPED) {
    stop(member541);
} else {
    start(member541);
} }

process net542;
process db542 { depends_on: net542 };
process api542 { depends_on: net542, db542 };
group core542 = [net542, db542, api542];
if (autostart(api542) == true) { enable(api542); }
for (member542 in core542) { if (status(member542) == ERROR) {
    stop(member542);
} else {
    start(member542);
} }

process net543;
process db543 { depends_on: net543 };
process api543 { depends_on: net543, db543 };
group core543 = [net543, db543, api543];
if (autostart(api543) == false) { disable(api543); }
for (member543 in core543) { if (status(member543) == RUNNING) {
    stop(member543);
} else {
    start(member543);
} }

process net544;
process db544 { depends_on: net544 };
process api544 { depends_on: net544, db544 };
group core544 = [net544, db544, api544];
if (autostart(api544) == true) { start(api544); }
for (member544 in core544) { if (status(member544) == STOPPED) {
    stop(member544);
} else {
    start(member544);
} }

process net545;
process db545 { depends_on: net545 };
process api545 { depends_on: net545, db545 };
group core545 = [net545, db545, api545];
if (autostart(api545) == false) { stop(api545); }
for (member545 in core545) { if (status(member545) == ERROR) {
    stop(member545);
} else {
    start(member545);
} }

process net546;
process db546 { depends_on: net546 };
process api546 { depends_on: net546, db546 };
group core546 = [net546, db546, api546];
if (autostart(api546) == true) { enable(api546); }
for (member546 in core546) { if (status(member546) == RUNNING) {
    stop(member546);
} else {
    start(member546);
} }

process net547;
process db547 { depends_on: net547 };
process api547 { depends_on: net547, db547 };
group core547 = [net547, db547, api547];
if (autostart(api547) == false) { disable(api547); }
for (member547 in core547) { if (status(member547) == STOPPED) {
    stop(member547);
} else {
    start(member547);
} }

process net548;
process db548 { depends_on: net548 };
process api548 { depends_on: net548, db548 };
group core548 = [net548, db548, api548];
if (autostart(api548) == true) { start(api548); }
for (member548 in core548) { if (status(member548) == ERROR) {
    stop(member548);
} else {
    start(member548);
} }

process net549;
process db549 { depends_on: net549 };
process api549 { depends_on: net549, db549 };
group core549 = [net549, db549, api549];
if (autostart(api549) == false) { stop(api549); }
for (member549 in core549) { if (status(member549) == RUNNING) {
    stop(member549);
} else {
    start(member549);
} }

process net550;
process db550 { depends_on: net550 };
process api550 { depends_on: net550, db550 };
group core550 = [net550, db550, api550];
if (autostart(api550) == true) { enable(api550); }
for (member550 in core550) { if (status(member550) == STOPPED) {
    stop(member550);
} else {
    start(member550);
} }

process net551;
process db551 { depends_on: net551 };
process api551 { depends_on: net551, db551 };
group core551 = [net551, db551, api551];
if (autostart(api551) == false) { disable(api551); }
for (member551 in core551) { if (status(member551) == ERROR) {
    stop(member551);
} else {
    start(member551);
} }

process net552;
process db552 { depends_on: net552 };
process api552 { depends_on: net552, db552 };
group core552 = [net552, db552, api552];
if (autostart(api552) == true) { start(api552); }
for (member552 in core552) { if (status(member552) == RUNNING) {
    stop(member552);
} else {
    start(member552);
} }

process net553;
process db553 { depends_on: net553 };
process api553 { depends_on: net553, db553 };
group core553 = [net553, db553, api553];
if (autostart(api553) == false) { stop(api553); }
for (member553 in core553) { if (status(member553) == STOPPED) {
    stop(member553);
} else {
    start(member553);
} }

process net554;
process db554 { depends_on: net554 };
process api554 { depends_on: net554, db554 };
group core554 = [net554, db554, api554];
if (autostart(api554) == true) { enable(api554); }
for (member554 in core554) { if (status(member554) == ERROR) {
    stop(member554);
} else {
    start(member554);
} }

process net555;
process db555 { depends_on: net555 };
process api555 { depends_on: net555, db555 };
group core555 = [net555, db555, api555];
if (autostart(api555) == false) { disable(api555); }
for (member555 in core555) { if (status(member555) == RUNNING) {
    stop(member555);
} else {
    start(member555);
} }

process net556;
process db556 { depends_on: net556 };
process api556 { depends_on: net556, db556 };
group core556 = [net556, db556, api556];
if (autostart(api556) == true) { start(api556); }
for (member556 in core556) { if (status(member556) == STOPPED) {
    stop(member556);
} else {
    start(member556);
} }

process net557;
process db557 { depends_on: net557 };
process api557 { depends_on: net557, db557 };
group core557 = [net557, db557, api557];
if (autostart(api557) == false) { stop(api557); }
for (member557 in core557) { if (status(member557) == ERROR) {
    stop(member557);
} else {
    start(member557);
} }

process net558;
process db558 { depends_on: net558 };
process api558 { depends_on: net558, db558 };
group core558 = [net558, db558, api558];
if (autostart(api558) == true) { enable(api558); }
for (member558 in core558) { if (status(member558) == RUNNING) {
    stop(member558);
} else {
    start(member558);
} }

process net559;
process db559 { depends_on: net559 };
process api559 { depends_on: net559, db559 };
group core559 = [net559, db559, api559];
if (autostart(api559) == false) { disable(api559); }
for (member559 in core559) { if (status(member559) == STOPPED) {
    stop(member559);
} else {
    start(member559);
} }

process net560;
process db560 { depends_on: net560 };
process api560 { depends_on: net560, db560 };
group core560 = [net560, db560, api560];
if (autostart(api560) == true) { start(api560); }
for (member560 in core560) { if (status(member560) == ERROR) {
    stop(member560);
} else {
    start(member560);
} }

process net561;
process db561 { depends_on: net561 };
process api561 { depends_on: net561, db561 };
group core561 = [net561, db561, api561];
if (autostart(api561) == false) { stop(api561); }
for (member561 in core561) { if (status(member561) == RUNNING) {
    stop(member561);
} else {
    start(member561);
} }

process net562;
process db562 { depends_on: net562 };
process api562 { depends_on: net562, db562 };
group core562 = [net562, db562, api562];
if (autostart(api562) == true) { enable(api562); }
for (member562 in core562) { if (status(member562) == STOPPED) {
    stop(member562);
} else {
    start(member562);
} }

process net563;
process db563 { depends_on: net563 };
process api563 { depends_on: net563, db563 };
group core563 = [net563, db563, api563];
if (autostart(api563) == false) { disable(api563); }
for (member563 in core563) { if (status(member563) == ERROR) {
    stop(member563);
} else {
    start(member563);
} }

process net564;
process db564 { depends_on: net564 };
process api564 { depends_on: net564, db564 };
group core564 = [net564, db564, api564];
if (autostart(api564) == true) { start(api564); }
for (member564 in core564) { if (status(member564) == RUNNING) {
    stop(member564);
} else {
    start(member564);
} }

process net565;
process db565 { depends_on: net565 };
process api565 { depends_on: net565, db565 };
group core565 = [net565, db565, api565];
if (autostart(api565) == false) { stop(api565); }
for (member565 in core565) { if (status(member565) == STOPPED) {
    stop(member565);
} else {
    start(member565);
} }

process net566;
process db566 { depends_on: net566 };
process api566 { depends_on: net566, db566 };
group core566 = [net566, db566, api566];
if (autostart(api566) == true) { enable(api566); }
for (member566 in core566) { if (status(member566) == ERROR) {
    stop(member566);
} else {
    start(member566);
} }

process net567;
process db567 { depends_on: net567 };
process api567 { depends_on: net567, db567 };
group core567 = [net567, db567, api567];
if (autostart(api567) == false) { disable(api567); }
for (member567 in core567) { if (status(member567) == RUNNING) {
    stop(member567);
} else {
    start(member567);
} }

process net568;
process db568 { depends_on: net568 };
process api568 { depends_on: net568, db568 };
group core568 = [net568, db568, api568];
if (autostart(api568) == true) { start(api568); }
for (member568 in core568) { if (status(member568) == STOPPED) {
    stop(member568);
} else {
    start(member568);
} }

process net569;
process db569 { depends_on: net569 };
process api569 { depends_on: net569, db569 };
group core569 = [net569, db569, api569];
if (autostart(api569) == false) { stop(api569); }
for (member569 in core569) { if (status(member569) == ERROR) {
    stop(member569);
} else {
    start(member569);
} }

process net570;
process db570 { depends_on: net570 };
process api570 { depends_on: net570, db570 };
group core570 = [net570, db570, api570];
if (autostart(api570) == true) { enable(api570); }
for (member570 in core570) { if (status(member570) == RUNNING) {
    stop(member570);
} else {
    start(member570);
} }

process net571;
process db571 { depends_on: net571 };
process api571 { depends_on: net571, db571 };
group core571 = [net571, db571, api571];
if (autostart(api571) == false) { disable(api571); }
for (member571 in core571) { if (status(member571) == STOPPED) {
    stop(member571);
} else {
    start(member571);
} }

process net572;
process db572 { depends_on: net572 };
process api572 { depends_on: net572, db572 };
group core572 = [net572, db572, api572];
if (autostart(api572) == true) { start(api572); }
for (member572 in core572) { if (status(member572) == ERROR) {
    stop(member572);
} else {
    start(member572);
} }

process net573;
process db573 { depends_on: net573 };
process api573 { depends_on: net573, db573 };
group core573 = [net573, db573, api573];
if (autostart(api573) == false) { stop(api573); }
for (member573 in core573) { if (status(member573) == RUNNING) {
    stop(member573);
} else {
    start(member573);
} }

process net574;
process db574 { depends_on: net574 };
process api574 { depends_on: net574, db574 };
group core574 = [net574, db574, api574];
if (autostart(api574) == true) { enable(api574); }
for (member574 in core574) { if (status(member574) == STOPPED) {
    stop(member574);
} else {
    start(member574);
} }

process net575;
process db575 { depends_on: net575 };
process api575 { depends_on: net575, db575 };
group core575 = [net575, db575, api575];
if (autostart(api575) == false) { disable(api575); }
for (member575 in core575) { if (status(member575) == ERROR) {
    stop(member575);
} else {
    start(member575);
} }

process net576;
process db576 { depends_on: net576 };
process api576 { depends_on: net576, db576 };
group core576 = [net576, db576, api576];
if (autostart(api576) == true) { start(api576); }
for (member576 in core576) { if (status(member576) == RUNNING) {
    stop(member576);
} else {
    start(member576);
} }

process net577;
process db577 { depends_on: net577 };
process api577 { depends_on: net577, db577 };
group core577 = [net577, db577, api577];
if (autostart(api577) == false) { stop(api577); }
for (member577 in core577) { if (status(member577) == STOPPED) {
    stop(member577);
} else {
    start(member577);
} }

process net578;
process db578 { depends_on: net578 };
process api578 { depends_on: net578, db578 };
group core578 = [net578, db578, api578];
if (autostart(api578) == true) { enable(api578); }
for (member578 in core578) { if (status(member578) == ERROR) {
    stop(member578);
} else {
    start(member578);
} }

process net579;
process db579 { depends_on: net579 };
process api579 { depends_on: net579, db579 };
group core579 = [net579, db579, api579];
if (autostart(api579) == false) { disable(api579); }
for (member579 in core579) { if (status(member579) == RUNNING) {
    stop(member579);
} else {
    start(member579);
} }

process net580;
process db580 { depends_on: net580 };
process api580 { depends_on: net580, db580 };
group core580 = [net580, db580, api580];
if (autostart(api580) == true) { start(api580); }
for (member580 in core580) { if (status(member580) == STOPPED) {
    stop(member580);
} else {
    start(member580);
} }

process net581;
process db581 { depends_on: net581 };
process api581 { depends_on: net581, db581 };
group core581 = [net581, db581, api581];
if (autostart(api581) == false) { stop(api581); }
for (member581 in core581) { if (status(member581) == ERROR) {
    stop(member581);
} else {
    start(member581);
} }

process net582;
process db582 { depends_on: net582 };
process api582 { depends_on: net582, db582 };
group core582 = [net582, db582, api582];
if (autostart(api582) == true) { enable(api582); }
for (member582 in core582) { if (status(member582) == RUNNING) {
    stop(member582);
} else {
    start(member582);
} }

process net583;
process db583 { depends_on: net583 };
process api583 { depends_on: net583, db583 };
group core583 = [net583, db583, api583];
if (autostart(api583) == false) { disable(api583); }
for (member583 in core583) { if (status(member583) == STOPPED) {
    stop(member583);
} else {
    start(member583);
} }

process net584;
process db584 { depends_on: net584 };
process api584 { depends_on: net584, db584 };
group core584 = [net584, db584, api584];
if (autostart(api584) == true) { start(api584); }
for (member584 in core584) { if (status(member584) == ERROR) {
    stop(member584);
} else {
    start(member584);
} }

process net585;
process db585 { depends_on: net585 };
process api585 { depends_on: net585, db585 };
group core585 = [net585, db585, api585];
if (autostart(api585) == false) { stop(api585); }
for (member585 in core585) { if (status(member585) == RUNNING) {
    stop(member585);
} else {
    start(member585);
} }

process net586;
process db586 { depends_on: net586 };
process api586 { depends_on: net586, db586 };
group core586 = [net586, db586, api586];
if (autostart(api586) == true) { enable(api586); }
for (member586 in core586) { if (status(member586) == STOPPED) {
    stop(member586);
} else {
    start(member586);
} }

process net587;
process db587 { depends_on: net587 };
process api587 { depends_on: net587, db587 };
group core587 = [net587, db587, api587];
if (autostart(api587) == false) { disable(api587); }
for (member587 in core587) { if (status(member587) == ERROR) {
    stop(member587);
} else {
    start(member587);
} }

process net588;
process db588 { depends_on: net588 };
process api588 { depends_on: net588, db588 };
group core588 = [net588, db588, api588];
if (autostart(api588) == true) { start(api588); }
for (member588 in core588) { if (status(member588) == RUNNING) {
    stop(member588);
} else {
    start(member588);
} }

process net589;
process db589 { depends_on: net589 };
process api589 { depends_on: net589, db589 };
group core589 = [net589, db589, api589];
if (autostart(api589) == false) { stop(api589); }
for (member589 in core589) { if (status(member589) == STOPPED) {
    stop(member589);
} else {
    start(member589);
} }

process net590;
process db590 { depends_on: net590 };
process api590 { depends_on: net590, db590 };
group core590 = [net590, db590, api590];
if (autostart(api590) == true) { enable(api590); }
for (member590 in core590) { if (status(member590) == ERROR) {
    stop(member590);
} else {
    start(member590);
} }

process net591;
process db591 { depends_on: net591 };
process api591 { depends_on: net591, db591 };
group core591 = [net591, db591, api591];
if (autostart(api591) == false) { disable(api591); }
for (member591 in core591) { if (status(member591) == RUNNING) {
    stop(member591);
} else {
    start(member591);
} }

process net592;
process db592 { depends_on: net592 };
process api592 { depends_on: net592, db592 };
group core592 = [net592, db592, api592];
if (autostart(api592) == true) { start(api592); }
for (member592 in core592) { if (status(member592) == STOPPED) {
    stop(member592);
} else {
    start(member592);
} }

process net593;
process db593 { depends_on: net593 };
process api593 { depends_on: net593, db593 };
group core593 = [net593, db593, api593];
if (autostart(api593) == false) { stop(api593); }
for (member593 in core593) { if (status(member593) == ERROR) {
    stop(member593);
} else {
    start(member593);
} }

process net594;
process db594 { depends_on: net594 };
process api594 { depends_on: net594, db594 };
group core594 = [net594, db594, api594];
if (autostart(api594) == true) { enable(api594); }
for (member594 in core594) { if (status(member594) == RUNNING) {
    stop(member594);
} else {
    start(member594);
} }

process net595;
process db595 { depends_on: net595 };
process api595 { depends_on: net595, db595 };
group core595 = [net595, db595, api595];
if (autostart(api595) == false) { disable(api595); }
for (member595 in core595) { if (status(member595) == STOPPED) {
    stop(member595);
} else {
    start(member595);
} }

process net596;
process db596 { depends_on: net596 };
process api596 { depends_on: net596, db596 };
group core596 = [net596, db596, api596];
if (autostart(api596) == true) { start(api596); }
for (member596 in core596) { if (status(member596) == ERROR) {
    stop(member596);
} else {
    start(member596);
} }

process net597;
process db597 { depends_on: net597 };
process api597 { depends_on: net597, db597 };
group core597 = [net597, db597, api597];
if (autostart(api597) == false) { stop(api597); }
for (member597 in core597) { if (status(member597) == RUNNING) {
    stop(member597);
} else {
    start(member597);
} }

process net598;
process db598 { depends_on: net598 };
process api598 { depends_on: net598, db598 };
group core598 = [net598, db598, api598];
if (autostart(api598) == true) { enable(api598); }
for (member598 in core598) { if (status(member598) == STOPPED) {
    stop(member598);
} else {
    start(member598);
} }

process net599;
process db599 { depends_on: net599 };
process api599 { depends_on: net599, db599 };
group core599 = [net599, db599, api599];
if (autostart(api599) == false) { disable(api599); }
for (member599 in core599) { if (status(member599) == ERROR) {
    stop(member599);
} else {
    start(member599);
} }

process net600;
process db600 { depends_on: net600 };
process api600 { depends_on: net600, db600 };
group core600 = [net600, db600, api600];
if (autostart(api600) == true) { start(api600); }
for (member600 in core600) { if (status(member600) == RUNNING) {
    stop(member600);
} else {
    start(member600);
} }

process net601;
process db601 { depends_on: net601 };
process api601 { depends_on: net601, db601 };
group core601 = [net601, db601, api601];
if (autostart(api601) == false) { stop(api601); }
for (member601 in core601) { if (status(member601) == STOPPED) {
    stop(member601);
} else {
    start(member601);
} }

process net602;
process db602 { depends_on: net602 };
process api602 { depends_on: net602, db602 };
group core602 = [net602, db602, api602];
if (autostart(api602) == true) { enable(api602); }
for (member602 in core602) { if (status(member602) == ERROR) {
    stop(member602);
} else {
    start(member602);
} }

process net603;
process db603 { depends_on: net603 };
process api603 { depends_on: net603, db603 };
group core603 = [net603, db603, api603];
if (autostart(api603) == false) { disable(api603); }
for (member603 in core603) { if (status(member603) == RUNNING) {
    stop(member603);
} else {
    start(member603);
} }

process net604;
process db604 { depends_on: net604 };
process api604 { depends_on: net604, db604 };
group core604 = [net604, db604, api604];
if (autostart(api604) == true) { start(api604); }
for (member604 in core604) { if (status(member604) == STOPPED) {
    stop(member604);
} else {
    start(member604);
} }

process net605;
process db605 { depends_on: net605 };
process api605 { depends_on: net605, db605 };
group core605 = [net605, db605, api605];
if (autostart(api605) == false) { stop(api605); }
for (member605 in core605) { if (status(member605) == ERROR) {
    stop(member605);
} else {
    start(member605);
} }

process net606;
process db606 { depends_on: net606 };
process api606 { depends_on: net606, db606 };
group core606 = [net606, db606, api606];
if (autostart(api606) == true) { enable(api606); }
for (member606 in core606) { if (status(member606) == RUNNING) {
    stop(member606);
} else {
    start(member606);
} }

process net607;
process db607 { depends_on: net607 };
process api607 { depends_on: net607, db607 };
group core607 = [net607, db607, api607];
if (autostart(api607) == false) { disable(api607); }
for (member607 in core607) { if (status(member607) == STOPPED) {
    stop(member607);
} else {
    start(member607);
} }

process net608;
process db608 { depends_on: net608 };
process api608 { depends_on: net608, db608 };
group core608 = [net608, db608, api608];
if (autostart(api608) == true) { start(api608); }
for (member608 in core608) { if (status(member608) == ERROR) {
    stop(member608);
} else {
    start(member608);
} }

process net609;
process db609 { depends_on: net609 };
process api609 { depends_on: net609, db609 };
group core609 = [net609, db609, api609];
if (autostart(api609) == false) { stop(api609); }
for (member609 in core609) { if (status(member609) == RUNNING) {
    stop(member609);
} else {
    start(member609);
} }

process net610;
process db610 { depends_on: net610 };
process api610 { depends_on: net610, db610 };
group core610 = [net610, db610, api610];
if (autostart(api610) == true) { enable(api610); }
for (member610 in core610) { if (status(member610) == STOPPED) {
    stop(member610);
} else {
    start(member610);
} }

process net611;
process db611 { depends_on: net611 };
process api611 { depends_on: net611, db611 };
group core611 = [net611, db611, api611];
if (autostart(api611) == false) { disable(api611); }
for (member611 in core611) { if (status(member611) == ERROR) {
    stop(member611);
} else {
    start(member611);
} }

process net612;
process db612 { depends_on: net612 };
process api612 { depends_on: net612, db612 };
group core612 = [net612, db612, api612];
if (autostart(api612) == true) { start(api612); }
for (member612 in core612) { if (status(member612) == RUNNING) {
    stop(member612);
} else {
    start(member612);
} }

process net613;
process db613 { depends_on: net613 };
process api613 { depends_on: net613, db613 };
group core613 = [net613, db613, api613];
if (autostart(api613) == false) { stop(api613); }
for (member613 in core613) { if (status(member613) == STOPPED) {
    stop(member613);
} else {
    start(member613);
} }

process net614;
process db614 { depends_on: net614 };
process api614 { depends_on: net614, db614 };
group core614 = [net614, db614, api614];
if (autostart(api614) == true) { enable(api614); }
for (member614 in core614) { if (status(member614) == ERROR) {
    stop(member614);
} else {
    start(member614);
} }

process net615;
process db615 { depends_on: net615 };
process api615 { depends_on: net615, db615 };
group core615 = [net615, db615, api615];
if (autostart(api615) == false) { disable(api615); }
for (member615 in core615) { if (status(member615) == RUNNING) {
    stop(member615);
} else {
    start(member615);
} }

process net616;
process db616 { depends_on: net616 };
process api616 { depends_on: net616, db616 };
group core616 = [net616, db616, api616];
if (autostart(api616) == true) { start(api616); }
for (member616 in core616) { if (status(member616) == STOPPED) {
    stop(member616);
} else {
    start(member616);
} }

process net617;
process db617 { depends_on: net617 };
process api617 { depends_on: net617, db617 };
group core617 = [net617, db617, api617];
if (autostart(api617) == false) { stop(api617); }
for (member617 in core617) { if (status(member617) == ERROR) {
    stop(member617);
} else {
    start(member617);
} }

process net618;
process db618 { depends_on: net618 };
process api618 { depends_on: net618, db618 };
group core618 = [net618, db618, api618];
if (autostart(api618) == true) { enable(api618); }
for (member618 in core618) { if (status(member618) == RUNNING) {
    stop(member618);
} else {
    start(member618);
} }

process net619;
process db619 { depends_on: net619 };
process api619 { depends_on: net619, db619 };
group core619 = [net619, db619, api619];
if (autostart(api619) == false) { disable(api619); }
for (member619 in core619) { if (status(member619) == STOPPED) {
    stop(member619);
} else {
    start(member619);
} }

process net620;
process db620 { depends_on: net620 };
process api620 { depends_on: net620, db620 };
group core620 = [net620, db620, api620];
if (autostart(api620) == true) { start(api620); }
for (member620 in core620) { if (status(member620) == ERROR) {
    stop(member620);
} else {
    start(member620);
} }

process net621;
process db621 { depends_on: net621 };
process api621 { depends_on: net621, db621 };
group core621 = [net621, db621, api621];
if (autostart(api621) == false) { stop(api621); }
for (member621 in core621) { if (status(member621) == RUNNING) {
    stop(member621);
} else {
    start(member621);
} }

process net622;
process db622 { depends_on: net622 };
process api622 { depends_on: net622, db622 };
group core622 = [net622, db622, api622];
if (autostart(api622) == true) { enable(api622); }
for (member622 in core622) { if (status(member622) == STOPPED) {
    stop(member622);
} else {
    start(member622);
} }

process net623;
process db623 { depends_on: net623 };
process api623 { depends_on: net623, db623 };
group core623 = [net623, db623, api623];
if (autostart(api623) == false) { disable(api623); }
for (member623 in core623) { if (status(member623) == ERROR) {
    stop(member623);
} else {
    start(member623);
} }

process net624;
process db624 { depends_on: net624 };
process api624 { depends_on: net624, db624 };
group core624 = [net624, db624, api624];
if (autostart(api624) == true) { start(api624); }
for (member624 in core624) { if (status(member624) == RUNNING) {
    stop(member624);
} else {
    start(member624);
} }

process net625;
process db625 { depends_on: net625 };
process api625 { depends_on: net625, db625 };
group core625 = [net625, db625, api625];
if (autostart(api625) == false) { stop(api625); }
for (member625 in core625) { if (status(member625) == STOPPED) {
    stop(member625);
} else {
    start(member625);
} }

process net626;
process db626 { depends_on: net626 };
process api626 { depends_on: net626, db626 };
group core626 = [net626, db626, api626];
if (autostart(api626) == true) { enable(api626); }
for (member626 in core626) { if (status(member626) == ERROR) {
    stop(member626);
} else {
    start(member626);
} }

process net627;
process db627 { depends_on: net627 };
process api627 { depends_on: net627, db627 };
group core627 = [net627, db627, api627];
if (autostart(api627) == false) { disable(api627); }
for (member627 in core627) { if (status(member627) == RUNNING) {
    stop(member627);
} else {
    start(member627);
} }

process net628;
process db628 { depends_on: net628 };
process api628 { depends_on: net628, db628 };
group core628 = [net628, db628, api628];
if (autostart(api628) == true) { start(api628); }
for (member628 in core628) { if (status(member628) == STOPPED) {
    stop(member628);
} else {
    start(member628);
} }

process net629;
process db629 { depends_on: net629 };
process api629 { depends_on: net629, db629 };
group core629 = [net629, db629, api629];
if (autostart(api629) == false) { stop(api629); }
for (member629 in core629) { if (status(member629) == ERROR) {
    stop(member629);
} else {
    start(member629);
} }

process net630;
process db630 { depends_on: net630 };
process api630 { depends_on: net630, db630 };
group core630 = [net630, db630, api630];
if (autostart(api630) == true) { enable(api630); }
for (member630 in core630) { if (status(member630) == RUNNING) {
    stop(member630);
} else {
    start(member630);
} }

process net631;
process db631 { depends_on: net631 };
process api631 { depends_on: net631, db631 };
group core631 = [net631, db631, api631];
if (autostart(api631) == false) { disable(api631); }
for (member631 in core631) { if (status(member631) == STOPPED) {
    stop(member631);
} else {
    start(member631);
} }

process net632;
process db632 { depends_on: net632 };
process api632 { depends_on: net632, db632 };
group core632 = [net632, db632, api632];
if (autostart(api632) == true) { start(api632); }
for (member632 in core632) { if (status(member632) == ERROR) {
    stop(member632);
} else {
    start(member632);
} }

process net633;
process db633 { depends_on: net633 };
process api633 { depends_on: net633, db633 };
group core633 = [net633, db633, api633];
if (autostart(api633) == false) { stop(api633); }
for (member633 in core633) { if (status(member633) == RUNNING) {
    stop(member633);
} else {
    start(member633);
} }

process net634;
process db634 { depends_on: net634 };
process api634 { depends_on: net634, db634 };
group core634 = [net634, db634, api634];
if (autostart(api634) == true) { enable(api634); }
for (member634 in core634) { if (status(member634) == STOPPED) {
    stop(member634);
} else {
    start(member634);
} }

process net635;
process db635 { depends_on: net635 };
process api635 { depends_on: net635, db635 };
group core635 = [net635, db635, api635];
if (autostart(api635) == false) { disable(api635); }
for (member635 in core635) { if (status(member635) == ERROR) {
    stop(member635);
} else {
    start(member635);
} }

process net636;
process db636 { depends_on: net636 };
process api636 { depends_on: net636, db636 };
group core636 = [net636, db636, api636];
if (autostart(api636) == true) { start(api636); }
for (member636 in core636) { if (status(member636) == RUNNING) {
    stop(member636);
} else {
    start(member636);
} }

process net637;
process db637 { depends_on: net637 };
process api637 { depends_on: net637, db637 };
group core637 = [net637, db637, api637];
if (autostart(api637) == false) { stop(api637); }
for (member637 in core637) { if (status(member637) == STOPPED) {
    stop(member637);
} else {
    start(member637);
} }

process net638;
process db638 { depends_on: net638 };
process api638 { depends_on: net638, db638 };
group core638 = [net638, db638, api638];
if (autostart(api638) == true) { enable(api638); }
for (member638 in core638) { if (status(member638) == ERROR) {
    stop(member638);
} else {
    start(member638);
} }

process net639;
process db639 { depends_on: net639 };
process api639 { depends_on: net639, db639 };
group core639 = [net639, db639, api639];
if (autostart(api639) == false) { disable(api639); }
for (member639 in core639) { if (status(member639) == RUNNING) {
    stop(member639);
} else {
    start(member639);
} }

process net640;
process db640 { depends_on: net640 };
process api640 { depends_on: net640, db640 };
group core640 = [net640, db640, api640];
if (autostart(api640) == true) { start(api640); }
for (member640 in core640) { if (status(member640) == STOPPED) {
    stop(member640);
} else {
    start(member640);
} }

process net641;
process db641 { depends_on: net641 };
process api641 { depends_on: net641, db641 };
group core641 = [net641, db641, api641];
if (autostart(api641) == false) { stop(api641); }
for (member641 in core641) { if (status(member641) == ERROR) {
    stop(member641);
} else {
    start(member641);
} }

process net642;
process db642 { depends_on: net642 };
process api642 { depends_on: net642, db642 };
group core642 = [net642, db642, api642];
if (autostart(api642) == true) { enable(api642); }
for (member642 in core642) { if (status(member642) == RUNNING) {
    stop(member642);
} else {
    start(member642);
} }

process net643;
process db643 { depends_on: net643 };
process api643 { depends_on: net643, db643 };
group core643 = [net643, db643, api643];
if (autostart(api643) == false) { disable(api643); }
for (member643 in core643) { if (status(member643) == STOPPED) {
    stop(member643);
} else {
    start(member643);
} }

process net644;
process db644 { depends_on: net644 };
process api644 { depends_on: net644, db644 };
group core644 = [net644, db644, api644];
if (autostart(api644) == true) { start(api644); }
for (member644 in core644) { if (status(member644) == ERROR) {
    stop(member644);
} else {
    start(member644);
} }

process net645;
process db645 { depends_on: net645 };
process api645 { depends_on: net645, db645 };
group core645 = [net645, db645, api645];
if (autostart(api645) == false) { stop(api645); }
for (member645 in core645) { if (status(member645) == RUNNING) {
    stop(member645);
} else {
    start(member645);
} }

process net646;
process db646 { depends_on: net646 };
process api646 { depends_on: net646, db646 };
group core646 = [net646, db646, api646];
if (autostart(api646) == true) { enable(api646); }
for (member646 in core646) { if (status(member646) == STOPPED) {
    stop(member646);
} else {
    start(member646);
} }

process net647;
process db647 { depends_on: net647 };
process api647 { depends_on: net647, db647 };
group core647 = [net647, db647, api647];
if (autostart(api647) == false) { disable(api647); }
for (member647 in core647) { if (status(member647) == ERROR) {
    stop(member647);
} else {
    start(member647);
} }

process net648;
process db648 { depends_on: net648 };
process api648 { depends_on: net648, db648 };
group core648 = [net648, db648, api648];
if (autostart(api648) == true) { start(api648); }
for (member648 in core648) { if (status(member648) == RUNNING) {
    stop(member648);
} else {
    start(member648);
} }

process net649;
process db649 { depends_on: net649 };
process api649 { depends_on: net649, db649 };
group core649 = [net649, db649, api649];
if (autostart(api649) == false) { stop(api649); }
for (member649 in core649) { if (status(member649) == STOPPED) {
    stop(member649);
} else {
    start(member649);
} }

process net650;
process db650 { depends_on: net650 };
process api650 { depends_on: net650, db650 };
group core650 = [net650, db650, api650];
if (autostart(api650) == true) { enable(api650); }
for (member650 in core650) { if (status(member650) == ERROR) {
    stop(member650);
} else {
    start(member650);
} }

process net651;
process db651 { depends_on: net651 };
process api651 { depends_on: net651, db651 };
group core651 = [net651, db651, api651];
if (autostart(api651) == false) { disable(api651); }
for (member651 in core651) { if (status(member651) == RUNNING) {
    stop(member651);
} else {
    start(member651);
} }

process net652;
process db652 { depends_on: net652 };
process api652 { depends_on: net652, db652 };
group core652 = [net652, db652, api652];
if (autostart(api652) == true) { start(api652); }
for (member652 in core652) { if (status(member652) == STOPPED) {
    stop(member652);
} else {
    start(member652);
} }

process net653;
process db653 { depends_on: net653 };
process api653 { depends_on: net653, db653 };
group core653 = [net653, db653, api653];
if (autostart(api653) == false) { stop(api653); }
for (member653 in core653) { if (status(member653) == ERROR) {
    stop(member653);
} else {
    start(member653);
} }

process net654;
process db654 { depends_on: net654 };
process api654 { depends_on: net654, db654 };
group core654 = [net654, db654, api654];
if (autostart(api654) == true) { enable(api654); }
for (member654 in core654) { if (status(member654) == RUNNING) {
    stop(member654);
} else {
    start(member654);
} }

process net655;
process db655 { depends_on: net655 };
process api655 { depends_on: net655, db655 };
group core655 = [net655, db655, api655];
if (autostart(api655) == false) { disable(api655); }
for (member655 in core655) { if (status(member655) == STOPPED) {
    stop(member655);
} else {
    start(member655);
} }

process net656;
process db656 { depends_on: net656 };
process api656 { depends_on: net656, db656 };
group core656 = [net656, db656, api656];
if (autostart(api656) == true) { start(api656); }
for (member656 in core656) { if (status(member656) == ERROR) {
    stop(member656);
} else {
    start(member656);
} }

process net657;
process db657 { depends_on: net657 };
process api657 { depends_on: net657, db657 };
group core657 = [net657, db657, api657];
if (autostart(api657) == false) { stop(api657); }
for (member657 in core657) { if (status(member657) == RUNNING) {
    stop(member657);
} else {
    start(member657);
} }

process net658;
process db658 { depends_on: net658 };
process api658 { depends_on: net658, db658 };
group core658 = [net658, db658, api658];
if (autostart(api658) == true) { enable(api658); }
for (member658 in core658) { if (status(member658) == STOPPED) {
    stop(member658);
} else {
    start(member658);
} }

process net659;
process db659 { depends_on: net659 };
process api659 { depends_on: net659, db659 };
group core659 = [net659, db659, api659];
if (autostart(api659) == false) { disable(api659); }
for (member659 in core659) { if (status(member659) == ERROR) {
    stop(member659);
} else {
    start(member659);
} }

process net660;
process db660 { depends_on: net660 };
process api660 { depends_on: net660, db660 };
group core660 = [net660, db660, api660];
if (autostart(api660) == true) { start(api660); }
for (member660 in core660) { if (status(member660) == RUNNING) {
    stop(member660);
} else {
    start(member660);
} }

process net661;
process db661 { depends_on: net661 };
process api661 { depends_on: net661, db661 };
group core661 = [net661, db661, api661];
if (autostart(api661) == false) { stop(api661); }
for (member661 in core661) { if (status(member661) == STOPPED) {
    stop(member661);
} else {
    start(member661);
} }

process net662;
process db662 { depends_on: net662 };
process api662 { depends_on: net662, db662 };
group core662 = [net662, db662, api662];
if (autostart(api662) == true) { enable(api662); }
for (member662 in core662) { if (status(member662) == ERROR) {
    stop(member662);
} else {
    start(member662);
} }

process net663;
process db663 { depends_on: net663 };
process api663 { depends_on: net663, db663 };
group core663 = [net663, db663, api663];
if (autostart(api663) == false) { disable(api663); }
for (member663 in core663) { if (status(member663) == RUNNING) {
    stop(member663);
} else {
    start(member663);
} }

process net664;
process db664 { depends_on: net664 };
process api664 { depends_on: net664, db664 };
group core664 = [net664, db664, api664];
if (autostart(api664) == true) { start(api664); }
for (member664 in core664) { if (status(member664) == STOPPED) {
    stop(member664);
} else {
    start(member664);
} }

process net665;
process db665 { depends_on: net665 };
process api665 { depends_on: net665, db665 };
group core665 = [net665, db665, api665];
if (autostart(api665) == false) { stop(api665); }
for (member665 in core665) { if (status(member665) == ERROR) {
    stop(member665);
} else {
    start(member665);
} }

process net666;
process db666 { depends_on: net666 };
process api666 { depends_on: net666, db666 };
group core666 = [net666, db666, api666];
if (autostart(api666) == true) { enable(api666); }
for (member666 in core666) { if (status(member666) == RUNNING) {
    stop(member666);
} else {
    start(member666);
} }

process net667;
process db667 { depends_on: net667 };
process api667 { depends_on: net667, db667 };
group core667 = [net667, db667, api667];
if (autostart(api667) == false) { disable(api667); }
for (member667 in core667) { if (status(member667) == STOPPED) {
    stop(member667);
} else {
    start(member667);
} }

process net668;
process db668 { depends_on: net668 };
process api668 { depends_on: net668, db668 };
group core668 = [net668, db668, api668];
if (autostart(api668) == true) { start(api668); }
for (member668 in core668) { if (status(member668) == ERROR) {
    stop(member668);
} else {
    start(member668);
} }

process net669;
process db669 { depends_on: net669 };
process api669 { depends_on: net669, db669 };
group core669 = [net669, db669, api669];
if (autostart(api669) == false) { stop(api669); }
for (member669 in core669) { if (status(member669) == RUNNING) {
    stop(member669);
} else {
    start(member669);
} }

process net670;
process db670 { depends_on: net670 };
process api670 { depends_on: net670, db670 };
group core670 = [net670, db670, api670];
if (autostart(api670) == true) { enable(api670); }
for (member670 in core670) { if (status(member670) == STOPPED) {
    stop(member670);
} else {
    start(member670);
} }

process net671;
process db671 { depends_on: net671 };
process api671 { depends_on: net671, db671 };
group core671 = [net671, db671, api671];
if (autostart(api671) == false) { disable(api671); }
for (member671 in core671) { if (status(member671) == ERROR) {
    stop(member671);
} else {
    start(member671);
} }

process net672;
process db672 { depends_on: net672 };
process api672 { depends_on: net672, db672 };
group core672 = [net672, db672, api672];
if (autostart(api672) == true) { start(api672); }
for (member672 in core672) { if (status(member672) == RUNNING) {
    stop(member672);
} else {
    start(member672);
} }

process net673;
process db673 { depends_on: net673 };
process api673 { depends_on: net673, db673 };
group core673 = [net673, db673, api673];
if (autostart(api673) == false) { stop(api673); }
for (member673 in core673) { if (status(member673) == STOPPED) {
    stop(member673);
} else {
    start(member673);
} }

process net674;
process db674 { depends_on: net674 };
process api674 { depends_on: net674, db674 };
group core674 = [net674, db674, api674];
if (autostart(api674) == true) { enable(api674); }
for (member674 in core674) { if (status(member674) == ERROR) {
    stop(member674);
} else {
    start(member674);
} }

process net675;
process db675 { depends_on: net675 };
process api675 { depends_on: net675, db675 };
group core675 = [net675, db675, api675];
if (autostart(api675) == false) { disable(api675); }
for (member675 in core675) { if (status(member675) == RUNNING) {
    stop(member675);
} else {
    start(member675);
} }

process net676;
process db676 { depends_on: net676 };
process api676 { depends_on: net676, db676 };
group core676 = [net676, db676, api676];
if (autostart(api676) == true) { start(api676); }
for (member676 in core676) { if (status(member676) == STOPPED) {
    stop(member676);
} else {
    start(member676);
} }

process net677;
process db677 { depends_on: net677 };
process api677 { depends_on: net677, db677 };
group core677 = [net677, db677, api677];
if (autostart(api677) == false) { stop(api677); }
for (member677 in core677) { if (status(member677) == ERROR) {
    stop(member677);
} else {
    start(member677);
} }

process net678;
process db678 { depends_on: net678 };
process api678 { depends_on: net678, db678 };
group core678 = [net678, db678, api678];
if (autostart(api678) == true) { enable(api678); }
for (member678 in core678) { if (status(member678) == RUNNING) {
    stop(member678);
} else {
    start(member678);
} }

process net679;
process db679 { depends_on: net679 };
process api679 { depends_on: net679, db679 };
group core679 = [net679, db679, api679];
if (autostart(api679) == false) { disable(api679); }
for (member679 in core679) { if (status(member679) == STOPPED) {
    stop(member679);
} else {
    start(member679);
} }

process net680;
process db680 { depends_on: net680 };
process api680 { depends_on: net680, db680 };
group core680 = [net680, db680, api680];
if (autostart(api680) == true) { start(api680); }
for (member680 in core680) { if (status(member680) == ERROR) {
    stop(member680);
} else {
    start(member680);
} }

process net681;
process db681 { depends_on: net681 };
process api681 { depends_on: net681, db681 };
group core681 = [net681, db681, api681];
if (autostart(api681) == false) { stop(api681); }
for (member681 in core681) { if (status(member681) == RUNNING) {
    stop(member681);
} else {
    start(member681);
} }

process net682;
process db682 { depends_on: net682 };
process api682 { depends_on: net682, db682 };
group core682 = [net682, db682, api682];
if (autostart(api682) == true) { enable(api682); }
for (member682 in core682) { if (status(member682) == STOPPED) {
    stop(member682);
} else {
    start(member682);
} }

process net683;
process db683 { depends_on: net683 };
process api683 { depends_on: net683, db683 };
group core683 = [net683, db683, api683];
if (autostart(api683) == false) { disable(api683); }
for (member683 in core683) { if (status(member683) == ERROR) {
    stop(member683);
} else {
    start(member683);
} }

process net684;
process db684 { depends_on: net684 };
process api684 { depends_on: net684, db684 };
group core684 = [net684, db684, api684];
if (autostart(api684) == true) { start(api684); }
for (member684 in core684) { if (status(member684) == RUNNING) {
    stop(member684);
} else {
    start(member684);
} }

process net685;
process db685 { depends_on: net685 };
process api685 { depends_on: net685, db685 };
group core685 = [net685, db685, api685];
if (autostart(api685) == false) { stop(api685); }
for (member685 in core685) { if (status(member685) == STOPPED) {
    stop(member685);
} else {
    start(member685);
} }

process net686;
process db686 { depends_on: net686 };
process api686 { depends_on: net686, db686 };
group core686 = [net686, db686, api686];
if (autostart(api686) == true) { enable(api686); }
for (member686 in core686) { if (status(member686) == ERROR) {
    stop(member686);
} else {
    start(member686);
} }

process net687;
process db687 { depends_on: net687 };
process api687 { depends_on: net687, db687 };
group core687 = [net687, db687, api687];
if (autostart(api687) == false) { disable(api687); }
for (member687 in core687) { if (status(member687) == RUNNING) {
    stop(member687);
} else {
    start(member687);
} }

process net688;
process db688 { depends_on: net688 };
process api688 { depends_on: net688, db688 };
group core688 = [net688, db688, api688];
if (autostart(api688) == true) { start(api688); }
for (member688 in core688) { if (status(member688) == STOPPED) {
    stop(member688);
} else {
    start(member688);
} }

process net689;
process db689 { depends_on: net689 };
process api689 { depends_on: net689, db689 };
group core689 = [net689, db689, api689];
if (autostart(api689) == false) { stop(api689); }
for (member689 in core689) { if (status(member689) == ERROR) {
    stop(member689);
} else {
    start(member689);
} }

process net690;
process db690 { depends_on: net690 };
process api690 { depends_on: net690, db690 };
group core690 = [net690, db690, api690];
if (autostart(api690) == true) { enable(api690); }
for (member690 in core690) { if (status(member690) == RUNNING) {
    stop(member690);
} else {
    start(member690);
} }

process net691;
process db691 { depends_on: net691 };
process api691 { depends_on: net691, db691 };
group core691 = [net691, db691, api691];
if (autostart(api691) == false) { disable(api691); }
for (member691 in core691) { if (status(member691) == STOPPED) {
    stop(member691);
} else {
    start(member691);
} }

process net692;
process db692 { depends_on: net692 };
process api692 { depends_on: net692, db692 };
group core692 = [net692, db692, api692];
if (autostart(api692) == true) { start(api692); }
for (member692 in core692) { if (status(member692) == ERROR) {
    stop(member692);
} else {
    start(member692);
} }

process net693;
process db693 { depends_on: net693 };
process api693 { depends_on: net693, db693 };
group core693 = [net693, db693, api693];
if (autostart(api693) == false) { stop(api693); }
for (member693 in core693) { if (status(member693) == RUNNING) {
    stop(member693);
} else {
    start(member693);
} }

process net694;
process db694 { depends_on: net694 };
process api694 { depends_on: net694, db694 };
group core694 = [net694, db694, api694];
if (autostart(api694) == true) { enable(api694); }
for (member694 in core694) { if (status(member694) == STOPPED) {
    stop(member694);
} else {
    start(member694);
} }

process net695;
process db695 { depends_on: net695 };
process api695 { depends_on: net695, db695 };
group core695 = [net695, db695, api695];
if (autostart(api695) == false) { disable(api695); }
for (member695 in core695) { if (status(member695) == ERROR) {
    stop(member695);
} else {
    start(member695);
} }

process net696;
process db696 { depends_on: net696 };
process api696 { depends_on: net696, db696 };
group core696 = [net696, db696, api696];
if (autostart(api696) == true) { start(api696); }
for (member696 in core696) { if (status(member696) == RUNNING) {
    stop(member696);
} else {
    start(member696);
} }

process net697;
process db697 { depends_on: net697 };
process api697 { depends_on: net697, db697 };
group core697 = [net697, db697, api697];
if (autostart(api697) == false) { stop(api697); }
for (member697 in core697) { if (status(member697) == STOPPED) {
    stop(member697);
} else {
    start(member697);
} }

process net698;
process db698 { depends_on: net698 };
process api698 { depends_on: net698, db698 };
group core698 = [net698, db698, api698];
if (autostart(api698) == true) { enable(api698); }
for (member698 in core698) { if (status(member698) == ERROR) {
    stop(member698);
} else {
    start(member698);
} }

process net699;
process db699 { depends_on: net699 };
process api699 { depends_on: net699, db699 };
group core699 = [net699, db699, api699];
if (autostart(api699) == false) { disable(api699); }
for (member699 in core699) { if (status(member699) == RUNNING) {
    stop(member699);
} else {
    start(member699);
} }

process net700;
process db700 { depends_on: net700 };
process api700 { depends_on: net700, db700 };
group core700 = [net700, db700, api700];
if (autostart(api700) == true) { start(api700); }
for (member700 in core700) { if (status(member700) == STOPPED) {
    stop(member700);
} else {
    start(member700);
} }

process net701;
process db701 { depends_on: net701 };
process api701 { depends_on: net701, db701 };
group core701 = [net701, db701, api701];
if (autostart(api701) == false) { stop(api701); }
for (member701 in core701) { if (status(member701) == ERROR) {
    stop(member701);
} else {
    start(member701);
} }

process net702;
process db702 { depends_on: net702 };
process api702 { depends_on: net702, db702 };
group core702 = [net702, db702, api702];
if (autostart(api702) == true) { enable(api702); }
for (member702 in core702) { if (status(member702) == RUNNING) {
    stop(member702);
} else {
    start(member702);
} }

process net703;
process db703 { depends_on: net703 };
process api703 { depends_on: net703, db703 };
group core703 = [net703, db703, api703];
if (autostart(api703) == false) { disable(api703); }
for (member703 in core703) { if (status(member703) == STOPPED) {
    stop(member703);
} else {
    start(member703);
} }

process net704;
process db704 { depends_on: net704 };
process api704 { depends_on: net704, db704 };
group core704 = [net704, db704, api704];
if (autostart(api704) == true) { start(api704); }
for (member704 in core704) { if (status(member704) == ERROR) {
    stop(member704);
} else {
    start(member704);
} }

process net705;
process db705 { depends_on: net705 };
process api705 { depends_on: net705, db705 };
group core705 = [net705, db705, api705];
if (autostart(api705) == false) { stop(api705); }
for (member705 in core705) { if (status(member705) == RUNNING) {
    stop(member705);
} else {
    start(member705);
} }

process net706;
process db706 { depends_on: net706 };
process api706 { depends_on: net706, db706 };
group core706 = [net706, db706, api706];
if (autostart(api706) == true) { enable(api706); }
for (member706 in core706) { if (status(member706) == STOPPED) {
    stop(member706);
} else {
    start(member706);
} }

process net707;
process db707 { depends_on: net707 };
process api707 { depends_on: net707, db707 };
group core707 = [net707, db707, api707];
if (autostart(api707) == false) { disable(api707); }
for (member707 in core707) { if (status(member707) == ERROR) {
    stop(member707);
} else {
    start(member707);
} }

process net708;
process db708 { depends_on: net708 };
process api708 { depends_on: net708, db708 };
group core708 = [net708, db708, api708];
if (autostart(api708) == true) { start(api708); }
for (member708 in core708) { if (status(member708) == RUNNING) {
    stop(member708);
} else {
    start(member708);
} }

process net709;
process db709 { depends_on: net709 };
process api709 { depends_on: net709, db709 };
group core709 = [net709, db709, api709];
if (autostart(api709) == false) { stop(api709); }
for (member709 in core709) { if (status(member709) == STOPPED) {
    stop(member709);
} else {
    start(member709);
} }

process net710;
process db710 { depends_on: net710 };
process api710 { depends_on: net710, db710 };
group core710 = [net710, db710, api710];
if (autostart(api710) == true) { enable(api710); }
for (member710 in core710) { if (status(member710) == ERROR) {
    stop(member710);
} else {
    start(member710);
} }

process net711;
process db711 { depends_on: net711 };
process api711 { depends_on: net711, db711 };
group core711 = [net711, db711, api711];
if (autostart(api711) == false) { disable(api711); }
for (member711 in core711) { if (status(member711) == RUNNING) {
    stop(member711);
} else {
    start(member711);
} }

process net712;
process db712 { depends_on: net712 };
process api712 { depends_on: net712, db712 };
group core712 = [net712, db712, api712];
if (autostart(api712) == true) { start(api712); }
for (member712 in core712) { if (status(member712) == STOPPED) {
    stop(member712);
} else {
    start(member712);
} }

process net713;
process db713 { depends_on: net713 };
process api713 { depends_on: net713, db713 };
group core713 = [net713, db713, api713];
if (autostart(api713) == false) { stop(api713); }
for (member713 in core713) { if (status(member713) == ERROR) {
    stop(member713);
} else {
    start(member713);
} }

process net714;
process db714 { depends_on: net714 };
process api714 { depends_on: net714, db714 };
group core714 = [net714, db714, api714];
if (autostart(api714) == true) { enable(api714); }
for (member714 in core714) { if (status(member714) == RUNNING) {
    stop(member714);
} else {
    start(member714);
} }

process net715;
process db715 { depends_on: net715 };
process api715 { depends_on: net715, db715 };
group core715 = [net715, db715, api715];
if (autostart(api715) == false) { disable(api715); }
for (member715 in core715) { if (status(member715) == STOPPED) {
    stop(member715);
} else {
    start(member715);
} }

process net716;
process db716 { depends_on: net716 };
process api716 { depends_on: net716, db716 };
group core716 = [net716, db716, api716];
if (autostart(api716) == true) { start(api716); }
for (member716 in core716) { if (status(member716) == ERROR) {
    stop(member716);
} else {
    start(member716);
} }

process net717;
process db717 { depends_on: net717 };
process api717 { depends_on: net717, db717 };
group core717 = [net717, db717, api717];
if (autostart(api717) == false) { stop(api717); }
for (member717 in core717) { if (status(member717) == RUNNING) {
    stop(member717);
} else {
    start(member717);
} }

process net718;
process db718 { depends_on: net718 };
process api718 { depends_on: net718, db718 };
group core718 = [net718, db718, api718];
if (autostart(api718) == true) { enable(api718); }
for (member718 in core718) { if (status(member718) == STOPPED) {
    stop(member718);
} else {
    start(member718);
} }

process net719;
process db719 { depends_on: net719 };
process api719 { depends_on: net719, db719 };
group core719 = [net719, db719, api719];
if (autostart(api719) == false) { disable(api719); }
for (member719 in core719) { if (status(member719) == ERROR) {
    stop(member719);
} else {
    start(member719);
} }

process net720;
process db720 { depends_on: net720 };
process api720 { depends_on: net720, db720 };
group core720 = [net720, db720, api720];
if (autostart(api720) == true) { start(api720); }
for (member720 in core720) { if (status(member720) == RUNNING) {
    stop(member720);
} else {
    start(member720);
} }

process net721;
process db721 { depends_on: net721 };
process api721 { depends_on: net721, db721 };
group core721 = [net721, db721, api721];
if (autostart(api721) == false) { stop(api721); }
for (member721 in core721) { if (status(member721) == STOPPED) {
    stop(member721);
} else {
    start(member721);
} }

process net722;
process db722 { depends_on: net722 };
process api722 { depends_on: net722, db722 };
group core722 = [net722, db722, api722];
if (autostart(api722) == true) { enable(api722); }
for (member722 in core722) { if (status(member722) == ERROR) {
    stop(member722);
} else {
    start(member722);
} }

process net723;
process db723 { depends_on: net723 };
process api723 { depends_on: net723, db723 };
group core723 = [net723, db723, api723];
if (autostart(api723) == false) { disable(api723); }
for (member723 in core723) { if (status(member723) == RUNNING) {
    stop(member723);
} else {
    start(member723);
} }

process net724;
process db724 { depends_on: net724 };
process api724 { depends_on: net724, db724 };
group core724 = [net724, db724, api724];
if (autostart(api724) == true) { start(api724); }
for (member724 in core724) { if (status(member724) == STOPPED) {
    stop(member724);
} else {
    start(member724);
} }

process net725;
process db725 { depends_on: net725 };
process api725 { depends_on: net725, db725 };
group core725 = [net725, db725, api725];
if (autostart(api725) == false) { stop(api725); }
for (member725 in core725) { if (status(member725) == ERROR) {
    stop(member725);
} else {
    start(member725);
} }

process net726;
process db726 { depends_on: net726 };
process api726 { depends_on: net726, db726 };
group core726 = [net726, db726, api726];
if (autostart(api726) == true) { enable(api726); }
for (member726 in core726) { if (status(member726) == RUNNING) {
    stop(member726);
} else {
    start(member726);
} }

process net727;
process db727 { depends_on: net727 };
process api727 { depends_on: net727, db727 };
group core727 = [net727, db727, api727];
if (autostart(api727) == false) { disable(api727); }
for (member727 in core727) { if (status(member727) == STOPPED) {
    stop(member727);
} else {
    start(member727);
} }

process net728;
process db728 { depends_on: net728 };
process api728 { depends_on: net728, db728 };
group core728 = [net728, db728, api728];
if (autostart(api728) == true) { start(api728); }
for (member728 in core728) { if (status(member728) == ERROR) {
    stop(member728);
} else {
    start(member728);
} }

process net729;
process db729 { depends_on: net729 };
process api729 { depends_on: net729, db729 };
group core729 = [net729, db729, api729];
if (autostart(api729) == false) { stop(api729); }
for (member729 in core729) { if (status(member729) == RUNNING) {
    stop(member729);
} else {
    start(member729);
} }

process net730;
process db730 { depends_on: net730 };
process api730 { depends_on: net730, db730 };
group core730 = [net730, db730, api730];
if (autostart(api730) == true) { enable(api730); }
for (member730 in core730) { if (status(member730) == STOPPED) {
    stop(member730);
} else {
    start(member730);
} }

process net731;
process db731 { depends_on: net731 };
process api731 { depends_on: net731, db731 };
group core731 = [net731, db731, api731];
if (autostart(api731) == false) { disable(api731); }
for (member731 in core731) { if (status(member731) == ERROR) {
    stop(member731);
} else {
    start(member731);
} }

process net732;
process db732 { depends_on: net732 };
process api732 { depends_on: net732, db732 };
group core732 = [net732, db732, api732];
if (autostart(api732) == true) { start(api732); }
for (member732 in core732) { if (status(member732) == RUNNING) {
    stop(member732);
} else {
    start(member732);
} }

process net733;
process db733 { depends_on: net733 };
process api733 { depends_on: net733, db733 };
group core733 = [net733, db733, api733];
if (autostart(api733) == false) { stop(api733); }
for (member733 in core733) { if (status(member733) == STOPPED) {
    stop(member733);
} else {
    start(member733);
} }

process net734;
process db734 { depends_on: net734 };
process api734 { depends_on: net734, db734 };
group core734 = [net734, db734, api734];
if (autostart(api734) == true) { enable(api734); }
for (member734 in core734) { if (status(member734) == ERROR) {
    stop(member734);
} else {
    start(member734);
} }

process net735;
process db735 { depends_on: net735 };
process api735 { depends_on: net735, db735 };
group core735 = [net735, db735, api735];
if (autostart(api735) == false) { disable(api735); }
for (member735 in core735) { if (status(member735) == RUNNING) {
    stop(member735);
} else {
    start(member735);
} }

process net736;
process db736 { depends_on: net736 };
process api736 { depends_on: net736, db736 };
group core736 = [net736, db736, api736];
if (autostart(api736) == true) { start(api736); }
for (member736 in core736) { if (status(member736) == STOPPED) {
    stop(member736);
} else {
    start(member736);
} }

process net737;
process db737 { depends_on: net737 };
process api737 { depends_on: net737, db737 };
group core737 = [net737, db737, api737];
if (autostart(api737) == false) { stop(api737); }
for (member737 in core737) { if (status(member737) == ERROR) {
    stop(member737);
} else {
    start(member737);
} }

process net738;
process db738 { depends_on: net738 };
process api738 { depends_on: net738, db738 };
group core738 = [net738, db738, api738];
if (autostart(api738) == true) { enable(api738); }
for (member738 in core738) { if (status(member738) == RUNNING) {
    stop(member738);
} else {
    start(member738);
} }

process net739;
process db739 { depends_on: net739 };
process api739 { depends_on: net739, db739 };
group core739 = [net739, db739, api739];
if (autostart(api739) == false) { disable(api739); }
for (member739 in core739) { if (status(member739) == STOPPED) {
    stop(member739);
} else {
    start(member739);
} }

process net740;
process db740 { depends_on: net740 };
process api740 { depends_on: net740, db740 };
group core740 = [net740, db740, api740];
if (autostart(api740) == true) { start(api740); }
for (member740 in core740) { if (status(member740) == ERROR) {
    stop(member740);
} else {
    start(member740);
} }

process net741;
process db741 { depends_on: net741 };
process api741 { depends_on: net741, db741 };
group core741 = [net741, db741, api741];
if (autostart(api741) == false) { stop(api741); }
for (member741 in core741) { if (status(member741) == RUNNING) {
    stop(member741);
} else {
    start(member741);
} }

process net742;
process db742 { depends_on: net742 };
process api742 { depends_on: net742, db742 };
group core742 = [net742, db742, api742];
if (autostart(api742) == true) { enable(api742); }
for (member742 in core742) { if (status(member742) == STOPPED) {
    stop(member742);
} else {
    start(member742);
} }

process net743;
process db743 { depends_on: net743 };
process api743 { depends_on: net743, db743 };
group core743 = [net743, db743, api743];
if (autostart(api743) == false) { disable(api743); }
for (member743 in core743) { if (status(member743) == ERROR) {
    stop(member743);
} else {
    start(member743);
} }

process net744;
process db744 { depends_on: net744 };
process api744 { depends_on: net744, db744 };
group core744 = [net744, db744, api744];
if (autostart(api744) == true) { start(api744); }
for (member744 in core744) { if (status(member744) == RUNNING) {
    stop(member744);
} else {
    start(member744);
} }

process net745;
process db745 { depends_on: net745 };
process api745 { depends_on: net745, db745 };
group core745 = [net745, db745, api745];
if (autostart(api745) == false) { stop(api745); }
for (member745 in core745) { if (status(member745) == STOPPED) {
    stop(member745);
} else {
    start(member745);
} }

process net746;
process db746 { depends_on: net746 };
process api746 { depends_on: net746, db746 };
group core746 = [net746, db746, api746];
if (autostart(api746) == true) { enable(api746); }
for (member746 in core746) { if (status(member746) == ERROR) {
    stop(member746);
} else {
    start(member746);
} }

process net747;
process db747 { depends_on: net747 };
process api747 { depends_on: net747, db747 };
group core747 = [net747, db747, api747];
if (autostart(api747) == false) { disable(api747); }
for (member747 in core747) { if (status(member747) == RUNNING) {
    stop(member747);
} else {
    start(member747);
} }

process net748;
process db748 { depends_on: net748 };
process api748 { depends_on: net748, db748 };
group core748 = [net748, db748, api748];
if (autostart(api748) == true) { start(api748); }
for (member748 in core748) { if (status(member748) == STOPPED) {
    stop(member748);
} else {
    start(member748);
} }

process net749;
process db749 { depends_on: net749 };
process api749 { depends_on: net749, db749 };
group core749 = [net749, db749, api749];
if (autostart(api749) == false) { stop(api749); }
for (member749 in core749) { if (status(member749) == ERROR) {
    stop(member749);
} else {
    start(member749);
} }

process net750;
process db750 { depends_on: net750 };
process api750 { depends_on: net750, db750 };
group core750 = [net750, db750, api750];
if (autostart(api750) == true) { enable(api750); }
for (member750 in core750) { if (status(member750) == RUNNING) {
    stop(member750);
} else {
    start(member750);
} }

process net751;
process db751 { depends_on: net751 };
process api751 { depends_on: net751, db751 };
group core751 = [net751, db751, api751];
if (autostart(api751) == false) { disable(api751); }
for (member751 in core751) { if (status(member751) == STOPPED) {
    stop(member751);
} else {
    start(member751);
} }

process net752;
process db752 { depends_on: net752 };
process api752 { depends_on: net752, db752 };
group core752 = [net752, db752, api752];
if (autostart(api752) == true) { start(api752); }
for (member752 in core752) { if (status(member752) == ERROR) {
    stop(member752);
} else {
    start(member752);
} }

process net753;
process db753 { depends_on: net753 };
process api753 { depends_on: net753, db753 };
group core753 = [net753, db753, api753];
if (autostart(api753) == false) { stop(api753); }
for (member753 in core753) { if (status(member753) == RUNNING) {
    stop(member753);
} else {
    start(member753);
} }

process net754;
process db754 { depends_on: net754 };
process api754 { depends_on: net754, db754 };
group core754 = [net754, db754, api754];
if (autostart(api754) == true) { enable(api754); }
for (member754 in core754) { if (status(member754) == STOPPED) {
    stop(member754);
} else {
    start(member754);
} }

process net755;
process db755 { depends_on: net755 };
process api755 { depends_on: net755, db755 };
group core755 = [net755, db755, api755];
if (autostart(api755) == false) { disable(api755); }
for (member755 in core755) { if (status(member755) == ERROR) {
    stop(member755);
} else {
    start(member755);
} }

process net756;
process db756 { depends_on: net756 };
process api756 { depends_on: net756, db756 };
group core756 = [net756, db756, api756];
if (autostart(api756) == true) { start(api756); }
for (member756 in core756) { if (status(member756) == RUNNING) {
    stop(member756);
} else {
    start(member756);
} }

process net757;
process db757 { depends_on: net757 };
process api757 { depends_on: net757, db757 };
group core757 = [net757, db757, api757];
if (autostart(api757) == false) { stop(api757); }
for (member757 in core757) { if (status(member757) == STOPPED) {
    stop(member757);
} else {
    start(member757);
} }

process net758;
process db758 { depends_on: net758 };
process api758 { depends_on: net758, db758 };
group core758 = [net758, db758, api758];
if (autostart(api758) == true) { enable(api758); }
for (member758 in core758) { if (status(member758) == ERROR) {
    stop(member758);
} else {
    start(member758);
} }

process net759;
process db759 { depends_on: net759 };
process api759 { depends_on: net759, db759 };
group core759 = [net759, db759, api759];
if (autostart(api759) == false) { disable(api759); }
for (member759 in core759) { if (status(member759) == RUNNING) {
    stop(member759);
} else {
    start(member759);
} }

process net760;
process db760 { depends_on: net760 };
process api760 { depends_on: net760, db760 };
group core760 = [net760, db760, api760];
if (autostart(api760) == true) { start(api760); }
for (member760 in core760) { if (status(member760) == STOPPED) {
    stop(member760);
} else {
    start(member760);
} }

process net761;
process db761 { depends_on: net761 };
process api761 { depends_on: net761, db761 };
group core761 = [net761, db761, api761];
if (autostart(api761) == false) { stop(api761); }
for (member761 in core761) { if (status(member761) == ERROR) {
    stop(member761);
} else {
    start(member761);
} }

process net762;
process db762 { depends_on: net762 };
process api762 { depends_on: net762, db762 };
group core762 = [net762, db762, api762];
if (autostart(api762) == true) { enable(api762); }
for (member762 in core762) { if (status(member762) == RUNNING) {
    stop(member762);
} else {
    start(member762);
} }

process net763;
process db763 { depends_on: net763 };
process api763 { depends_on: net763, db763 };
group core763 = [net763, db763, api763];
if (autostart(api763) == false) { disable(api763); }
for (member763 in core763) { if (status(member763) == STOPPED) {
    stop(member763);
} else {
    start(member763);
} }

process net764;
process db764 { depends_on: net764 };
process api764 { depends_on: net764, db764 };
group core764 = [net764, db764, api764];
if (autostart(api764) == true) { start(api764); }
for (member764 in core764) { if (status(member764) == ERROR) {
    stop(member764);
} else {
    start(member764);
} }

process net765;
process db765 { depends_on: net765 };
process api765 { depends_on: net765, db765 };
group core765 = [net765, db765, api765];
if (autostart(api765) == false) { stop(api765); }
for (member765 in core765) { if (status(member765) == RUNNING) {
    stop(member765);
} else {
    start(member765);
} }

process net766;
process db766 { depends_on: net766 };
process api766 { depends_on: net766, db766 };
group core766 = [net766, db766, api766];
if (autostart(api766) == true) { enable(api766); }
for (member766 in core766) { if (status(member766) == STOPPED) {
    stop(member766);
} else {
    start(member766);
} }

process net767;
process db767 { depends_on: net767 };
process api767 { depends_on: net767, db767 };
group core767 = [net767, db767, api767];
if (autostart(api767) == false) { disable(api767); }
for (member767 in core767) { if (status(member767) == ERROR) {
    stop(member767);
} else {
    start(member767);
} }

process net768;
process db768 { depends_on: net768 };
process api768 { depends_on: net768, db768 };
group core768 = [net768, db768, api768];
if (autostart(api768) == true) { start(api768); }
for (member768 in core768) { if (status(member768) == RUNNING) {
    stop(member768);
} else {
    start(member768);
} }

process net769;
process db769 { depends_on: net769 };
process api769 { depends_on: net769, db769 };
group core769 = [net769, db769, api769];
if (autostart(api769) == false) { stop(api769); }
for (member769 in core769) { if (status(member769) == STOPPED) {
    stop(member769);
} else {
    start(member769);
} }

process net770;
process db770 { depends_on: net770 };
process api770 { depends_on: net770, db770 };
group core770 = [net770, db770, api770];
if (autostart(api770) == true) { enable(api770); }
for (member770 in core770) { if (status(member770) == ERROR) {
    stop(member770);
} else {
    start(member770);
} }

process net771;
process db771 { depends_on: net771 };
process api771 { depends_on: net771, db771 };
group core771 = [net771, db771, api771];
if (autostart(api771) == false) { disable(api771); }
for (member771 in core771) { if (status(member771) == RUNNING) {
    stop(member771);
} else {
    start(member771);
} }

process net772;
process db772 { depends_on: net772 };
process api772 { depends_on: net772, db772 };
group core772 = [net772, db772, api772];
if (autostart(api772) == true) { start(api772); }
for (member772 in core772) { if (status(member772) == STOPPED) {
    stop(member772);
} else {
    start(member772);
} }

process net773;
process db773 { depends_on: net773 };
process api773 { depends_on: net773, db773 };
group core773 = [net773, db773, api773];
if (autostart(api773) == false) { stop(api773); }
for (member773 in core773) { if (status(member773) == ERROR) {
    stop(member773);
} else {
    start(member773);
} }

process net774;
process db774 { depends_on: net774 };
process api774 { depends_on: net774, db774 };
group core774 = [net774, db774, api774];
if (autostart(api774) == true) { enable(api774); }
for (member774 in core774) { if (status(member774) == RUNNING) {
    stop(member774);
} else {
    start(member774);
} }

process net775;
process db775 { depends_on: net775 };
process api775 { depends_on: net775, db775 };
group core775 = [net775, db775, api775];
if (autostart(api775) == false) { disable(api775); }
for (member775 in core775) { if (status(member775) == STOPPED) {
    stop(member775);
} else {
    start(member775);
} }

process net776;
process db776 { depends_on: net776 };
process api776 { depends_on: net776, db776 };
group core776 = [net776, db776, api776];
if (autostart(api776) == true) { start(api776); }
for (member776 in core776) { if (status(member776) == ERROR) {
    stop(member776);
} else {
    start(member776);
} }

process net777;
process db777 { depends_on: net777 };
process api777 { depends_on: net777, db777 };
group core777 = [net777, db777, api777];
if (autostart(api777) == false) { stop(api777); }
for (member777 in core777) { if (status(member777) == RUNNING) {
    stop(member777);
} else {
    start(member777);
} }

process net778;
process db778 { depends_on: net778 };
process api778 { depends_on: net778, db778 };
group core778 = [net778, db778, api778];
if (autostart(api778) == true) { enable(api778); }
for (member778 in core778) { if (status(member778) == STOPPED) {
    stop(member778);
} else {
    start(member778);
} }

process net779;
process db779 { depends_on: net779 };
process api779 { depends_on: net779, db779 };
group core779 = [net779, db779, api779];
if (autostart(api779) == false) { disable(api779); }
for (member779 in core779) { if (status(member779) == ERROR) {
    stop(member779);
} else {
    start(member779);
} }

process net780;
process db780 { depends_on: net780 };
process api780 { depends_on: net780, db780 };
group core780 = [net780, db780, api780];
if (autostart(api780) == true) { start(api780); }
for (member780 in core780) { if (status(member780) == RUNNING) {
    stop(member780);
} else {
    start(member780);
} }

process net781;
process db781 { depends_on: net781 };
process api781 { depends_on: net781, db781 };
group core781 = [net781, db781, api781];
if (autostart(api781) == false) { stop(api781); }
for (member781 in core781) { if (status(member781) == STOPPED) {
    stop(member781);
} else {
    start(member781);
} }

process net782;
process db782 { depends_on: net782 };
process api782 { depends_on: net782, db782 };
group core782 = [net782, db782, api782];
if (autostart(api782) == true) { enable(api782); }
for (member782 in core782) { if (status(member782) == ERROR) {
    stop(member782);
} else {
    start(member782);
} }

process net783;
process db783 { depends_on: net783 };
process api783 { depends_on: net783, db783 };
group core783 = [net783, db783, api783];
if (autostart(api783) == false) { disable(api783); }
for (member783 in core783) { if (status(member783) == RUNNING) {
    stop(member783);
} else {
    start(member783);
} }

process net784;
process db784 { depends_on: net784 };
process api784 { depends_on: net784, db784 };
group core784 = [net784, db784, api784];
if (autostart(api784) == true) { start(api784); }
for (member784 in core784) { if (status(member784) == STOPPED) {
    stop(member784);
} else {
    start(member784);
} }

process net785;
process db785 { depends_on: net785 };
process api785 { depends_on: net785, db785 };
group core785 = [net785, db785, api785];
if (autostart(api785) == false) { stop(api785); }
for (member785 in core785) { if (status(member785) == ERROR) {
    stop(member785);
} else {
    start(member785);
} }

process net786;
process db786 { depends_on: net786 };
process api786 { depends_on: net786, db786 };
group core786 = [net786, db786, api786];
if (autostart(api786) == true) { enable(api786); }
for (member786 in core786) { if (status(member786) == RUNNING) {
    stop(member786);
} else {
    start(member786);
} }

process net787;
process db787 { depends_on: net787 };
process api787 { depends_on: net787, db787 };
group core787 = [net787, db787, api787];
if (autostart(api787) == false) { disable(api787); }
for (member787 in core787) { if (status(member787) == STOPPED) {
    stop(member787);
} else {
    start(member787);
} }

process net788;
process db788 { depends_on: net788 };
process api788 { depends_on: net788, db788 };
group core788 = [net788, db788, api788];
if (autostart(api788) == true) { start(api788); }
for (member788 in core788) { if (status(member788) == ERROR) {
    stop(member788);
} else {
    start(member788);
} }

process net789;
process db789 { depends_on: net789 };
process api789 { depends_on: net789, db789 };
group core789 = [net789, db789, api789];
if (autostart(api789) == false) { stop(api789); }
for (member789 in core789) { if (status(member789) == RUNNING) {
    stop(member789);
} else {
    start(member789);
} }

process net790;
process db790 { depends_on: net790 };
process api790 { depends_on: net790, db790 };
group core790 = [net790, db790, api790];
if (autostart(api790) == true) { enable(api790); }
for (member790 in core790) { if (status(member790) == STOPPED) {
    stop(member790);
} else {
    start(member790);
} }

process net791;
process db791 { depends_on: net791 };
process api791 { depends_on: net791, db791 };
group core791 = [net791, db791, api791];
if (autostart(api791) == false) { disable(api791); }
for (member791 in core791) { if (status(member791) == ERROR) {
    stop(member791);
} else {
    start(member791);
} }

process net792;
process db792 { depends_on: net792 };
process api792 { depends_on: net792, db792 };
group core792 = [net792, db792, api792];
if (autostart(api792) == true) { start(api792); }
for (member792 in core792) { if (status(member792) == RUNNING) {
    stop(member792);
} else {
    start(member792);
} }

process net793;
process db793 { depends_on: net793 };
process api793 { depends_on: net793, db793 };
group core793 = [net793, db793, api793];
if (autostart(api793) == false) { stop(api793); }
for (member793 in core793) { if (status(member793) == STOPPED) {
    stop(member793);
} else {
    start(member793);
} }

process net794;
process db794 { depends_on: net794 };
process api794 { depends_on: net794, db794 };
group core794 = [net794, db794, api794];
if (autostart(api794) == true) { enable(api794); }
for (member794 in core794) { if (status(member794) == ERROR) {
    stop(member794);
} else {
    start(member794);
} }

process net795;
process db795 { depends_on: net795 };
process api795 { depends_on: net795, db795 };
group core795 = [net795, db795, api795];
if (autostart(api795) == false) { disable(api795); }
for (member795 in core795) { if (status(member795) == RUNNING) {
    stop(member795);
} else {
    start(member795);
} }

process net796;
process db796 { depends_on: net796 };
process api796 { depends_on: net796, db796 };
group core796 = [net796, db796, api796];
if (autostart(api796) == true) { start(api796); }
for (member796 in core796) { if (status(member796) == STOPPED) {
    stop(member796);
} else {
    start(member796);
} }

process net797;
process db797 { depends_on: net797 };
process api797 { depends_on: net797, db797 };
group core797 = [net797, db797, api797];
if (autostart(api797) == false) { stop(api797); }
for (member797 in core797) { if (status(member797) == ERROR) {
    stop(member797);
} else {
    start(member797);
} }

process net798;
process db798 { depends_on: net798 };
process api798 { depends_on: net798, db798 };
group core798 = [net798, db798, api798];
if (autostart(api798) == true) { enable(api798); }
for (member798 in core798) { if (status(member798) == RUNNING) {
    stop(member798);
} else {
    start(member798);
} }

process net799;
process db799 { depends_on: net799 };
process api799 { depends_on: net799, db799 };
group core799 = [net799, db799, api799];
if (autostart(api799) == false) { disable(api799); }
for (member799 in core799) { if (status(member799) == STOPPED) {
    stop(member799);
} else {
    start(member799);
} }

process net800;
process db800 { depends_on: net800 };
process api800 { depends_on: net800, db800 };
group core800 = [net800, db800, api800];
if (autostart(api800) == true) { start(api800); }
for (member800 in core800) { if (status(member800) == ERROR) {
    stop(member800);
} else {
    start(member800);
} }

process net801;
process db801 { depends_on: net801 };
process api801 { depends_on: net801, db801 };
group core801 = [net801, db801, api801];
if (autostart(api801) == false) { stop(api801); }
for (member801 in core801) { if (status(member801) == RUNNING) {
    stop(member801);
} else {
    start(member801);
} }

process net802;
process db802 { depends_on: net802 };
process api802 { depends_on: net802, db802 };
group core802 = [net802, db802, api802];
if (autostart(api802) == true) { enable(api802); }
for (member802 in core802) { if (status(member802) == STOPPED) {
    stop(member802);
} else {
    start(member802);
} }

process net803;
process db803 { depends_on: net803 };
process api803 { depends_on: net803, db803 };
group core803 = [net803, db803, api803];
if (autostart(api803) == false) { disable(api803); }
for (member803 in core803) { if (status(member803) == ERROR) {
    stop(member803);
} else {
    start(member803);
} }

process net804;
process db804 { depends_on: net804 };
process api804 { depends_on: net804, db804 };
group core804 = [net804, db804, api804];
if (autostart(api804) == true) { start(api804); }
for (member804 in core804) { if (status(member804) == RUNNING) {
    stop(member804);
} else {
    start(member804);
} }

process net805;
process db805 { depends_on: net805 };
process api805 { depends_on: net805, db805 };
group core805 = [net805, db805, api805];
if (autostart(api805) == false) { stop(api805); }
for (member805 in core805) { if (status(member805) == STOPPED) {
    stop(member805);
} else {
    start(member805);
} }

process net806;
process db806 { depends_on: net806 };
process api806 { depends_on: net806, db806 };
group core806 = [net806, db806, api806];
if (autostart(api806) == true) { enable(api806); }
for (member806 in core806) { if (status(member806) == ERROR) {
    stop(member806);
} else {
    start(member806);
} }

process net807;
process db807 { depends_on: net807 };
process api807 { depends_on: net807, db807 };
group core807 = [net807, db807, api807];
if (autostart(api807) == false) { disable(api807); }
for (member807 in core807) { if (status(member807) == RUNNING) {
    stop(member807);
} else {
    start(member807);
} }

process net808;
process db808 { depends_on: net808 };
process api808 { depends_on: net808, db808 };
group core808 = [net808, db808, api808];
if (autostart(api808) == true) { start(api808); }
for (member808 in core808) { if (status(member808) == STOPPED) {
    stop(member808);
} else {
    start(member808);
} }

process net809;
process db809 { depends_on: net809 };
process api809 { depends_on: net809, db809 };
group core809 = [net809, db809, api809];
if (autostart(api809) == false) { stop(api809); }
for (member809 in core809) { if (status(member809) == ERROR) {
    stop(member809);
} else {
    start(member809);
} }

process net810;
process db810 { depends_on: net810 };
process api810 { depends_on: net810, db810 };
group core810 = [net810, db810, api810];
if (autostart(api810) == true) { enable(api810); }
for (member810 in core810) { if (status(member810) == RUNNING) {
    stop(member810);
} else {
    start(member810);
} }

process net811;
process db811 { depends_on: net811 };
process api811 { depends_on: net811, db811 };
group core811 = [net811, db811, api811];
if (autostart(api811) == false) { disable(api811); }
for (member811 in core811) { if (status(member811) == STOPPED) {
    stop(member811);
} else {
    start(member811);
} }

process net812;
process db812 { depends_on: net812 };
process api812 { depends_on: net812, db812 };
group core812 = [net812, db812, api812];
if (autostart(api812) == true) { start(api812); }
for (member812 in core812) { if (status(member812) == ERROR) {
    stop(member812);
} else {
    start(member812);
} }

process net813;
process db813 { depends_on: net813 };
process api813 { depends_on: net813, db813 };
group core813 = [net813, db813, api813];
if (autostart(api813) == false) { stop(api813); }
for (member813 in core813) { if (status(member813) == RUNNING) {
    stop(member813);
} else {
    start(member813);
} }

process net814;
process db814 { depends_on: net814 };
process api814 { depends_on: net814, db814 };
group core814 = [net814, db814, api814];
if (autostart(api814) == true) { enable(api814); }
for (member814 in core814) { if (status(member814) == STOPPED) {
    stop(member814);
} else {
    start(member814);
} }

process net815;
process db815 { depends_on: net815 };
process api815 { depends_on: net815, db815 };
group core815 = [net815, db815, api815];
if (autostart(api815) == false) { disable(api815); }
for (member815 in core815) { if (status(member815) == ERROR) {
    stop(member815);
} else {
    start(member815);
} }

process net816;
process db816 { depends_on: net816 };
process api816 { depends_on: net816, db816 };
group core816 = [net816, db816, api816];
if (autostart(api816) == true) { start(api816); }
for (member816 in core816) { if (status(member816) == RUNNING) {
    stop(member816);
} else {
    start(member816);
} }

process net817;
process db817 { depends_on: net817 };
process api817 { depends_on: net817, db817 };
group core817 = [net817, db817, api817];
if (autostart(api817) == false) { stop(api817); }
for (member817 in core817) { if (status(member817) == STOPPED) {
    stop(member817);
} else {
    start(member817);
} }

process net818;
process db818 { depends_on: net818 };
process api818 { depends_on: net818, db818 };
group core818 = [net818, db818, api818];
if (autostart(api818) == true) { enable(api818); }
for (member818 in core818) { if (status(member818) == ERROR) {
    stop(member818);
} else {
    start(member818);
} }

process net819;
process db819 { depends_on: net819 };
process api819 { depends_on: net819, db819 };
group core819 = [net819, db819, api819];
if (autostart(api819) == false) { disable(api819); }
for (member819 in core819) { if (status(member819) == RUNNING) {
    stop(member819);
} else {
    start(member819);
} }

process net820;
process db820 { depends_on: net820 };
process api820 { depends_on: net820, db820 };
group core820 = [net820, db820, api820];
if (autostart(api820) == true) { start(api820); }
for (member820 in core820) { if (status(member820) == STOPPED) {
    stop(member820);
} else {
    start(member820);
} }

process net821;
process db821 { depends_on: net821 };
process api821 { depends_on: net821, db821 };
group core821 = [net821, db821, api821];
if (autostart(api821) == false) { stop(api821); }
for (member821 in core821) { if (status(member821) == ERROR) {
    stop(member821);
} else {
    start(member821);
} }

process net822;
process db822 { depends_on: net822 };
process api822 { depends_on: net822, db822 };
group core822 = [net822, db822, api822];
if (autostart(api822) == true) { enable(api822); }
for (member822 in core822) { if (status(member822) == RUNNING) {
    stop(member822);
} else {
    start(member822);
} }

process net823;
process db823 { depends_on: net823 };
process api823 { depends_on: net823, db823 };
group core823 = [net823, db823, api823];
if (autostart(api823) == false) { disable(api823); }
for (member823 in core823) { if (status(member823) == STOPPED) {
    stop(member823);
} else {
    start(member823);
} }

process net824;
process db824 { depends_on: net824 };
process api824 { depends_on: net824, db824 };
group core824 = [net824, db824, api824];
if (autostart(api824) == true) { start(api824); }
for (member824 in core824) { if (status(member824) == ERROR) {
    stop(member824);
} else {
    start(member824);
} }

process net825;
process db825 { depends_on: net825 };
process api825 { depends_on: net825, db825 };
group core825 = [net825, db825, api825];
if (autostart(api825) == false) { stop(api825); }
for (member825 in core825) { if (status(member825) == RUNNING) {
    stop(member825);
} else {
    start(member825);
} }

process net826;
process db826 { depends_on: net826 };
process api826 { depends_on: net826, db826 };
group core826 = [net826, db826, api826];
if (autostart(api826) == true) { enable(api826); }
for (member826 in core826) { if (status(member826) == STOPPED) {
    stop(member826);
} else {
    start(member826);
} }

process net827;
process db827 { depends_on: net827 };
process api827 { depends_on: net827, db827 };
group core827 = [net827, db827, api827];
if (autostart(api827) == false) { disable(api827); }
for (member827 in core827) { if (status(member827) == ERROR) {
    stop(member827);
} else {
    start(member827);
} }

process net828;
process db828 { depends_on: net828 };
process api828 { depends_on: net828, db828 };
group core828 = [net828, db828, api828];
if (autostart(api828) == true) { start(api828); }
for (member828 in core828) { if (status(member828) == RUNNING) {
    stop(member828);
} else {
    start(member828);
} }

process net829;
process db829 { depends_on: net829 };
process api829 { depends_on: net829, db829 };
group core829 = [net829, db829, api829];
if (autostart(api829) == false) { stop(api829); }
for (member829 in core829) { if (status(member829) == STOPPED) {
    stop(member829);
} else {
    start(member829);
} }

process net830;
process db830 { depends_on: net830 };
process api830 { depends_on: net830, db830 };
group core830 = [net830, db830, api830];
if (autostart(api830) == true) { enable(api830); }
for (member830 in core830) { if (status(member830) == ERROR) {
    stop(member830);
} else {
    start(member830);
} }

process net831;
process db831 { depends_on: net831 };
process api831 { depends_on: net831, db831 };
group core831 = [net831, db831, api831];
if (autostart(api831) == false) { disable(api831); }
for (member831 in core831) { if (status(member831) == RUNNING) {
    stop(member831);
} else {
    start(member831);
} }

process net832;
process db832 { depends_on: net832 };
process api832 { depends_on: net832, db832 };
group core832 = [net832, db832, api832];
if (autostart(api832) == true) { start(api832); }
for (member832 in core832) { if (status(member832) == STOPPED) {
    stop(member832);
} else {
    start(member832);
} }

process net833;
process db833 { depends_on: net833 };
process api833 { depends_on: net833, db833 };
group core833 = [net833, db833, api833];
if (autostart(api833) == false) { stop(api833); }
for (member833 in core833) { if (status(member833) == ERROR) {
    stop(member833);
} else {
    start(member833);
} }

process net834;
process db834 { depends_on: net834 };
process api834 { depends_on: net834, db834 };
group core834 = [net834, db834, api834];
if (autostart(api834) == true) { enable(api834); }
for (member834 in core834) { if (status(member834) == RUNNING) {
    stop(member834);
} else {
    start(member834);
} }

process net835;
process db835 { depends_on: net835 };
process api835 { depends_on: net835, db835 };
group core835 = [net835, db835, api835];
if (autostart(api835) == false) { disable(api835); }
for (member835 in core835) { if (status(member835) == STOPPED) {
    stop(member835);
} else {
    start(member835);
} }

process net836;
process db836 { depends_on: net836 };
process api836 { depends_on: net836, db836 };
group core836 = [net836, db836, api836];
if (autostart(api836) == true) { start(api836); }
for (member836 in core836) { if (status(member836) == ERROR) {
    stop(member836);
} else {
    start(member836);
} }

process net837;
process db837 { depends_on: net837 };
process api837 { depends_on: net837, db837 };
group core837 = [net837, db837, api837];
if (autostart(api837) == false) { stop(api837); }
for (member837 in core837) { if (status(member837) == RUNNING) {
    stop(member837);
} else {
    start(member837);
} }

process net838;
process db838 { depends_on: net838 };
process api838 { depends_on: net838, db838 };
group core838 = [net838, db838, api838];
if (autostart(api838) == true) { enable(api838); }
for (member838 in core838) { if (status(member838) == STOPPED) {
    stop(member838);
} else {
    start(member838);
} }

process net839;
process db839 { depends_on: net839 };
process api839 { depends_on: net839, db839 };
group core839 = [net839, db839, api839];
if (autostart(api839) == false) { disable(api839); }
for (member839 in core839) { if (status(member839) == ERROR) {
    stop(member839);
} else {
    start(member839);
} }

process net840;
process db840 { depends_on: net840 };
process api840 { depends_on: net840, db840 };
group core840 = [net840, db840, api840];
if (autostart(api840) == true) { start(api840); }
for (member840 in core840) { if (status(member840) == RUNNING) {
    stop(member840);
} else {
    start(member840);
} }

process net841;
process db841 { depends_on: net841 };
process api841 { depends_on: net841, db841 };
group core841 = [net841, db841, api841];
if (autostart(api841) == false) { stop(api841); }
for (member841 in core841) { if (status(member841) == STOPPED) {
    stop(member841);
} else {
    start(member841);
} }

process net842;
process db842 { depends_on: net842 };
process api842 { depends_on: net842, db842 };
group core842 = [net842, db842, api842];
if (autostart(api842) == true) { enable(api842); }
for (member842 in core842) { if (status(member842) == ERROR) {
    stop(member842);
} else {
    start(member842);
} }

process net843;
process db843 { depends_on: net843 };
process api843 { depends_on: net843, db843 };
group core843 = [net843, db843, api843];
if (autostart(api843) == false) { disable(api843); }
for (member843 in core843) { if (status(member843) == RUNNING) {
    stop(member843);
} else {
    start(member843);
} }

process net844;
process db844 { depends_on: net844 };
process api844 { depends_on: net844, db844 };
group core844 = [net844, db844, api844];
if (autostart(api844) == true) { start(api844); }
for (member844 in core844) { if (status(member844) == STOPPED) {
    stop(member844);
} else {
    start(member844);
} }

process net845;
process db845 { depends_on: net845 };
process api845 { depends_on: net845, db845 };
group core845 = [net845, db845, api845];
if (autostart(api845) == false) { stop(api845); }
for (member845 in core845) { if (status(member845) == ERROR) {
    stop(member845);
} else {
    start(member845);
} }

process net846;
process db846 { depends_on: net846 };
process api846 { depends_on: net846, db846 };
group core846 = [net846, db846, api846];
if (autostart(api846) == true) { enable(api846); }
for (member846 in core846) { if (status(member846) == RUNNING) {
    stop(member846);
} else {
    start(member846);
} }

process net847;
process db847 { depends_on: net847 };
process api847 { depends_on: net847, db847 };
group core847 = [net847, db847, api847];
if (autostart(api847) == false) { disable(api847); }
for (member847 in core847) { if (status(member847) == STOPPED) {
    stop(member847);
} else {
    start(member847);
} }

process net848;
process db848 { depends_on: net848 };
process api848 { depends_on: net848, db848 };
group core848 = [net848, db848, api848];
if (autostart(api848) == true) { start(api848); }
for (member848 in core848) { if (status(member848) == ERROR) {
    stop(member848);
} else {
    start(member848);
} }

process net849;
process db849 { depends_on: net849 };
process api849 { depends_on: net849, db849 };
group core849 = [net849, db849, api849];
if (autostart(api849) == false) { stop(api849); }
for (member849 in core849) { if (status(member849) == RUNNING) {
    stop(member849);
} else {
    start(member849);
} }

process net850;
process db850 { depends_on: net850 };
process api850 { depends_on: net850, db850 };
group core850 = [net850, db850, api850];
if (autostart(api850) == true) { enable(api850); }
for (member850 in core850) { if (status(member850) == STOPPED) {
    stop(member850);
} else {
    start(member850);
} }

process net851;
process db851 { depends_on: net851 };
process api851 { depends_on: net851, db851 };
group core851 = [net851, db851, api851];
if (autostart(api851) == false) { disable(api851); }
for (member851 in core851) { if (status(member851) == ERROR) {
    stop(member851);
} else {
    start(member851);
} }

process net852;
process db852 { depends_on: net852 };
process api852 { depends_on: net852, db852 };
group core852 = [net852, db852, api852];
if (autostart(api852) == true) { start(api852); }
for (member852 in core852) { if (status(member852) == RUNNING) {
    stop(member852);
} else {
    start(member852);
} }

process net853;
process db853 { depends_on: net853 };
process api853 { depends_on: net853, db853 };
group core853 = [net853, db853, api853];
if (autostart(api853) == false) { stop(api853); }
for (member853 in core853) { if (status(member853) == STOPPED) {
    stop(member853);
} else {
    start(member853);
} }

process net854;
process db854 { depends_on: net854 };
process api854 { depends_on: net854, db854 };
group core854 = [net854, db854, api854];
if (autostart(api854) == true) { enable(api854); }
for (member854 in core854) { if (status(member854) == ERROR) {
    stop(member854);
} else {
    start(member854);
} }

process net855;
process db855 { depends_on: net855 };
process api855 { depends_on: net855, db855 };
group core855 = [net855, db855, api855];
if (autostart(api855) == false) { disable(api855); }
for (member855 in core855) { if (status(member855) == RUNNING) {
    stop(member855);
} else {
    start(member855);
} }

process net856;
process db856 { depends_on: net856 };
process api856 { depends_on: net856, db856 };
group core856 = [net856, db856, api856];
if (autostart(api856) == true) { start(api856); }
for (member856 in core856) { if (status(member856) == STOPPED) {
    stop(member856);
} else {
    start(member856);
} }

process net857;
process db857 { depends_on: net857 };
process api857 { depends_on: net857, db857 };
group core857 = [net857, db857, api857];
if (autostart(api857) == false) { stop(api857); }
for (member857 in core857) { if (status(member857) == ERROR) {
    stop(member857);
} else {
    start(member857);
} }

process net858;
process db858 { depends_on: net858 };
process api858 { depends_on: net858, db858 };
group core858 = [net858, db858, api858];
if (autostart(api858) == true) { enable(api858); }
for (member858 in core858) { if (status(member858) == RUNNING) {
    stop(member858);
} else {
    start(member858);
} }

process net859;
process db859 { depends_on: net859 };
process api859 { depends_on: net859, db859 };
group core859 = [net859, db859, api859];
if (autostart(api859) == false) { disable(api859); }
for (member859 in core859) { if (status(member859) == STOPPED) {
    stop(member859);
} else {
    start(member859);
} }

process net860;
process db860 { depends_on: net860 };
process api860 { depends_on: net860, db860 };
group core860 = [net860, db860, api860];
if (autostart(api860) == true) { start(api860); }
for (member860 in core860) { if (status(member860) == ERROR) {
    stop(member860);
} else {
    start(member860);
} }

process net861;
process db861 { depends_on: net861 };
process api861 { depends_on: net861, db861 };
group core861 = [net861, db861, api861];
if (autostart(api861) == false) { stop(api861); }
for (member861 in core861) { if (status(member861) == RUNNING) {
    stop(member861);
} else {
    start(member861);
} }

process net862;
process db862 { depends_on: net862 };
process api862 { depends_on: net862, db862 };
group core862 = [net862, db862, api862];
if (autostart(api862) == true) { enable(api862); }
for (member862 in core862) { if (status(member862) == STOPPED) {
    stop(member862);
} else {
    start(member862);
} }

process net863;
process db863 { depends_on: net863 };
process api863 { depends_on: net863, db863 };
group core863 = [net863, db863, api863];
if (autostart(api863) == false) { disable(api863); }
for (member863 in core863) { if (status(member863) == ERROR) {
    stop(member863);
} else {
    start(member863);
} }

process net864;
process db864 { depends_on: net864 };
process api864 { depends_on: net864, db864 };
group core864 = [net864, db864, api864];
if (autostart(api864) == true) { start(api864); }
for (member864 in core864) { if (status(member864) == RUNNING) {
    stop(member864);
} else {
    start(member864);
} }

process net865;
process db865 { depends_on: net865 };
process api865 { depends_on: net865, db865 };
group core865 = [net865, db865, api865];
if (autostart(api865) == false) { stop(api865); }
for (member865 in core865) { if (status(member865) == STOPPED) {
    stop(member865);
} else {
    start(member865);
} }

process net866;
process db866 { depends_on: net866 };
process api866 { depends_on: net866, db866 };
group core866 = [net866, db866, api866];
if (autostart(api866) == true) { enable(api866); }
for (member866 in core866) { if (status(member866) == ERROR) {
    stop(member866);
} else {
    start(member866);
} }

process net867;
process db867 { depends_on: net867 };
process api867 { depends_on: net867, db867 };
group core867 = [net867, db867, api867];
if (autostart(api867) == false) { disable(api867); }
for (member867 in core867) { if (status(member867) == RUNNING) {
    stop(member867);
} else {
    start(member867);
} }

process net868;
process db868 { depends_on: net868 };
process api868 { depends_on: net868, db868 };
group core868 = [net868, db868, api868];
if (autostart(api868) == true) { start(api868); }
for (member868 in core868) { if (status(member868) == STOPPED) {
    stop(member868);
} else {
    start(member868);
} }

process net869;
process db869 { depends_on: net869 };
process api869 { depends_on: net869, db869 };
group core869 = [net869, db869, api869];
if (autostart(api869) == false) { stop(api869); }
for (member869 in core869) { if (status(member869) == ERROR) {
    stop(member869);
} else {
    start(member869);
} }

process net870;
process db870 { depends_on: net870 };
process api870 { depends_on: net870, db870 };
group core870 = [net870, db870, api870];
if (autostart(api870) == true) { enable(api870); }
for (member870 in core870) { if (status(member870) == RUNNING) {
    stop(member870);
} else {
    start(member870);
} }

process net871;
process db871 { depends_on: net871 };
process api871 { depends_on: net871, db871 };
group core871 = [net871, db871, api871];
if (autostart(api871) == false) { disable(api871); }
for (member871 in core871) { if (status(member871) == STOPPED) {
    stop(member871);
} else {
    start(member871);
} }

process net872;
process db872 { depends_on: net872 };
process api872 { depends_on: net872, db872 };
group core872 = [net872, db872, api872];
if (autostart(api872) == true) { start(api872); }
for (member872 in core872) { if (status(member872) == ERROR) {
    stop(member872);
} else {
    start(member872);
} }

process net873;
process db873 { depends_on: net873 };
process api873 { depends_on: net873, db873 };
group core873 = [net873, db873, api873];
if (autostart(api873) == false) { stop(api873); }
for (member873 in core873) { if (status(member873) == RUNNING) {
    stop(member873);
} else {
    start(member873);
} }

process net874;
process db874 { depends_on: net874 };
process api874 { depends_on: net874, db874 };
group core874 = [net874, db874, api874];
if (autostart(api874) == true) { enable(api874); }
for (member874 in core874) { if (status(member874) == STOPPED) {
    stop(member874);
} else {
    start(member874);
} }

process net875;
process db875 { depends_on: net875 };
process api875 { depends_on: net875, db875 };
group core875 = [net875, db875, api875];
if (autostart(api875) == false) { disable(api875); }
for (member875 in core875) { if (status(member875) == ERROR) {
    stop(member875);
} else {
    start(member875);
} }

process net876;
process db876 { depends_on: net876 };
process api876 { depends_on: net876, db876 };
group core876 = [net876, db876, api876];
if (autostart(api876) == true) { start(api876); }
for (member876 in core876) { if (status(member876) == RUNNING) {
    stop(member876);
} else {
    start(member876);
} }

process net877;
process db877 { depends_on: net877 };
process api877 { depends_on: net877, db877 };
group core877 = [net877, db877, api877];
if (autostart(api877) == false) { stop(api877); }
for (member877 in core877) { if (status(member877) == STOPPED) {
    stop(member877);
} else {
    start(member877);
} }

process net878;
process db878 { depends_on: net878 };
process api878 { depends_on: net878, db878 };
group core878 = [net878, db878, api878];
if (autostart(api878) == true) { enable(api878); }
for (member878 in core878) { if (status(member878) == ERROR) {
    stop(member878);
} else {
    start(member878);
} }

process net879;
process db879 { depends_on: net879 };
process api879 { depends_on: net879, db879 };
group core879 = [net879, db879, api879];
if (autostart(api879) == false) { disable(api879); }
for (member879 in core879) { if (status(member879) == RUNNING) {
    stop(member879);
} else {
    start(member879);
} }

process net880;
process db880 { depends_on: net880 };
process api880 { depends_on: net880, db880 };
group core880 = [net880, db880, api880];
if (autostart(api880) == true) { start(api880); }
for (member880 in core880) { if (status(member880) == STOPPED) {
    stop(member880);
} else {
    start(member880);
} }

process net881;
process db881 { depends_on: net881 };
process api881 { depends_on: net881, db881 };
group core881 = [net881, db881, api881];
if (autostart(api881) == false) { stop(api881); }
for (member881 in core881) { if (status(member881) == ERROR) {
    stop(member881);
} else {
    start(member881);
} }

process net882;
process db882 { depends_on: net882 };
process api882 { depends_on: net882, db882 };
group core882 = [net882, db882, api882];
if (autostart(api882) == true) { enable(api882); }
for (member882 in core882) { if (status(member882) == RUNNING) {
    stop(member882);
} else {
    start(member882);
} }

process net883;
process db883 { depends_on: net883 };
process api883 { depends_on: net883, db883 };
group core883 = [net883, db883, api883];
if (autostart(api883) == false) { disable(api883); }
for (member883 in core883) { if (status(member883) == STOPPED) {
    stop(member883);
} else {
    start(member883);
} }

process net884;
process db884 { depends_on: net884 };
process api884 { depends_on: net884, db884 };
group core884 = [net884, db884, api884];
if (autostart(api884) == true) { start(api884); }
for (member884 in core884) { if (status(member884) == ERROR) {
    stop(member884);
} else {
    start(member884);
} }

process net885;
process db885 { depends_on: net885 };
process api885 { depends_on: net885, db885 };
group core885 = [net885, db885, api885];
if (autostart(api885) == false) { stop(api885); }
for (member885 in core885) { if (status(member885) == RUNNING) {
    stop(member885);
} else {
    start(member885);
} }

process net886;
process db886 { depends_on: net886 };
process api886 { depends_on: net886, db886 };
group core886 = [net886, db886, api886];
if (autostart(api886) == true) { enable(api886); }
for (member886 in core886) { if (status(member886) == STOPPED) {
    stop(member886);
} else {
    start(member886);
} }

process net887;
process db887 { depends_on: net887 };
process api887 { depends_on: net887, db887 };
group core887 = [net887, db887, api887];
if (autostart(api887) == false) { disable(api887); }
for (member887 in core887) { if (status(member887) == ERROR) {
    stop(member887);
} else {
    start(member887);
} }

process net888;
process db888 { depends_on: net888 };
process api888 { depends_on: net888, db888 };
group core888 = [net888, db888, api888];
if (autostart(api888) == true) { start(api888); }
for (member888 in core888) { if (status(member888) == RUNNING) {
    stop(member888);
} else {
    start(member888);
} }

process net889;
process db889 { depends_on: net889 };
process api889 { depends_on: net889, db889 };
group core889 = [net889, db889, api889];
if (autostart(api889) == false) { stop(api889); }
for (member889 in core889) { if (status(member889) == STOPPED) {
    stop(member889);
} else {
    start(member889);
} }

process net890;
process db890 { depends_on: net890 };
process api890 { depends_on: net890, db890 };
group core890 = [net890, db890, api890];
if (autostart(api890) == true) { enable(api890); }
for (member890 in core890) { if (status(member890) == ERROR) {
    stop(member890);
} else {
    start(member890);
} }

process net891;
process db891 { depends_on: net891 };
process api891 { depends_on: net891, db891 };
group core891 = [net891, db891, api891];
if (autostart(api891) == false) { disable(api891); }
for (member891 in core891) { if (status(member891) == RUNNING) {
    stop(member891);
} else {
    start(member891);
} }

process net892;
process db892 { depends_on: net892 };
process api892 { depends_on: net892, db892 };
group core892 = [net892, db892, api892];
if (autostart(api892) == true) { start(api892); }
for (member892 in core892) { if (status(member892) == STOPPED) {
    stop(member892);
} else {
    start(member892);
} }

process net893;
process db893 { depends_on: net893 };
process api893 { depends_on: net893, db893 };
group core893 = [net893, db893, api893];
if (autostart(api893) == false) { stop(api893); }
for (member893 in core893) { if (status(member893) == ERROR) {
    stop(member893);
} else {
    start(member893);
} }

process net894;
process db894 { depends_on: net894 };
process api894 { depends_on: net894, db894 };
group core894 = [net894, db894, api894];
if (autostart(api894) == true) { enable(api894); }
for (member894 in core894) { if (status(member894) == RUNNING) {
    stop(member894);
} else {
    start(member894);
} }

process net895;
process db895 { depends_on: net895 };
process api895 { depends_on: net895, db895 };
group core895 = [net895, db895, api895];
if (autostart(api895) == false) { disable(api895); }
for (member895 in core895) { if (status(member895) == STOPPED) {
    stop(member895);
} else {
    start(member895);
} }

process net896;
process db896 { depends_on: net896 };
process api896 { depends_on: net896, db896 };
group core896 = [net896, db896, api896];
if (autostart(api896) == true) { start(api896); }
for (member896 in core896) { if (status(member896) == ERROR) {
    stop(member896);
} else {
    start(member896);
} }

process net897;
process db897 { depends_on: net897 };
process api897 { depends_on: net897, db897 };
group core897 = [net897, db897, api897];
if (autostart(api897) == false) { stop(api897); }
for (member897 in core897) { if (status(member897) == RUNNING) {
    stop(member897);
} else {
    start(member897);
} }

process net898;
process db898 { depends_on: net898 };
process api898 { depends_on: net898, db898 };
group core898 = [net898, db898, api898];
if (autostart(api898) == true) { enable(api898); }
for (member898 in core898) { if (status(member898) == STOPPED) {
    stop(member898);
} else {
    start(member898);
} }

process net899;
process db899 { depends_on: net899 };
process api899 { depends_on: net899, db899 };
group core899 = [net899, db899, api899];
if (autostart(api899) == false) { disable(api899); }
for (member899 in core899) { if (status(member899) == ERROR) {
    stop(member899);
} else {
    start(member899);
} }

process net900;
process db900 { depends_on: net900 };
process api900 { depends_on: net900, db900 };
group core900 = [net900, db900, api900];
if (autostart(api900) == true) { start(api900); }
for (member900 in core900) { if (status(member900) == RUNNING) {
    stop(member900);
} else {
    start(member900);
} }

process net901;
process db901 { depends_on: net901 };
process api901 { depends_on: net901, db901 };
group core901 = [net901, db901, api901];
if (autostart(api901) == false) { stop(api901); }
for (member901 in core901) { if (status(member901) == STOPPED) {
    stop(member901);
} else {
    start(member901);
} }

process net902;
process db902 { depends_on: net902 };
process api902 { depends_on: net902, db902 };
group core902 = [net902, db902, api902];
if (autostart(api902) == true) { enable(api902); }
for (member902 in core902) { if (status(member902) == ERROR) {
    stop(member902);
} else {
    start(member902);
} }

process net903;
process db903 { depends_on: net903 };
process api903 { depends_on: net903, db903 };
group core903 = [net903, db903, api903];
if (autostart(api903) == false) { disable(api903); }
for (member903 in core903) { if (status(member903) == RUNNING) {
    stop(member903);
} else {
    start(member903);
} }

process net904;
process db904 { depends_on: net904 };
process api904 { depends_on: net904, db904 };
group core904 = [net904, db904, api904];
if (autostart(api904) == true) { start(api904); }
for (member904 in core904) { if (status(member904) == STOPPED) {
    stop(member904);
} else {
    start(member904);
} }

process net905;
process db905 { depends_on: net905 };
process api905 { depends_on: net905, db905 };
group core905 = [net905, db905, api905];
if (autostart(api905) == false) { stop(api905); }
for (member905 in core905) { if (status(member905) == ERROR) {
    stop(member905);
} else {
    start(member905);
} }

process net906;
process db906 { depends_on: net906 };
process api906 { depends_on: net906, db906 };
group core906 = [net906, db906, api906];
if (autostart(api906) == true) { enable(api906); }
for (member906 in core906) { if (status(member906) == RUNNING) {
    stop(member906);
} else {
    start(member906);
} }

process net907;
process db907 { depends_on: net907 };
process api907 { depends_on: net907, db907 };
group core907 = [net907, db907, api907];
if (autostart(api907) == false) { disable(api907); }
for (member907 in core907) { if (status(member907) == STOPPED) {
    stop(member907);
} else {
    start(member907);
} }

process net908;
process db908 { depends_on: net908 };
process api908 { depends_on: net908, db908 };
group core908 = [net908, db908, api908];
if (autostart(api908) == true) { start(api908); }
for (member908 in core908) { if (status(member908) == ERROR) {
    stop(member908);
} else {
    start(member908);
} }

process net909;
process db909 { depends_on: net909 };
process api909 { depends_on: net909, db909 };
group core909 = [net909, db909, api909];
if (autostart(api909) == false) { stop(api909); }
for (member909 in core909) { if (status(member909) == RUNNING) {
    stop(member909);
} else {
    start(member909);
} }

process net910;
process db910 { depends_on: net910 };
process api910 { depends_on: net910, db910 };
group core910 = [net910, db910, api910];
if (autostart(api910) == true) { enable(api910); }
for (member910 in core910) { if (status(member910) == STOPPED) {
    stop(member910);
} else {
    start(member910);
} }

process net911;
process db911 { depends_on: net911 };
process api911 { depends_on: net911, db911 };
group core911 = [net911, db911, api911];
if (autostart(api911) == false) { disable(api911); }
for (member911 in core911) { if (status(member911) == ERROR) {
    stop(member911);
} else {
    start(member911);
} }

process net912;
process db912 { depends_on: net912 };
process api912 { depends_on: net912, db912 };
group core912 = [net912, db912, api912];
if (autostart(api912) == true) { start(api912); }
for (member912 in core912) { if (status(member912) == RUNNING) {
    stop(member912);
} else {
    start(member912);
} }

process net913;
process db913 { depends_on: net913 };
process api913 { depends_on: net913, db913 };
group core913 = [net913, db913, api913];
if (autostart(api913) == false) { stop(api913); }
for (member913 in core913) { if (status(member913) == STOPPED) {
    stop(member913);
} else {
    start(member913);
} }

process net914;
process db914 { depends_on: net914 };
process api914 { depends_on: net914, db914 };
group core914 = [net914, db914, api914];
if (autostart(api914) == true) { enable(api914); }
for (member914 in core914) { if (status(member914) == ERROR) {
    stop(member914);
} else {
    start(member914);
} }

process net915;
process db915 { depends_on: net915 };
process api915 { depends_on: net915, db915 };
group core915 = [net915, db915, api915];
if (autostart(api915) == false) { disable(api915); }
for (member915 in core915) { if (status(member915) == RUNNING) {
    stop(member915);
} else {
    start(member915);
} }

process net916;
process db916 { depends_on: net916 };
process api916 { depends_on: net916, db916 };
group core916 = [net916, db916, api916];
if (autostart(api916) == true) { start(api916); }
for (member916 in core916) { if (status(member916) == STOPPED) {
    stop(member916);
} else {
    start(member916);
} }

process net917;
process db917 { depends_on: net917 };
process api917 { depends_on: net917, db917 };
group core917 = [net917, db917, api917];
if (autostart(api917) == false) { stop(api917); }
for (member917 in core917) { if (status(member917) == ERROR) {
    stop(member917);
} else {
    start(member917);
} }

process net918;
process db918 { depends_on: net918 };
process api918 { depends_on: net918, db918 };
group core918 = [net918, db918, api918];
if (autostart(api918) == true) { enable(api918); }
for (member918 in core918) { if (status(member918) == RUNNING) {
    stop(member918);
} else {
    start(member918);
} }

process net919;
process db919 { depends_on: net919 };
process api919 { depends_on: net919, db919 };
group core919 = [net919, db919, api919];
if (autostart(api919) == false) { disable(api919); }
for (member919 in core919) { if (status(member919) == STOPPED) {
    stop(member919);
} else {
    start(member919);
} }

process net920;
process db920 { depends_on: net920 };
process api920 { depends_on: net920, db920 };
group core920 = [net920, db920, api920];
if (autostart(api920) == true) { start(api920); }
for (member920 in core920) { if (status(member920) == ERROR) {
    stop(member920);
} else {
    start(member920);
} }

process net921;
process db921 { depends_on: net921 };
process api921 { depends_on: net921, db921 };
group core921 = [net921, db921, api921];
if (autostart(api921) == false) { stop(api921); }
for (member921 in core921) { if (status(member921) == RUNNING) {
    stop(member921);
} else {
    start(member921);
} }

process net922;
process db922 { depends_on: net922 };
process api922 { depends_on: net922, db922 };
group core922 = [net922, db922, api922];
if (autostart(api922) == true) { enable(api922); }
for (member922 in core922) { if (status(member922) == STOPPED) {
    stop(member922);
} else {
    start(member922);
} }

process net923;
process db923 { depends_on: net923 };
process api923 { depends_on: net923, db923 };
group core923 = [net923, db923, api923];
if (autostart(api923) == false) { disable(api923); }
for (member923 in core923) { if (status(member923) == ERROR) {
    stop(member923);
} else {
    start(member923);
} }

process net924;
process db924 { depends_on: net924 };
process api924 { depends_on: net924, db924 };
group core924 = [net924, db924, api924];
if (autostart(api924) == true) { start(api924); }
for (member924 in core924) { if (status(member924) == RUNNING) {
    stop(member924);
} else {
    start(member924);
} }

process net925;
process db925 { depends_on: net925 };
process api925 { depends_on: net925, db925 };
group core925 = [net925, db925, api925];
if (autostart(api925) == false) { stop(api925); }
for (member925 in core925) { if (status(member925) == STOPPED) {
    stop(member925);
} else {
    start(member925);
} }

process net926;
process db926 { depends_on: net926 };
process api926 { depends_on: net926, db926 };
group core926 = [net926, db926, api926];
if (autostart(api926) == true) { enable(api926); }
for (member926 in core926) { if (status(member926) == ERROR) {
    stop(member926);
} else {
    start(member926);
} }

process net927;
process db927 { depends_on: net927 };
process api927 { depends_on: net927, db927 };
group core927 = [net927, db927, api927];
if (autostart(api927) == false) { disable(api927); }
for (member927 in core927) { if (status(member927) == RUNNING) {
    stop(member927);
} else {
    start(member927);
} }

process net928;
process db928 { depends_on: net928 };
process api928 { depends_on: net928, db928 };
group core928 = [net928, db928, api928];
if (autostart(api928) == true) { start(api928); }
for (member928 in core928) { if (status(member928) == STOPPED) {
    stop(member928);
} else {
    start(member928);
} }

process net929;
process db929 { depends_on: net929 };
process api929 { depends_on: net929, db929 };
group core929 = [net929, db929, api929];
if (autostart(api929) == false) { stop(api929); }
for (member929 in core929) { if (status(member929) == ERROR) {
    stop(member929);
} else {
    start(member929);
} }

process net930;
process db930 { depends_on: net930 };
process api930 { depends_on: net930, db930 };
group core930 = [net930, db930, api930];
if (autostart(api930) == true) { enable(api930); }
for (member930 in core930) { if (status(member930) == RUNNING) {
    stop(member930);
} else {
    start(member930);
} }

process net931;
process db931 { depends_on: net931 };
process api931 { depends_on: net931, db931 };
group core931 = [net931, db931, api931];
if (autostart(api931) == false) { disable(api931); }
for (member931 in core931) { if (status(member931) == STOPPED) {
    stop(member931);
} else {
    start(member931);
} }

process net932;
process db932 { depends_on: net932 };
process api932 { depends_on: net932, db932 };
group core932 = [net932, db932, api932];
if (autostart(api932) == true) { start(api932); }
for (member932 in core932) { if (status(member932) == ERROR) {
    stop(member932);
} else {
    start(member932);
} }

process net933;
process db933 { depends_on: net933 };
process api933 { depends_on: net933, db933 };
group core933 = [net933, db933, api933];
if (autostart(api933) == false) { stop(api933); }
for (member933 in core933) { if (status(member933) == RUNNING) {
    stop(member933);
} else {
    start(member933);
} }

process net934;
process db934 { depends_on: net934 };
process api934 { depends_on: net934, db934 };
group core934 = [net934, db934, api934];
if (autostart(api934) == true) { enable(api934); }
for (member934 in core934) { if (status(member934) == STOPPED) {
    stop(member934);
} else {
    start(member934);
} }

process net935;
process db935 { depends_on: net935 };
process api935 { depends_on: net935, db935 };
group core935 = [net935, db935, api935];
if (autostart(api935) == false) { disable(api935); }
for (member935 in core935) { if (status(member935) == ERROR) {
    stop(member935);
} else {
    start(member935);
} }

process net936;
process db936 { depends_on: net936 };
process api936 { depends_on: net936, db936 };
group core936 = [net936, db936, api936];
if (autostart(api936) == true) { start(api936); }
for (member936 in core936) { if (status(member936) == RUNNING) {
    stop(member936);
} else {
    start(member936);
} }

process net937;
process db937 { depends_on: net937 };
process api937 { depends_on: net937, db937 };
group core937 = [net937, db937, api937];
if (autostart(api937) == false) { stop(api937); }
for (member937 in core937) { if (status(member937) == STOPPED) {
    stop(member937);
} else {
    start(member937);
} }

process net938;
process db938 { depends_on: net938 };
process api938 { depends_on: net938, db938 };
group core938 = [net938, db938, api938];
if (autostart(api938) == true) { enable(api938); }
for (member938 in core938) { if (status(member938) == ERROR) {
    stop(member938);
} else {
    start(member938);
} }

process net939;
process db939 { depends_on: net939 };
process api939 { depends_on: net939, db939 };
group core939 = [net939, db939, api939];
if (autostart(api939) == false) { disable(api939); }
for (member939 in core939) { if (status(member939) == RUNNING) {
    stop(member939);
} else {
    start(member939);
} }

process net940;
process db940 { depends_on: net940 };
process api940 { depends_on: net940, db940 };
group core940 = [net940, db940, api940];
if (autostart(api940) == true) { start(api940); }
for (member940 in core940) { if (status(member940) == STOPPED) {
    stop(member940);
} else {
    start(member940);
} }

process net941;
process db941 { depends_on: net941 };
process api941 { depends_on: net941, db941 };
group core941 = [net941, db941, api941];
if (autostart(api941) == false) { stop(api941); }
for (member941 in core941) { if (status(member941) == ERROR) {
    stop(member941);
} else {
    start(member941);
} }

process net942;
process db942 { depends_on: net942 };
process api942 { depends_on: net942, db942 };
group core942 = [net942, db942, api942];
if (autostart(api942) == true) { enable(api942); }
for (member942 in core942) { if (status(member942) == RUNNING) {
    stop(member942);
} else {
    start(member942);
} }

process net943;
process db943 { depends_on: net943 };
process api943 { depends_on: net943, db943 };
group core943 = [net943, db943, api943];
if (autostart(api943) == false) { disable(api943); }
for (member943 in core943) { if (status(member943) == STOPPED) {
    stop(member943);
} else {
    start(member943);
} }

process net944;
process db944 { depends_on: net944 };
process api944 { depends_on: net944, db944 };
group core944 = [net944, db944, api944];
if (autostart(api944) == true) { start(api944); }
for (member944 in core944) { if (status(member944) == ERROR) {
    stop(member944);
} else {
    start(member944);
} }

process net945;
process db945 { depends_on: net945 };
process api945 { depends_on: net945, db945 };
group core945 = [net945, db945, api945];
if (autostart(api945) == false) { stop(api945); }
for (member945 in core945) { if (status(member945) == RUNNING) {
    stop(member945);
} else {
    start(member945);
} }

process net946;
process db946 { depends_on: net946 };
process api946 { depends_on: net946, db946 };
group core946 = [net946, db946, api946];
if (autostart(api946) == true) { enable(api946); }
for (member946 in core946) { if (status(member946) == STOPPED) {
    stop(member946);
} else {
    start(member946);
} }

process net947;
process db947 { depends_on: net947 };
process api947 { depends_on: net947, db947 };
group core947 = [net947, db947, api947];
if (autostart(api947) == false) { disable(api947); }
for (member947 in core947) { if (status(member947) == ERROR) {
    stop(member947);
} else {
    start(member947);
} }

process net948;
process db948 { depends_on: net948 };
process api948 { depends_on: net948, db948 };
group core948 = [net948, db948, api948];
if (autostart(api948) == true) { start(api948); }
for (member948 in core948) { if (status(member948) == RUNNING) {
    stop(member948);
} else {
    start(member948);
} }

process net949;
process db949 { depends_on: net949 };
process api949 { depends_on: net949, db949 };
group core949 = [net949, db949, api949];
if (autostart(api949) == false) { stop(api949); }
for (member949 in core949) { if (status(member949) == STOPPED) {
    stop(member949);
} else {
    start(member949);
} }

process net950;
process db950 { depends_on: net950 };
process api950 { depends_on: net950, db950 };
group core950 = [net950, db950, api950];
if (autostart(api950) == true) { enable(api950); }
for (member950 in core950) { if (status(member950) == ERROR) {
    stop(member950);
} else {
    start(member950);
} }

process net951;
process db951 { depends_on: net951 };
process api951 { depends_on: net951, db951 };
group core951 = [net951, db951, api951];
if (autostart(api951) == false) { disable(api951); }
for (member951 in core951) { if (status(member951) == RUNNING) {
    stop(member951);
} else {
    start(member951);
} }

process net952;
process db952 { depends_on: net952 };
process api952 { depends_on: net952, db952 };
group core952 = [net952, db952, api952];
if (autostart(api952) == true) { start(api952); }
for (member952 in core952) { if (status(member952) == STOPPED) {
    stop(member952);
} else {
    start(member952);
} }

process net953;
process db953 { depends_on: net953 };
process api953 { depends_on: net953, db953 };
group core953 = [net953, db953, api953];
if (autostart(api953) == false) { stop(api953); }
for (member953 in core953) { if (status(member953) == ERROR) {
    stop(member953);
} else {
    start(member953);
} }

process net954;
process db954 { depends_on: net954 };
process api954 { depends_on: net954, db954 };
group core954 = [net954, db954, api954];
if (autostart(api954) == true) { enable(api954); }
for (member954 in core954) { if (status(member954) == RUNNING) {
    stop(member954);
} else {
    start(member954);
} }

process net955;
process db955 { depends_on: net955 };
process api955 { depends_on: net955, db955 };
group core955 = [net955, db955, api955];
if (autostart(api955) == false) { disable(api955); }
for (member955 in core955) { if (status(member955) == STOPPED) {
    stop(member955);
} else {
    start(member955);
} }

process net956;
process db956 { depends_on: net956 };
process api956 { depends_on: net956, db956 };
group core956 = [net956, db956, api956];
if (autostart(api956) == true) { start(api956); }
for (member956 in core956) { if (status(member956) == ERROR) {
    stop(member956);
} else {
    start(member956);
} }

process net957;
process db957 { depends_on: net957 };
process api957 { depends_on: net957, db957 };
group core957 = [net957, db957, api957];
if (autostart(api957) == false) { stop(api957); }
for (member957 in core957) { if (status(member957) == RUNNING) {
    stop(member957);
} else {
    start(member957);
} }

process net958;
process db958 { depends_on: net958 };
process api958 { depends_on: net958, db958 };
group core958 = [net958, db958, api958];
if (autostart(api958) == true) { enable(api958); }
for (member958 in core958) { if (status(member958) == STOPPED) {
    stop(member958);
} else {
    start(member958);
} }

process net959;
process db959 { depends_on: net959 };
process api959 { depends_on: net959, db959 };
group core959 = [net959, db959, api959];
if (autostart(api959) == false) { disable(api959); }
for (member959 in core959) { if (status(member959) == ERROR) {
    stop(member959);
} else {
    start(member959);
} }

process net960;
process db960 { depends_on: net960 };
process api960 { depends_on: net960, db960 };
group core960 = [net960, db960, api960];
if (autostart(api960) == true) { start(api960); }
for (member960 in core960) { if (status(member960) == RUNNING) {
    stop(member960);
} else {
    start(member960);
} }

process net961;
process db961 { depends_on: net961 };
process api961 { depends_on: net961, db961 };
group core961 = [net961, db961, api961];
if (autostart(api961) == false) { stop(api961); }
for (member961 in core961) { if (status(member961) == STOPPED) {
    stop(member961);
} else {
    start(member961);
} }

process net962;
process db962 { depends_on: net962 };
process api962 { depends_on: net962, db962 };
group core962 = [net962, db962, api962];
if (autostart(api962) == true) { enable(api962); }
for (member962 in core962) { if (status(member962) == ERROR) {
    stop(member962);
} else {
    start(member962);
} }

process net963;
process db963 { depends_on: net963 };
process api963 { depends_on: net963, db963 };
group core963 = [net963, db963, api963];
if (autostart(api963) == false) { disable(api963); }
for (member963 in core963) { if (status(member963) == RUNNING) {
    stop(member963);
} else {
    start(member963);
} }

process net964;
process db964 { depends_on: net964 };
process api964 { depends_on: net964, db964 };
group core964 = [net964, db964, api964];
if (autostart(api964) == true) { start(api964); }
for (member964 in core964) { if (status(member964) == STOPPED) {
    stop(member964);
} else {
    start(member964);
} }

process net965;
process db965 { depends_on: net965 };
process api965 { depends_on: net965, db965 };
group core965 = [net965, db965, api965];
if (autostart(api965) == false) { stop(api965); }
for (member965 in core965) { if (status(member965) == ERROR) {
    stop(member965);
} else {
    start(member965);
} }

process net966;
process db966 { depends_on: net966 };
process api966 { depends_on: net966, db966 };
group core966 = [net966, db966, api966];
if (autostart(api966) == true) { enable(api966); }
for (member966 in core966) { if (status(member966) == RUNNING) {
    stop(member966);
} else {
    start(member966);
} }

process net967;
process db967 { depends_on: net967 };
process api967 { depends_on: net967, db967 };
group core967 = [net967, db967, api967];
if (autostart(api967) == false) { disable(api967); }
for (member967 in core967) { if (status(member967) == STOPPED) {
    stop(member967);
} else {
    start(member967);
} }

process net968;
process db968 { depends_on: net968 };
process api968 { depends_on: net968, db968 };
group core968 = [net968, db968, api968];
if (autostart(api968) == true) { start(api968); }
for (member968 in core968) { if (status(member968) == ERROR) {
    stop(member968);
} else {
    start(member968);
} }

process net969;
process db969 { depends_on: net969 };
process api969 { depends_on: net969, db969 };
group core969 = [net969, db969, api969];
if (autostart(api969) == false) { stop(api969); }
for (member969 in core969) { if (status(member969) == RUNNING) {
    stop(member969);
} else {
    start(member969);
} }

process net970;
process db970 { depends_on: net970 };
process api970 { depends_on: net970, db970 };
group core970 = [net970, db970, api970];
if (autostart(api970) == true) { enable(api970); }
for (member970 in core970) { if (status(member970) == STOPPED) {
    stop(member970);
} else {
    start(member970);
} }

process net971;
process db971 { depends_on: net971 };
process api971 { depends_on: net971, db971 };
group core971 = [net971, db971, api971];
if (autostart(api971) == false) { disable(api971); }
for (member971 in core971) { if (status(member971) == ERROR) {
    stop(member971);
} else {
    start(member971);
} }

process net972;
process db972 { depends_on: net972 };
process api972 { depends_on: net972, db972 };
group core972 = [net972, db972, api972];
if (autostart(api972) == true) { start(api972); }
for (member972 in core972) { if (status(member972) == RUNNING) {
    stop(member972);
} else {
    start(member972);
} }

process net973;
process db973 { depends_on: net973 };
process api973 { depends_on: net973, db973 };
group core973 = [net973, db973, api973];
if (autostart(api973) == false) { stop(api973); }
for (member973 in core973) { if (status(member973) == STOPPED) {
    stop(member973);
} else {
    start(member973);
} }

process net974;
process db974 { depends_on: net974 };
process api974 { depends_on: net974, db974 };
group core974 = [net974, db974, api974];
if (autostart(api974) == true) { enable(api974); }
for (member974 in core974) { if (status(member974) == ERROR) {
    stop(member974);
} else {
    start(member974);
} }

process net975;
process db975 { depends_on: net975 };
process api975 { depends_on: net975, db975 };
group core975 = [net975, db975, api975];
if (autostart(api975) == false) { disable(api975); }
for (member975 in core975) { if (status(member975) == RUNNING) {
    stop(member975);
} else {
    start(member975);
} }

process net976;
process db976 { depends_on: net976 };
process api976 { depends_on: net976, db976 };
group core976 = [net976, db976, api976];
if (autostart(api976) == true) { start(api976); }
for (member976 in core976) { if (status(member976) == STOPPED) {
    stop(member976);
} else {
    start(member976);
} }

process net977;
process db977 { depends_on: net977 };
process api977 { depends_on: net977, db977 };
group core977 = [net977, db977, api977];
if (autostart(api977) == false) { stop(api977); }
for (member977 in core977) { if (status(member977) == ERROR) {
    stop(member977);
} else {
    start(member977);
} }

process net978;
process db978 { depends_on: net978 };
process api978 { depends_on: net978, db978 };
group core978 = [net978, db978, api978];
if (autostart(api978) == true) { enable(api978); }
for (member978 in core978) { if (status(member978) == RUNNING) {
    stop(member978);
} else {
    start(member978);
} }

process net979;
process db979 { depends_on: net979 };
process api979 { depends_on: net979, db979 };
group core979 = [net979, db979, api979];
if (autostart(api979) == false) { disable(api979); }
for (member979 in core979) { if (status(member979) == STOPPED) {
    stop(member979);
} else {
    start(member979);
} }

process net980;
process db980 { depends_on: net980 };
process api980 { depends_on: net980, db980 };
group core980 = [net980, db980, api980];
if (autostart(api980) == true) { start(api980); }
for (member980 in core980) { if (status(member980) == ERROR) {
    stop(member980);
} else {
    start(member980);
} }

process net981;
process db981 { depends_on: net981 };
process api981 { depends_on: net981, db981 };
group core981 = [net981, db981, api981];
if (autostart(api981) == false) { stop(api981); }
for (member981 in core981) { if (status(member981) == RUNNING) {
    stop(member981);
} else {
    start(member981);
} }

process net982;
process db982 { depends_on: net982 };
process api982 { depends_on: net982, db982 };
group core982 = [net982, db982, api982];
if (autostart(api982) == true) { enable(api982); }
for (member982 in core982) { if (status(member982) == STOPPED) {
    stop(member982);
} else {
    start(member982);
} }

process net983;
process db983 { depends_on: net983 };
process api983 { depends_on: net983, db983 };
group core983 = [net983, db983, api983];
if (autostart(api983) == false) { disable(api983); }
for (member983 in core983) { if (status(member983) == ERROR) {
    stop(member983);
} else {
    start(member983);
} }

process net984;
process db984 { depends_on: net984 };
process api984 { depends_on: net984, db984 };
group core984 = [net984, db984, api984];
if (autostart(api984) == true) { start(api984); }
for (member984 in core984) { if (status(member984) == RUNNING) {
    stop(member984);
} else {
    start(member984);
} }

process net985;
process db985 { depends_on: net985 };
process api985 { depends_on: net985, db985 };
group core985 = [net985, db985, api985];
if (autostart(api985) == false) { stop(api985); }
for (member985 in core985) { if (status(member985) == STOPPED) {
    stop(member985);
} else {
    start(member985);
} }

process net986;
process db986 { depends_on: net986 };
process api986 { depends_on: net986, db986 };
group core986 = [net986, db986, api986];
if (autostart(api986) == true) { enable(api986); }
for (member986 in core986) { if (status(member986) == ERROR) {
    stop(member986);
} else {
    start(member986);
} }

process net987;
process db987 { depends_on: net987 };
process api987 { depends_on: net987, db987 };
group core987 = [net987, db987, api987];
if (autostart(api987) == false) { disable(api987); }
for (member987 in core987) { if (status(member987) == RUNNING) {
    stop(member987);
} else {
    start(member987);
} }

process net988;
process db988 { depends_on: net988 };
process api988 { depends_on: net988, db988 };
group core988 = [net988, db988, api988];
if (autostart(api988) == true) { start(api988); }
for (member988 in core988) { if (status(member988) == STOPPED) {
    stop(member988);
} else {
    start(member988);
} }

process net989;
process db989 { depends_on: net989 };
process api989 { depends_on: net989, db989 };
group core989 = [net989, db989, api989];
if (autostart(api989) == false) { stop(api989); }
for (member989 in core989) { if (status(member989) == ERROR) {
    stop(member989);
} else {
    start(member989);
} }

process net990;
process db990 { depends_on: net990 };
process api990 { depends_on: net990, db990 };
group core990 = [net990, db990, api990];
if (autostart(api990) == true) { enable(api990); }
for (member990 in core990) { if (status(member990) == RUNNING) {
    stop(member990);
} else {
    start(member990);
} }

process net991;
process db991 { depends_on: net991 };
process api991 { depends_on: net991, db991 };
group core991 = [net991, db991, api991];
if (autostart(api991) == false) { disable(api991); }
for (member991 in core991) { if (status(member991) == STOPPED) {
    stop(member991);
} else {
    start(member991);
} }

process net992;
process db992 { depends_on: net992 };
process api992 { depends_on: net992, db992 };
group core992 = [net992, db992, api992];
if (autostart(api992) == true) { start(api992); }
for (member992 in core992) { if (status(member992) == ERROR) {
    stop(member992);
} else {
    start(member992);
} }

process net993;
process db993 { depends_on: net993 };
process api993 { depends_on: net993, db993 };
group core993 = [net993, db993, api993];
if (autostart(api993) == false) { stop(api993); }
for (member993 in core993) { if (status(member993) == RUNNING) {
    stop(member993);
} else {
    start(member993);
} }

process net994;
process db994 { depends_on: net994 };
process api994 { depends_on: net994, db994 };
group core994 = [net994, db994, api994];
if (autostart(api994) == true) { enable(api994); }
for (member994 in core994) { if (status(member994) == STOPPED) {
    stop(member994);
} else {
    start(member994);
} }

process net995;
process db995 { depends_on: net995 };
process api995 { depends_on: net995, db995 };
group core995 = [net995, db995, api995];
if (autostart(api995) == false) { disable(api995); }
for (member995 in core995) { if (status(member995) == ERROR) {
    stop(member995);
} else {
    start(member995);
} }

process net996;
process db996 { depends_on: net996 };
process api996 { depends_on: net996, db996 };
group core996 = [net996, db996, api996];
if (autostart(api996) == true) { start(api996); }
for (member996 in core996) { if (status(member996) == RUNNING) {
    stop(member996);
} else {
    start(member996);
} }

process net997;
process db997 { depends_on: net997 };
process api997 { depends_on: net997, db997 };
group core997 = [net997, db997, api997];
if (autostart(api997) == false) { stop(api997); }
for (member997 in core997) { if (status(member997) == STOPPED) {
    stop(member997);
} else {
    start(member997);
} }

process net998;
process db998 { depends_on: net998 };
process api998 { depends_on: net998, db998 };
group core998 = [net998, db998, api998];
if (autostart(api998) == true) { enable(api998); }
for (member998 in core998) { if (status(member998) == ERROR) {
    stop(member998);
} else {
    start(member998);
} }

process net999;
process db999 { depends_on: net999 };
process api999 { depends_on: net999, db999 };
group core999 = [net999, db999, api999];
if (autostart(api999) == false) { disable(api999); }
for (member999 in core999) { if (status(member999) == RUNNING) {
    stop(member999);
} else {
    start(member999);
} }

