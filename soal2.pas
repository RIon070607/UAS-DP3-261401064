Program soal2;
uses crt;

    var
    input:array[1..50 ]of longint;
    a,i:integer;
    total,min:longint;
    rata:real;
begin
    clrscr;
    repeat
    write('masukkan total setoran yang ingin dimasukkan : ');
    readln(a);
    if (a >50) or (a <0)then
        writeln('input ulang batas akhirnya!!!!,dari (1-100)');
    until (a <= 50) and (a >0);

    total := 0;

    for i := 1 to a do
    begin
        writeln(' ======  inputan ke -',i,'  =======');
        writeln;

        write('masukkan inputan ke -',i,': ');
        readln(input[i]);

        if (i=1) then
            begin
                min:= input[i]
            end
        else if (input[i]< min) then
            begin
            min:= input[i] ;
            end;

        total:= total + input[i];
    end;

        rata:= total / a;

    writeln('=== output hasil ===');
    writeln('total setoran yang ingin dimasukkan: ',a);
    writeln('total setoran: ',total);
    writeln('total rata rata: ',rata:0:2);
    writeln('nilai setoran terkecil yang masuk: ',min);


end.
































    