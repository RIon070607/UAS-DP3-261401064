Program soal5;
uses crt;
var
  KODEINPUT:INTEGER;
  HASILAKHIR,SETOR,TARIK:LONGINT;


begin
  repeat
    clrscr;
    textcolor(blue);
    writeln('================================================================');
    writeln('=====================  SIMULASI TRANSAKSI ======================');
    writeln('================================================================');
    writeln('= 1.CEK SALDO                                                  =');
    writeln('= 2.SETOR TUNAI                                                =');
    writeln('= 3.TARIK TUNAI                                                =');
    writeln('= 4.KELUAR                                                     =');
    WRITELN('================================================================');

    repeat
      writeln('masukkan KODE INPUT : ');
      readln(KODEINPUT);
      if (KODEINPUT <= 0) or (KODEINPUT > 4) then
      begin
        writeln('inputan tidak valid ,silahkan input ulang!!');
        readln;
      end;
    until (KODEINPUT > 0) and (totpesanan <= 4);


    HASILAKHIR:= 500000;
    case KODE INPUT of
      1: begin
           
           WRITELN('TOTAL SALDO: 'HASILAKHIR);

      2: begin
           WRITELN('MASUKKAN TOTAL SALDO YANG INGIN DISETOR: ');
           READLN(SETOR);

           HASILAKHIR:= HASILAKHIR + SETOR;

      3: begin
          WRITELN('MASUKKAN TOTAL SALDO YANG INGIN DISETOR: ');
           READLN(TARIK);

           HASILAKHIR:= HASILAKHIR - TARIK;
    end;

UNTIL (PILIHAN=4);
  WRITELN('TERIMA KASIH TELAH MENGGUNAKAN LAYANAN KAMI');
  END.


  










