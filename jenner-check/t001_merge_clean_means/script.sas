/* LIBNAME from the original, pointed at a scratch folder */
LIBNAME TOTO ".";
/* sample rows of the Excel sheets, replacing the PROC IMPORT steps */
data toto.auto_mpg_1;
 infile datalines dsd truncover;
 input Identifiant mpg cylindres deplacement puissance;
 datalines;
359,22.4,6,231,110
361,20.2,6,200,88
362,17.6,6,225,85
381,25,6,181,110
382,38,6,262,85
384,22,6,232,112
210,16.5,6,168,120
274,17,6,163,125
276,16.2,6,163,133
356,30.7,6,.,76
123,20,6,156,122
209,19,6,156,108
240,22,6,146,97
331,32.7,6,168,132
357,25.4,6,168,116
358,24.2,6,146,120
1,18,8,307,130
2,15,8,350,165
3,18,8,318,150
4,16,8,304,150
5,17,8,302,140
6,15,8,429,198
7,14,8,454,220
8,14,8,440,215
9,14,8,455,225
10,15,8,390,190
11,15,8,383,170
12,14,8,340,.
13,15,8,400,150
14,14,8,455,225
26,10,8,360,215
27,10,8,307,200
28,11,8,318,210
29,9,8,304,193
38,14,8,350,165
39,14,8,400,175
40,14,8,351,153
41,14,8,318,150
42,12,8,383,180
43,13,8,400,170
;
run;

data toto.auto_mpg_2;
 infile datalines dsd truncover;
 input Identifiant poids acceleration annee_du_modele origine :$6. nom_de_la_voiture :$40.;
 datalines;
359,3415,15.8,1981,USA,buick century
361,3060,17.1,1981,USA,ford granada gl
362,3465,16.6,1981,USA,chrysler lebaron salon
381,.,16.4,1982,USA,buick century limited
382,3015,17,1982,USA,oldsmobile cutlass ciera (diesel)
384,2835,14.7,1982,USA,ford granada l
210,3820,16.7,1976,Europe,mercedes-benz 280s
274,3140,13.6,1978,Europe,volvo 264gl
276,3410,.,1978,Europe,peugeot 604sl
356,3160,19.6,1981,Europe,volvo diesel
123,2807,13.5,1973,Asie,toyota mark ii
209,2930,15.5,1976,Asie,toyota mark ii
240,2815,.,1977,Asie,datsun 810
331,2910,11.4,1980,Asie,datsun 280-zx
357,2900,12.6,1981,Asie,toyota cressida
358,2930,13.8,1981,Asie,datsun 810 maxima
1,3504,12,1970,USA,chevrolet chevelle malibu
2,3693,11.5,1970,USA,buick skylark 320
3,3436,11,1970,USA,plymouth satellite
4,3433,12,1970,USA,amc rebel sst
5,3449,10.5,1970,USA,ford torino
6,4341,10,1970,USA,ford galaxie 500
7,4354,9,1970,USA,chevrolet impala
8,4312,8.5,1970,USA,plymouth fury iii
9,4425,10,1970,USA,pontiac catalina
10,3850,8.5,1970,USA,amc ambassador dpl
11,3563,10,1970,USA,dodge challenger se
12,3609,8,1970,USA,plymouth 'cuda 340
13,3761,9.5,1970,USA,chevrolet monte carlo
14,3086,10,1970,USA,buick estate wagon (sw)
26,4615,14,1970,USA,ford f250
27,4376,15,1970,USA,chevy c20
28,4382,13.5,1970,USA,dodge d200
29,4732,18.5,1970,USA,hi 1200d
38,4209,12,1971,USA,chevrolet impala
39,4464,11.5,1971,USA,pontiac catalina brougham
40,4154,13.5,1971,USA,ford galaxie 500
41,4096,13,1971,USA,plymouth fury iii
42,4955,11.5,1971,USA,dodge monaco (sw)
43,4746,.,1971,USA,ford country squire (sw)
;
run;

data toto.auto_mpg_3;
 infile datalines dsd truncover;
 input Identifiant mpg cylindres deplacement puissance poids acceleration annee_du_modele origine :$6. nom_de_la_voiture :$40.;
 datalines;
