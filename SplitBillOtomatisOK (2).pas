program SplitBillOtomatis;
uses crt;

const
  MaksPeserta = 30;
  MaksItem = 15;

type
  TItem = record
    nama: string[25];
    harga: LongInt;
  end;

  TPeserta = record
    nama: string[16];
    item: array[1..MaksItem] of TItem;
    jumlahItem: Integer;
    subtotal: LongInt;
    patungan, diskon, pajak, ongkirBagian: Real;
    totalAkhir: LongInt;
  end;

var
  orang: array[1..MaksPeserta] of TPeserta;
  bersama: array[1..MaksItem] of TItem;
  jumlahOrang, jumlahBersama, jenisDiskon, pilihan: Integer;
  totalPesanan, totalBersama, ongkir, grandTotal: LongInt;
  persenDiskon, persenPajak, totalDiskon: Real;
  namaPembayar: string[16];
  infoRekening: string[30];

procedure TungguEnter;
begin
  WriteLn;
  Write('Tekan Enter untuk kembali ke menu...');
  ReadLn;
end;

function BacaRange(pesan: string; bawah, atas: LongInt): LongInt;
var angka: LongInt;
begin
  repeat
    Write(pesan);
    ReadLn(angka);
    if (angka < bawah) or (angka > atas) then
      WriteLn('Input harus antara ', bawah, ' sampai ', atas, '.');
  until (angka >= bawah) and (angka <= atas);
  BacaRange := angka;
end;

function Kolom(teks: string; lebar: Integer; rataKanan: Boolean): string;
begin
  if Length(teks) > lebar then
    teks := Copy(teks, 1, lebar);
  while Length(teks) < lebar do
    if rataKanan then
      teks := ' ' + teks
    else
      teks := teks + ' ';
  Kolom := teks;
end;

function FormatRupiah(nilai: LongInt): string;
var
  teks, hasil: string;
  i, hitung: Integer;
begin
  Str(nilai, teks);
  hasil := '';
  hitung := 0;
  for i := Length(teks) downto 1 do
  begin
    if (hitung > 0) and (hitung mod 3 = 0) then
      hasil := '.' + hasil;
    hasil := teks[i] + hasil;
    Inc(hitung);
  end;
  FormatRupiah := hasil;
end;

procedure ResetData;
begin
  jumlahOrang := 0;
  jumlahBersama := 0;
  jenisDiskon := 0;
  totalPesanan := 0;
  totalBersama := 0;
  ongkir := 0;
  grandTotal := 0;
  persenDiskon := 0;
  persenPajak := 0;
  totalDiskon := 0;
  namaPembayar := '';
  infoRekening := '';
end;

procedure HitungUlangTotal;
var i, j: Integer;
begin
  totalBersama := 0;
  for j := 1 to jumlahBersama do
    totalBersama := totalBersama + bersama[j].harga;
  totalPesanan := totalBersama;
  for i := 1 to jumlahOrang do
  begin
    orang[i].subtotal := 0;
    for j := 1 to orang[i].jumlahItem do
      orang[i].subtotal := orang[i].subtotal + orang[i].item[j].harga;
    totalPesanan := totalPesanan + orang[i].subtotal;
  end;
end;

procedure InputPeserta;
var tambah, i, j, idx: Integer;
begin
  ClrScr;
  WriteLn('=== INPUT PESERTA & MENU PRIBADI ===');
  tambah := BacaRange('Tambah berapa peserta (0=batal)? ', 0, MaksPeserta - jumlahOrang);
  if tambah = 0 then
    Exit;
  for i := 1 to tambah do
  begin
    Inc(jumlahOrang);
    idx := jumlahOrang;
    WriteLn;
    WriteLn('--- Peserta ke-', idx, ' ---');
    repeat
      Write('Nama peserta (maks 16 huruf) : ');
      ReadLn(orang[idx].nama);
    until orang[idx].nama <> '';
    orang[idx].jumlahItem := BacaRange('Jumlah menu pribadi (0-15)   : ', 0, MaksItem);
    for j := 1 to orang[idx].jumlahItem do
    begin
      Write('  Nama menu ke-', j, '  : ');
      ReadLn(orang[idx].item[j].nama);
      orang[idx].item[j].harga := BacaRange('  Harga menu (Rp) : ', 0, 100000000);
    end;
  end;
  HitungUlangTotal;
  WriteLn('Data peserta berhasil disimpan.');
  TungguEnter;
end;

procedure InputPatungan;
var tambah, j: Integer;
begin
  ClrScr;
  WriteLn('=== INPUT MENU PATUNGAN BERSAMA ===');
  WriteLn('Tercatat: ', jumlahBersama, ' menu (Rp ', FormatRupiah(totalBersama), ')');
  tambah := BacaRange('Tambah berapa menu (0=batal)? ', 0, MaksItem - jumlahBersama);
  if tambah = 0 then
    Exit;
  for j := 1 to tambah do
  begin
    Inc(jumlahBersama);
    WriteLn('--- Menu Patungan ke-', jumlahBersama, ' ---');
    Write('Nama menu  : ');
    ReadLn(bersama[jumlahBersama].nama);
    bersama[jumlahBersama].harga := BacaRange('Harga (Rp) : ', 0, 100000000);
  end;
  HitungUlangTotal;
  WriteLn('Menu patungan berhasil disimpan.');
  TungguEnter;
