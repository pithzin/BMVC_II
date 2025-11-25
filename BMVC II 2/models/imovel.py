class Imovel:
    _auto_id = 1
    _dados = []  # "banco de dados" em memória

    def __init__(self, titulo, cidade, preco_noite, max_hospedes, descricao, url_imagem, disponivel=True):
        self.id = Imovel._auto_id
        Imovel._auto_id += 1

        self.titulo = titulo
        self.cidade = cidade
        self.preco_noite = float(preco_noite)
        self.max_hospedes = int(max_hospedes)
        self.descricao = descricao
        self.url_imagem = url_imagem
        self.disponivel = bool(disponivel)

    @classmethod
    def criar(cls, **kwargs):
        imovel = cls(**kwargs)
        cls._dados.append(imovel)
        return imovel

    @classmethod
    def listar_todos(cls):
        return cls._dados

    @classmethod
    def buscar_por_id(cls, id_):
        for imovel in cls._dados:
            if imovel.id == int(id_):
                return imovel
        return None

    @classmethod
    def deletar(cls, id_):
        imovel = cls.buscar_por_id(id_)
        if imovel:
            cls._dados.remove(imovel)

    def atualizar(self, **kwargs):
        for key, value in kwargs.items():
            if value is None:
                continue
            if hasattr(self, key):
                if key == "preco_noite":
                    value = float(value)
                if key == "max_hospedes":
                    value = int(value)
                setattr(self, key, value)
