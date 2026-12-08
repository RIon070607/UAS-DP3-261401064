Program soal3;
uses crt;


    function hitungBunga(VAR BUNGA:LONGINT;saldo:longint):longint;
    begin
      if (saldo >= 1000000) then
        begin
          BUNGA:= saldo * 0.05;
          hitungBunga:= saldo + BUNGA;
        END;

    end;


    procedure tampilsaldoakhir(nama:string;saldo,bunga,TOTALAKHIR:longint);
    begin
      writeln('====  hasil akhir   ===');
      writeln('nama: ',NAMA);
      writeln('saldo inputan (sebelum kenak bunga): ',SALDO);
      writeln('total bunga yang didapat: ',BUNGA);
      writeln('saldo setelah kenak bunga: ',TOTALAKHIR);
    end;

    var
    NAMA:STRING;
    SALDO:LONGINT;
    BUNGA,TOTALAKHIR:LONGINT;


begin
    clrscr;
      BUNGA:=0;
      TOTALAKHIR:=0;
      write('masukkan nama: ');
      readln(nama);

      write('masukkan total saldo: ');
      readln(saldo);

      HITUNGBUNGA(SALDO,BUNGA);
      TOTALAKHIR:= TAMPILSALDOAKHIR(NAMA,SALDO,BUNGA,TOTALAKHIR);

    end.