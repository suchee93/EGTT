data employees;
    input Name $ Salary;
    datalines;
John 50000
Mary 65000
David 72000
EGTT 80000
;
run;

proc print data=employees;
run;