SELECT C.id
FROM Weather C
JOIN Weather P
ON DATEDIFF(C.recordDate,P.recordDate)=1
WHERE C.temperature >P.temperature 