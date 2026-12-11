WITH STUDENT_GRADES AS (
SELECT *
FROM PD2022_WK01 S
    INNER JOIN PD2022_WK03 G
    ON S."id" = G."Student ID"
)
SELECT "pupil first name"||' '||"pupil last name" AS "Student Name"
    ,"gender"
    ,"Date of Birth"
    ,"Subject"
    ,"score"
    ,AVG("score") AS "Average Grade"
FROM STUDENT_GRADES SG
UNPIVOT("score" FOR "Subject" IN ("Maths"
    ,"English"
    ,"Spanish"
    ,"Science"
    ,"Art"
    ,"History"
    ,"Geography"));
GROUP BY "Gender", "Student ID";

SELECT *
FROM PD2022_WK03
UNPIVOT("score" FOR "Subject" IN ("Maths"
    ,"English"
    ,"Spanish"
    ,"Science"
    ,"Art"
    ,"History"
    ,"Geography"))   ;

    SELECT *
FROM PD2022_WK03 ;

SELECT *
FROM PD2022_WK01 S
    LEFT JOIN PD2022_WK03 G
    ON S."id" = G."Student ID";
