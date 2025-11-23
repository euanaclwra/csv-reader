unit uFrmReader;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.Grids;

type
  TfrmReader = class(TForm)
    lblTitulo: TLabel;
    odCSV: TOpenDialog;
    btnAbrirArquivo: TButton;
    StringGrid1: TStringGrid;
    btnOrdenar1: TButton;
    btnOrdenar2: TButton;
    procedure btnAbrirArquivoClick(Sender: TObject);
    procedure btnOrdenar1Click(Sender: TObject);
    procedure btnOrdenar2Click(Sender: TObject);
  private
    function GetCSVRows(FileName: String): TStringList;
    procedure FillStringGrid(Rows: TStringList);
    procedure DisplaySortButtons(Cols: TArray<String>);
    procedure SortGridByColumn(Grid: TStringGrid; ColIndex: Integer);
  end;

var
  frmReader: TfrmReader;

implementation

{$R *.dfm}

procedure TfrmReader.btnAbrirArquivoClick(Sender: TObject);
var
  Rows: TStringList;
begin
  // Se o usuário selecionou algum arquivo...
  if odCSV.Execute() then begin
    // Extrai as linhas do CSV
    Rows := GetCSVRows(odCSV.FileName);
    try
      // Preenche o TStringGrid
      FillStringGrid(Rows);
    finally
      Rows.Free;
    end;
  end;
end;

procedure TfrmReader.FillStringGrid(Rows: TStringList);
var
  Cols: TArray<String>;
  i, j: Integer;
begin
  // Verifica se o CSV tem alguma linha além do cabeçalho
  if Rows.Count > 1 then
  begin
    // Extrai os nomes das colunas
    Cols := Rows[0].Split([',']);
    // Habilita os botões de ordenação
    DisplaySortButtons(Cols);

    // Define o nº de linhas e colunas do TStringGrid
    StringGrid1.ColCount := Length(Cols);
    StringGrid1.RowCount := Rows.Count;

    // Percorre as colunas do cabeçalho pra preencher os nomes
    for i := 0 to (Length(Cols) - 1) do begin
      StringGrid1.Cells[i, 0] := Cols[i];
    end;

    // Percorre cada linha
    for j := 0 to (Rows.Count - 1) do begin
      // Separa as colunas
      Cols := Rows[j].Split([',']);

      // Percorre cada coluna da linha
      for i := 0 to High(Cols) do begin
        // Adiciona ao TStringGrid
        StringGrid1.Cells[i, j] := Cols[i];
      end;
    end;
  end else begin
    ShowMessage('O arquivo não possui conteúdo.');
    Exit;
  end;
end;

procedure TfrmReader.SortGridByColumn(Grid: TStringGrid; ColIndex: Integer);
var
  i, j, k: Integer;
  aux: String;
begin
  // Começa percorrendo uma linha
  for i := 1 to Grid.RowCount - 2 do begin
    // Ao mesmo tempo, percorre a linha seguinte
    for j := i + 1 to Grid.RowCount - 1 do
      // Se a primeira for maior do que a segunda...
      if Grid.Cells[ColIndex, i] > Grid.Cells[ColIndex, j] then
      begin
        // Percorre cada célula
        for k := 0 to Grid.ColCount - 1 do
        begin
          // Troca as duas linhas de lugar
          aux := Grid.Cells[k, i];
          Grid.Cells[k, i] := Grid.Cells[k, j];
          Grid.Cells[k, j] := aux;
        end;
      end;
  end;
end;

procedure TfrmReader.btnOrdenar1Click(Sender: TObject);
begin
  SortGridByColumn(StringGrid1, 0);
end;

procedure TfrmReader.btnOrdenar2Click(Sender: TObject);
begin
  SortGridByColumn(StringGrid1, 1);
end;

procedure TfrmReader.DisplaySortButtons(Cols: TArray<String>);
begin
  btnOrdenar1.Caption := 'Ordenar por ' + Cols[0];
  btnOrdenar2.Caption := 'Ordenar por ' + Cols[1];
  btnOrdenar1.Visible := True;
  btnOrdenar2.Visible := True;
end;

function TfrmReader.GetCSVRows(FileName: String): TStringList;
var
  Arquivo: TextFile;
  Linha: String;
begin
  // Cria um TStringList
  Result := TStringList.Create;
  // Aponta pro arquivo selecionado
  AssignFile(Arquivo, FileName);
  try
    // Abre o arquivo pra leitura
    Reset(Arquivo);

    // Loop pra percorrer cada linha do CSV
    while not EOF(Arquivo) do begin
      // Lê a linha e adiciona ao TStringList
      ReadLn(Arquivo, Linha);
      Result.Add(Linha);
    end;
  finally
    // Fecha o arquivo
    CloseFile(Arquivo);
  end;
end;

end.