71,19,3,70,97,2330,13.5,1972,Asie,mazda rx2 coupe
111,18,3,70,90,2124,13.5,1973,Asie,maxda rx3
242,21.5,3,80,110,2720,13.5,1977,Asie,mazda rx-4
332,23.7,3,70,100,2420,12.5,1980,Asie,mazda rx-7 gs
31,28,4,140,90,2264,15.5,1971,USA,chevrolet vega 2300
46,22,4,140,72,2408,19,1971,USA,chevrolet vega (sw)
49,23,4,122,86,2220,14,1971,USA,mercury capri 2000
56,26,4,91,70,1955,20.5,1971,USA,plymouth cricket
58,25,4,97.5,80,2126,17,1972,USA,dodge colt hardtop
60,20,4,140,90,2408,19.5,1972,USA,chevrolet vega
61,21,4,122,86,2226,16.5,1972,USA,ford pinto runabout
80,22,4,122,.,2395,16,1972,USA,ford pinto (sw)
83,28,4,98,80,2164,15,1972,USA,dodge colt (sw)
109,21,4,140,72,2401,19.5,1973,USA,chevrolet vega
112,19,4,122,85,2310,18.5,1973,USA,ford pinto
129,26,4,122,80,2451,16.5,1974,USA,ford pinto
131,25,4,140,75,2542,17,1974,USA,chevrolet vega
145,28,4,90,75,2125,14.5,1974,USA,dodge colt
167,23,4,140,83,2639,17,1975,USA,ford pinto
169,23,4,140,78,2592,18.5,1975,USA,pontiac astro
183,25,4,140,92,2572,14.9,1976,USA,capri ii
184,26,4,98,79,2255,17.7,1976,USA,dodge colt
194,29,4,85,52,2035,22.2,1976,USA,chevrolet chevette
195,24.5,4,98,60,2164,22.1,1976,USA,chevrolet woody
205,26.5,4,140,72,2565,13.6,1976,USA,ford pinto
216,30,4,111,80,2155,14.8,1977,USA,buick opel isuzu deluxe
218,25.5,4,122,96,2300,15.5,1977,USA,plymouth arrow gs
233,24.5,4,151,88,2740,16,1977,USA,pontiac sunbird coupe
235,25.5,4,140,89,2755,15.8,1977,USA,ford mustang ii 2+2
236,30.5,4,98,63,2051,17,1977,USA,chevrolet chevette
237,33.5,4,98,83,2075,15.9,1977,USA,dodge colt m/m
244,36.1,4,98,66,1800,14.4,1978,USA,ford fiesta
254,25.1,4,140,88,2720,15.4,1978,USA,ford fairmont (man)
265,30,4,98,68,2155,16.5,1978,USA,chevrolet chevette
268,30.9,4,105,75,2230,14.5,1978,USA,dodge omni
270,23.2,4,.,105,2745,16.7,1978,USA,plymouth sapporo
271,23.8,4,151,85,2855,17.6,1978,USA,oldsmobile starfire sx
281,22.3,4,140,88,2890,17.3,1979,USA,ford fairmont 4
294,35.7,4,98,80,1915,14.4,1979,USA,dodge colt hatchback custom
295,27.4,4,121,80,2670,15,1979,USA,amc spirit dl
;
run;

data toto.auto_mpg_a_predire;
 infile datalines dsd truncover;
 input Identifiant mpg cylindres deplacement puissance poids acceleration annee_du_modele origine :$6. nom_de_la_voiture :$40.;
 datalines;
160,.,6,250,105,3897,18.5,75,USA,chevroelt chevelle malibu
161,.,6,258,110,3730,19,75,USA,amc matador
50,.,4,116,90,2123,14,71,Europe,opel 1900
51,.,4,79,70,2074,19.5,71,Europe,peugeot 304
293,.,4,86,65,1975,15.2,79,Asie,maxda glc deluxe
302,.,4,85,65,2020,19.2,79,Asie,datsun 210
;
run;

/*concatenation entre auto-mpg-1 et auto-mpg-2 */
proc sort data=TOTO.auto_mpg_1;
by Identifiant;
run;

proc sort data=TOTO.auto_mpg_2;
by Identifiant;
run;

data TOTO.Auto_mpg_1_2;
merge TOTO.auto_mpg_1 TOTO.auto_mpg_2;
by Identifiant;
 run;

/*concatenation entre auto-mpg-1-2 et auto-mpg-3 */
data TOTO.auto_mpg;
set TOTO.Auto_mpg_1_2 TOTO.auto_mpg_3;
run;
/* l'ajout d'une nouvelle variable qui calcule l'age de chaque voiture */ 
data TOTO.auto_mpg;
set TOTO.auto_mpg;
age=1983-annee_du_modele;
drop annee_du_modele;
run;

/* on determine les statistique discriptive du jeu de donnees */
proc means data=TOTO.auto_mpg N NMISS MIN MAX RANGE MEAN MEDIAN STD;
var Poids puissance acceleration age mpg ;
run;
/* on voit ici qui y'a trop de valeurs manquantes */

/* on determine les statistique discriptive du jeu de donnees pour chaque origine */
proc means data=TOTO.auto_mpg N NMISS MIN MAX RANGE MEAN MEDIAN STD;
var Poids puissance acceleration age;
class origine;
run; 
/* on observe que y'a des valeurs manquantes pour chaque origine */


/* creer le fichier TOTO.auto_mpg_clean qui contient le modele sans valeurs manquantes*/

data TOTO.auto_mpg_clean;
set TOTO.auto_mpg;
/* pour USA*/
if acceleration=. and origine='USA' then acceleration=15;
if puissance=. and origine='USA' then puissance=105;
if Poids=. and origine='USA' then Poids=3372.50;
/* pour EUROPE*/
if acceleration=. and origine='Europe' then acceleration=15;
/* pour ASIE*/
if acceleration=. and origine='Asie' then acceleration=16.40;
run;
/******verifier s'il ya encore des valeur manquantes */
/*******************************/
proc means data=TOTO.auto_mpg_clean N NMISS MIN MAX RANGE MEAN MEDIAN STD;
var Poids puissance acceleration age mpg ;
class origine;
run; 
/*****************************************************/
/*fichier 2 ajout des variables usa et europe et asie*/
data TOTO.auto_mpg_clean2;
set TOTO.auto_mpg_clean;
if origine='USA' then USA=1;
else USA=0;
if origine='Europe' then EUROPE=1;
else EUROPE=0;
if origine='Asie' then Asie=1;
else Asie=0;
run;
proc print data=TOTO.auto_mpg_clean2;
run;
proc means data=TOTO.auto_mpg_clean2 N NMISS MIN MAX RANGE MEAN MEDIAN STD;
var Poids puissance acceleration age mpg ;
class origine;
run; 
