unit Model.Pais;

interface

type
  TPaisModel = class
  private
    FNomeOficial: string;
    FCapital: string;
    FRegiao: string;
    FPopulacao: Int64;
    FMoeda: string;
  public
    property NomeOficial: string read FNomeOficial write FNomeOficial;
    property Capital: string read FCapital write FCapital;
    property Regiao: string read FRegiao write FRegiao;
    property Populacao: Int64 read FPopulacao write FPopulacao;
    property Moeda: string read FMoeda write FMoeda;
  end;

implementation

end.
