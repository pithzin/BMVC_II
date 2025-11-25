from models.imovel import Imovel

class Reserva:
    _auto_id = 1
    _dados = []

    def __init__(self, imovel_id, nome_hospede, data_checkin, data_checkout, total, status="confirmada"):
        self.id = Reserva._auto_id
        Reserva._auto_id += 1

        self.imovel_id = int(imovel_id)
        self.nome_hospede = nome_hospede
        self.data_checkin = data_checkin
        self.data_checkout = data_checkout
        self.total = float(total)
        self.status = status

    @classmethod
    def criar(cls, **kwargs):
        reserva = cls(**kwargs)
        cls._dados.append(reserva)
        return reserva

    @classmethod
    def listar_todas(cls):
        return cls._dados

    @classmethod
    def buscar_por_id(cls, id_):
        for reserva in cls._dados:
            if reserva.id == int(id_):
                return reserva
        return None

    @classmethod
    def deletar(cls, id_):
        reserva = cls.buscar_por_id(id_)
        if reserva:
            cls._dados.remove(reserva)

    def atualizar(self, **kwargs):
        for key, value in kwargs.items():
            if value is None:
                continue
            if hasattr(self, key):
                if key == "total":
                    value = float(value)
                if key == "imovel_id":
                    value = int(value)
                setattr(self, key, value)

    @property
    def imovel(self):
        return Imovel.buscar_por_id(self.imovel_id)