end;

procedure KelolaPeserta;
var i, nomor: Integer;
begin
  ClrScr;
  WriteLn('=== DAFTAR & HAPUS PESERTA ===');
  if jumlahOrang = 0 then
  begin
    WriteLn('Belum ada data peserta.');
    TungguEnter;
    Exit;
  end;
  for i := 1 to jumlahOrang do
    WriteLn(i:2, '. ', Kolom(orang[i].nama, 16, False), ' | Item: ',
            orang[i].jumlahItem:2, ' | Subtotal: Rp ', FormatRupiah(orang[i].subtotal));
  WriteLn;
  nomor := BacaRange('Nomor peserta yang dihapus (0=kembali): ', 0, jumlahOrang);
  if nomor > 0 then
  begin
    for i := nomor to jumlahOrang - 1 do
      orang[i] := orang[i + 1];
    Dec(jumlahOrang);
    HitungUlangTotal;
    WriteLn('Peserta berhasil dihapus.');
    TungguEnter;
  end;
end;

procedure AturBiaya;
begin
  ClrScr;
  HitungUlangTotal;
  WriteLn('=== ATUR DISKON, PAJAK, ONGKIR & PEMBAYAR ===');
  WriteLn('Total pesanan saat ini: Rp ', FormatRupiah(totalPesanan));
  jenisDiskon := BacaRange('Diskon (0=Tanpa, 1=Persen, 2=Nominal Rp): ', 0, 2);
  persenDiskon := 0;
  totalDiskon := 0;
  if jenisDiskon = 1 then
    repeat
      Write('Persentase diskon (0-100%): ');
      ReadLn(persenDiskon);
    until (persenDiskon >= 0) and (persenDiskon <= 100)
  else if jenisDiskon = 2 then
    totalDiskon := BacaRange('Nominal diskon (Rp): ', 0, totalPesanan);
  repeat
    Write('Pajak / PPN setelah diskon (0-100%): ');
    ReadLn(persenPajak);
  until (persenPajak >= 0) and (persenPajak <= 100);
  ongkir := BacaRange('Total ongkir / biaya layanan (Rp)  : ', 0, 100000000);
  Write('Nama pembayar utama (Enter jika tidak ada): ');
  ReadLn(namaPembayar);
  if namaPembayar <> '' then
  begin
    Write('Info Rekening / E-Wallet                  : ');
    ReadLn(infoRekening);
  end;
  WriteLn('Pengaturan biaya berhasil disimpan.');
  TungguEnter;
end;

procedure HitungDanUrutkan;
var
  i, j: Integer;
  dasar, setelahDiskon, rasioDiskon: Real;
  temp: TPeserta;
begin
  HitungUlangTotal;
  if jenisDiskon = 0 then
    totalDiskon := 0
  else if jenisDiskon = 1 then
    totalDiskon := totalPesanan * (persenDiskon / 100)
  else if totalDiskon > totalPesanan then
    totalDiskon := totalPesanan;
  if totalPesanan > 0 then
    rasioDiskon := totalDiskon / totalPesanan
  else
    rasioDiskon := 0;
  grandTotal := 0;
  for i := 1 to jumlahOrang do
    with orang[i] do
    begin
      patungan := totalBersama / jumlahOrang;
      dasar := subtotal + patungan;
      diskon := dasar * rasioDiskon;
      setelahDiskon := dasar - diskon;
      pajak := setelahDiskon * (persenPajak / 100);
      ongkirBagian := ongkir / jumlahOrang;
      totalAkhir := Round(setelahDiskon + pajak + ongkirBagian);
      grandTotal := grandTotal + totalAkhir;
    end;
  { Bubble Sort dari tagihan terbesar ke terkecil }
  for i := 1 to jumlahOrang - 1 do
    for j := 1 to jumlahOrang - i do
      if orang[j].totalAkhir < orang[j + 1].totalAkhir then
      begin
        temp := orang[j];
        orang[j] := orang[j + 1];
        orang[j + 1] := temp;
      end;
end;

