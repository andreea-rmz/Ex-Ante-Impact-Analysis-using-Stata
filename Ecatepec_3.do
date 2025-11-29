

#delimit ;

gen ic_sbv2=ic_sbv;
gen ic_cv2=ic_cv;

replace ic_sbv2=0 if ic_sbv==1 & ent==15;
replace ic_cv2=0 if ic_cv==1 & ent==15;

****************************
*Índice de Privación Social después de intervención
*******ic_segsoc*********************;

egen i_privacion2=rsum(ic_rezedu ic_asalud ic_segsoc ic_cv2 ic_sbv2 ic_ali);
replace i_privacion2=. if ic_rezedu==. | ic_asalud==. | ic_segsoc==. | 
ic_cv2==. | ic_sbv2==. | ic_ali==.;

*label var i_privacion2 "Índice de Privación Social 2";

***************************
*Pobreza después de intervención
***************************;

*Pobreza;
gen pobreza2=1 if plp==1 & (i_privacion2>=1 & i_privacion2!=.);
replace pobreza2=0 if (plp==0 | i_privacion2==0) & (plp!=. & i_privacion2!=.);
*label var pobreza2 "Pobreza2";
*label define pobreza2 0 "No pobre" 
                     1 "Pobre";
*label value pobreza2 pobreza2;

*Pobreza extrema;
gen pobreza_e2=1 if plp_e==1 & (i_privacion2>=3 & i_privacion2!=.);
replace pobreza_e2=0 if (plp_e==0 | i_privacion2<3) & (plp_e!=. & i_privacion2!=.);
*label var pobreza_e2 "Pobreza extrema2";
*label define pobreza_e2 0 "No pobre extremo" 
                      1 "Pobre extremo";
*label value pobreza_e2 pobreza_e2;

*Pobreza moderada;
gen pobreza_m2=1 if pobreza2==1 & pobreza_e2==0;
replace pobreza_m2=0 if pobreza2==0 | (pobreza2==1 & pobreza_e2==1);
*label var pobreza_m2 "Pobreza moderada";
*label define pobreza_m2 0 "No pobre moderado" 
                      1 "Pobre moderado";
*label value pobreza_m2 pobreza_m2;

*******************************
*Población vulnerable
*******************************;

*Vulnerables por carencias;
gen vul_car2=cond(plp==0 & (i_privacion2>=1 & i_privacion2!=.),1,0);
replace vul_car2=. if pobreza2==.;
*label var vul_car2 "Población vulnerable por carencias";
*label define vul2 0 "No vulnerable" 
                     1 "Vulnerable";
*label value vul_car2 vul2;

*Vulnerables por ingresos;
gen vul_ing2=cond(plp==1 & i_privacion2==0,1,0);
replace vul_ing2=. if pobreza2==.;
*label var vul_ing2 "Población vulnerable por ingresos";
*label value vul_ing2 vul2;

****************************************************
*Población no pobre y no vulnerable
****************************************************;

gen no_pobv2=cond(plp==0 & i_privacion2==0,1,0);
replace no_pobv2=. if pobreza==.;
*label var no_pobv2 "Población no pobre y no vulnerable";
*label define no_pobv2 0 "Pobre o vulnerable" 
					1 "No pobre y no vulnerable";
*label value no_pobv2 no_pobv2;

***********************************
*Población con carencias sociales 
***********************************;

gen carencias2=cond(i_privacion2>=1 & i_privacion2!=.,1,0);
replace carencias2=. if pobreza2==.;
*label var carencias2 "Población con al menos una carencia";
*label define carencias2  0 "Población sin carencias" 
						1 "Población con carencias";
*label value carencias2 carencias2;

gen carencias2_3=cond(i_privacion2>=3 & i_privacion2!=.,1,0);
replace carencias2_3=. if pobreza2==.;
*label var carencias2_3 "Población con tres o más carencias";
*label define carencias2_3 0 "Población con menos de tres carencias" 
						1 "Población con tres o más carencias";
*label value carencias2_3 carencias2_3;


#delimit ;

tabstat pobreza2 pobreza_m2 pobreza_e2 vul_car2 vul_ing2 no_pobv2 carencias2 carencias2_3 ic_rezedu ic_asalud ic_segsoc ic_cv2 ic_sbv2 ic_ali plp_e plp [w=factor] if pobreza2!=. & ent==15, stats(mean sum) format(%15.6gc) c(s);

tabstat pobreza pobreza_m pobreza_e vul_car vul_ing no_pobv carencias carencias3 ic_rezedu ic_asalud ic_segsoc ic_cv ic_sbv ic_ali plp_e plp [w=factor] if pobreza!=. & ent==15, stats(mean sum) format(%15.6gc) c(s);

