options obs=100; /* cap input rows for the captured run */

/* Small mock stand-in for the Excel sheet read by PROC IMPORT in the original script */
data work.methionine;
  length Cow_ID 8 Calf_ID 8 year 8 past_16_17 $8 trt $8 sex $1;
  format birth_date date9.;
  do year = 2020 to 2022;
    do cow_id = 1 to 8;
      calf_id = 8000 + (year-2020)*10 + cow_id;
      trt = ifc(mod(cow_id,2)=0, 'MET', 'CON');
      past_16_17 = ifc(cow_id<=4, 'Hay2', 'Hay 1');
      sex = ifc(mod(cow_id,3)=0, 'H', ifc(mod(cow_id,3)=1, 'B', 'S'));
      birth_date = mdy(2,20,year) + cow_id*3;
      if cow_id = 7 then birth_date = .;
      Calf_Wean_Wt = 480 + cow_id*4 + (year-2020)*6;
      if cow_id = 5 then Calf_Wean_Wt = .;
      Dec_BCS = 5 + mod(cow_id,3)*0.5;
      PreCalf_BCS = Dec_BCS - 0.3;
      PreBreed_BCS = Dec_BCS - 0.2;
      BCS = Dec_BCS - 0.1;
      output;
    end;
  end;
run;