procedure TampilkanStruk;
var i: Integer;
begin
  ClrScr;
  if jumlahOrang = 0 then
  begin
    WriteLn('Tambahkan minimal 1 peserta terlebih dahulu.');
    TungguEnter;
    Exit;
  end;
  HitungDanUrutkan;
  WriteLn('===============================================================================');
  WriteLn('                           STRUK SPLIT BILL OTOMATIS');
  WriteLn('===============================================================================');
  WriteLn(Kolom('Nama', 16, False), ' ', Kolom('Pribadi', 10, True), ' ',
          Kolom('Patungan', 9, True), ' ', Kolom('Diskon', 9, True), ' ',
          Kolom('Pajak', 9, True), ' ', Kolom('Ongkir', 9, True), ' ',
          Kolom('Total Bayar', 11, True));
  WriteLn('-------------------------------------------------------------------------------');
  for i := 1 to jumlahOrang do
    with orang[i] do
      WriteLn(Kolom(nama, 16, False), ' ', Kolom(FormatRupiah(subtotal), 10, True), ' ',
              Kolom(FormatRupiah(Round(patungan)), 9, True), ' ',
              Kolom(FormatRupiah(Round(diskon)), 9, True), ' ',
              Kolom(FormatRupiah(Round(pajak)), 9, True), ' ',
              Kolom(FormatRupiah(Round(ongkirBagian)), 9, True), ' ',
              Kolom(FormatRupiah(totalAkhir), 11, True));
  WriteLn('===============================================================================');
  WriteLn('GRAND TOTAL : Rp ', FormatRupiah(grandTotal), ' | Rata-rata: Rp ',
          FormatRupiah(Round(grandTotal / jumlahOrang)));
  WriteLn('Tertinggi   : ', orang[1].nama, ' (Rp ', FormatRupiah(orang[1].totalAkhir),
          ') | Terendah: ', orang[jumlahOrang].nama, ' (Rp ',
          FormatRupiah(orang[jumlahOrang].totalAkhir), ')');
  if namaPembayar <> '' then
    WriteLn('Transfer ke : ', namaPembayar, ' [', infoRekening, ']');
  TungguEnter;
end;

procedure SimpanStrukKeFile;
var
  f: Text;
  namaFile: string;
  i: Integer;
begin
  ClrScr;
  if jumlahOrang = 0 then
  begin
    WriteLn('Belum ada data untuk disimpan.');
    TungguEnter;
    Exit;
  end;
  HitungDanUrutkan;
  Write('Nama file struk (Enter = struk_splitbill.txt): ');
  ReadLn(namaFile);
  if namaFile = '' then
    namaFile := 'struk_splitbill.txt'
  else if Pos('.', namaFile) = 0 then
    namaFile := namaFile + '.txt';
  Assign(f, namaFile);
  Rewrite(f);
  WriteLn(f, '=== STRUK SPLIT BILL OTOMATIS ===');
  WriteLn(f, 'Pesanan: Rp ', FormatRupiah(totalPesanan), ' | Diskon: Rp ',
          FormatRupiah(Round(totalDiskon)), ' | Pajak: ', persenPajak:0:1,
          '% | Ongkir: Rp ', FormatRupiah(ongkir));
  WriteLn(f, '-----------------------------------------');
  for i := 1 to jumlahOrang do
    WriteLn(f, i:2, '. ', Kolom(orang[i].nama, 16, False), ' : Rp ',
            Kolom(FormatRupiah(orang[i].totalAkhir), 11, True));
  WriteLn(f, '-----------------------------------------');
  WriteLn(f, 'GRAND TOTAL : Rp ', FormatRupiah(grandTotal));
  if namaPembayar <> '' then
    WriteLn(f, 'Transfer ke : ', namaPembayar, ' [', infoRekening, ']');
  Close(f);
  WriteLn('Struk tersimpan di file: ', namaFile);
  TungguEnter;
end;

begin
  ResetData;
  repeat
    ClrScr;
    WriteLn('==============================================');
    WriteLn('         SPLIT BILL OTOMATIS (PASCAL)');
    WriteLn('==============================================');
    WriteLn('Peserta: ', jumlahOrang, ' | Patungan: ', jumlahBersama,
            ' item | Subtotal: Rp ', FormatRupiah(totalPesanan));
    WriteLn('----------------------------------------------');
    WriteLn('1. Input Peserta & Menu Pribadi');
    WriteLn('2. Input Menu Patungan Bersama');
    WriteLn('3. Daftar & Hapus Peserta');
    WriteLn('4. Atur Diskon, Pajak, Ongkir & Pembayar');
    WriteLn('5. Hitung & Tampilkan Struk Lengkap');
    WriteLn('6. Simpan Struk ke File (.txt)');
    WriteLn('7. Reset Transaksi Baru');
    WriteLn('0. Keluar');
    WriteLn('----------------------------------------------');
    pilihan := BacaRange('Pilih menu (0-7): ', 0, 7);
    case pilihan of
      1: InputPeserta;
      2: InputPatungan;
      3: KelolaPeserta;
      4: AturBiaya;
      5: TampilkanStruk;
      6: SimpanStrukKeFile;
      7:
        begin
          ResetData;
          WriteLn('Data berhasil direset.');
          TungguEnter;
        end;
    end;
  until pilihan = 0;
  WriteLn('Terima kasih telah menggunakan Split Bill Otomatis.');
end.
