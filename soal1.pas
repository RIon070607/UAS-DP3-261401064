Program soal1;
uses crt;

    var
    i,a:integer;



begin
    clrscr;
        repeat
        write('masukkan batas akhir nilai (1-100): ');
        readln(A);
        if (a >100) or (a <0)then
        writeln('input ulang batas akhirnya!!!!,dari (1-100)');
        until (a <100) and (a >0);
        

        for i := 1 to A do ;
        begin
            while (A <> 4) do
                begin
                    if a mod 4 =0 then
                    begin
                    
                    break
                    else
                        begin
                        writeln('angka: ',A);
                        continue;
                    end;
                    end;
                end;
        end;
        

    end.