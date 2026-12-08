Program soal4;
uses crt;


type
    Tnasabah= record
        nama:string;
        no:string;
        awal:longint;
        setoran:longint;
        saldoakhir:longint;
    end;



var
N:array [1..30] of tnasabah;
a,i: integer;


begin
    clrscr;
        writeln('input total nasabah: ');
        readln(a);

        for i := 1 to a do 
        begin
            with n[i] do
            begin
                write('masukkan nama: ');
                readln(nama);

                write('masukkan no rekening: ');
                readln(no);

                write('masukkan saldo awal: ');
                readln(awal);

                write('masukkan setoran: ');
                readln(setoran);
                saldoakhir:= awal+setoran;
            end;

            
        end;

    writeln('output');
    for i := 1 to a do 
        begin
            with n[i] do
            begin
                write(' nama: ',nama);
               

                write(' no rekening: ',no);
                

                write('masukkan saldo awal: ',awal);
                

                write('masukkan setoran: ',setoran);
                

                write('akhir : ',saldoakhir);
            end;
        end;

    end.