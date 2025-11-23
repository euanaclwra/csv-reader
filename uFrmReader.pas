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
    procedure btnAbrirArquivoClick(Sender: TObject);
  private
    function GetLinhasCSV(NomeArquivo: String): TStringList;
    procedure PreencheStringGrid(Registros: TStringList);
  public
    { Public declarations }
  end;

var
  frmReader: TfrmReader;

implementation

{$R *.dfm}

procedure TfrmReader.btnAbrirArquivoClick(Sender: TObject);
var
  Registros: TStringList;
begin
  // Se o usuário selecionou algum arquivo...
  if odCSV.Execute() then begin
    // Extrai as linhas do CSV
    Registros := GetLinhasCSV(odCSV.FileName);
    try
      // Preenche o TStringGrid
      PreencheStringGrid(Registros);
    finally
      Registros.Free;
    end;
  end;
end;

procedure TfrmReader.PreencheStringGrid(Registros: TStringList);
var
  Colunas: TArray<String>;
  i, j: Integer;
begin
  // Verifica se o CSV tem alguma linha além do cabeçalho
  if Registros.Count > 1 then
  begin
    // Extrai os nomes das colunas
    Colunas := Registros[0].Split([',']);

    // Define o nº de linhas e colunas do TStringGrid
    StringGrid1.ColCount := Length(Colunas);
    StringGrid1.RowCount := Registros.Count;

    // Percorre as colunas do cabeçalho pra preencher os nomes
    for i := 0 to (Length(Colunas) - 1) do begin
      StringGrid1.Cells[i, 0] := Colunas[i];
    end;

    // Percorre cada linha
    for j := 0 to (Registros.Count - 1) do begin
      // Separa as colunas
      Colunas := Registros[j].Split([',']);

      // Percorre cada coluna da linha
      for i := 0 to High(Colunas) do begin
        // Adiciona ao TStringGrid
        StringGrid1.Cells[i, j] := Colunas[i];
      end;
    end;
  end else begin
    ShowMessage('O arquivo não possui conteúdo.');
    Exit;
  end;
end;

function TfrmReader.GetLinhasCSV(NomeArquivo: String): TStringList;
var
  Arquivo: TextFile;
  Linha: String;
begin
  // Cria um TStringList
  Result := TStringList.Create;
  // Aponta pro arquivo selecionado
  AssignFile(Arquivo, NomeArquivo);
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
