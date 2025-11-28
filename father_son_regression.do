reg l90w lfavgw i90age i90age2 fage fage2
test (i90age=0) (i90age2=0) (fage=0) (fage2=0)
test i90age i90age2 fage fage2	
// display Ftail(10, 412, 3.54)
scalar df_unrest = e(df_r)
scalar ssru = e(rss)
scalar list ssru df_unrest	
reg l90w lfavgw
scalar ssrr = e(rss)
scalar df_rest=e(df_r)
scalar list ssru df_rest
scalar q = df_rest - df_unrest
scalar list q
scalar fstat = ((ssrr-ssru)/q)/(ssru/(df_unrest))
scalar list fstat
scalar crit_value = invFtail(q, df_unrest, .05)
scalar list fstat crit_value
reg l90w lfavgw lfp i90age i90age2 fage fage2
reg l90w  lfavgw  i90age i90age2 fage fage2
reg l90rw lfavgrw i90age i90age2 fage fage2
sureg (l90w lfavgw i90age i90age2 fage fage2) ///
(l90rw lfavgrw i90age i90age2 fage fage2), corr small
test ([l90w]_b[lfavgw] = [l90rw]_b[lfavgrw])
test ([l90w]_b[lfavgw] = [l90rw]_b[lfavgrw])
corr l70w l71w
eivreg l90w l70w i90age i90age2 fage fage2, r(l70w .805)
