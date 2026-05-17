WITH t0 AS

(SELECT   ff.SMALLSYMBOLNAME AS symbol, pv.DSCODE, ff.INSCODE, REPLACE(REPLACE(pv.MDATE,'-',''), ' 00:00:00','')  AS MDATE, pv.P_ADJCLOSE ,
--dd.j_key AS MDATE,  
 LAG(
          MDATE,
          30)
        OVER(
          PARTITION BY DSCODE
          ORDER BY MDATE)
          date_1m,
        LAG(
          P_ADJCLOSE,
          30)
        OVER(
          PARTITION BY DSCODE
          ORDER BY MDATE)
          pr_1m,
        LAG(
          MDATE,
          90)
        OVER(
          PARTITION BY DSCODE
          ORDER BY MDATE)
          date_3m,
        LAG(
          P_ADJCLOSE,
          90)
        OVER(
          PARTITION BY DSCODE
          ORDER BY MDATE)
          pr_3m,
        LAG(
          MDATE,
          180)
        OVER(
          PARTITION BY DSCODE
          ORDER BY MDATE)
          date_6m,
        LAG(
          P_ADJCLOSE,
          180)
        OVER(
          PARTITION BY DSCODE
          ORDER BY MDATE)
          pr_6m,
        LAG(
          MDATE,
          360)
        OVER(
          PARTITION BY DSCODE
          ORDER BY MDATE)
          date_12m,
        LAG(
          P_ADJCLOSE,
          360)
        OVER(
          PARTITION BY DSCODE
          ORDER BY MDATE)
          pr_12m

FROM BI.fundtransaction_ETF_pricevolum  pv LEFT JOIN  BI.FUNDSkd ff ON  pv.DSCODE = ff.REGNO
--LEFT JOIN BI.dimdateks dd ON pv.MDATE=dd.g_yyyymmdd2  
WHERE ff.FUNDTYPEID=N'کالایی' 

)


SELECT SYMBOL, DSCODE, MDATE, inscode,  P_ADJCLOSE, 
   REPLACE(REPLACE(date_1m,'-',''), ' 00:00:00','')  AS date_1m,
   pr_1m,
   REPLACE(REPLACE(date_3m,'-',''), ' 00:00:00','')  AS  date_3m,
   pr_3m,
   REPLACE(REPLACE(date_6m,'-',''), ' 00:00:00','')  AS  date_6m,
   pr_6m,
   REPLACE(REPLACE(date_12m,'-',''), ' 00:00:00','')  AS date_12m,
   pr_12m,
   ((P_ADJCLOSE - pr_1m) / pr_1m) AS return_1m,
   ((P_ADJCLOSE - pr_3m) / pr_3m) AS return_3m,
   ((P_ADJCLOSE - pr_6m) / pr_6m) AS return_6m,
   ((P_ADJCLOSE - pr_12m) / pr_12m) AS return_12m
  FROM
   t0
   where DSCODE=11509
   ORDER BY mdate DESC
GO


