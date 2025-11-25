from bottle import Bottle, run, template, request, redirect, static_file
from models.imovel import Imovel
from models.reserva import Reserva

app = Bottle()

@app.route("/static/<filepath:path>")
def server_static(filepath):
    return static_file(filepath, root="./static")

def seed_data():
    if not Imovel.listar_todos():
        Imovel.criar(
            titulo="Chalé Vista da Serra",
            cidade="Campos do Jordão",
            preco_noite=450,
            max_hospedes=4,
            descricao="Chalé aconchegante com lareira e vista para as montanhas.",
            url_imagem="https://picsum.photos/seed/chale/600/400",
            disponivel=True
        )
        Imovel.criar(
            titulo="Loft Pé na Areia",
            cidade="Florianópolis",
            preco_noite=600,
            max_hospedes=2,
            descricao="Loft moderno de frente para o mar.",
            url_imagem="https://picsum.photos/seed/praia/600/400",
            disponivel=True
        )

seed_data()

@app.route("/")
def index():
    imoveis = Imovel.listar_todos()
    return template("index", imoveis=imoveis)

# CRUD Imóveis
@app.route("/imoveis")
def imoveis_listar():
    imoveis = Imovel.listar_todos()
    return template("imoveis_listar", imoveis=imoveis)

@app.route("/imoveis/novo", method=["GET", "POST"])
def imoveis_novo():
    if request.method == "POST":
        titulo = request.forms.get("titulo")
        cidade = request.forms.get("cidade")
        preco_noite = request.forms.get("preco_noite")
        max_hospedes = request.forms.get("max_hospedes")
        descricao = request.forms.get("descricao")
        url_imagem = request.forms.get("url_imagem")
        disponivel = request.forms.get("disponivel") == "on"

        Imovel.criar(
            titulo=titulo,
            cidade=cidade,
            preco_noite=preco_noite,
            max_hospedes=max_hospedes,
            descricao=descricao,
            url_imagem=url_imagem,
            disponivel=disponivel
        )
        return redirect("/imoveis")

    return template("imoveis_form", imovel=None)

@app.route("/imoveis/<id:int>")
def imoveis_detalhes(id):
    imovel = Imovel.buscar_por_id(id)
    if not imovel:
        return "Imóvel não encontrado"
    return template("imoveis_detalhes", imovel=imovel)

@app.route("/imoveis/<id:int>/editar", method=["GET", "POST"])
def imoveis_editar(id):
    imovel = Imovel.buscar_por_id(id)
    if not imovel:
        return "Imóvel não encontrado"

    if request.method == "POST":
        titulo = request.forms.get("titulo")
        cidade = request.forms.get("cidade")
        preco_noite = request.forms.get("preco_noite")
        max_hospedes = request.forms.get("max_hospedes")
        descricao = request.forms.get("descricao")
        url_imagem = request.forms.get("url_imagem")
        disponivel = request.forms.get("disponivel") == "on"

        imovel.atualizar(
            titulo=titulo,
            cidade=cidade,
            preco_noite=preco_noite,
            max_hospedes=max_hospedes,
            descricao=descricao,
            url_imagem=url_imagem,
            disponivel=disponivel
        )
        return redirect("/imoveis")

    return template("imoveis_form", imovel=imovel)

@app.post("/imoveis/<id:int>/deletar")
def imoveis_deletar(id):
    Imovel.deletar(id)
    return redirect("/imoveis")

# CRUD Reservas
@app.route("/reservas")
def reservas_listar():
    reservas = Reserva.listar_todas()
    return template("reservas_listar", reservas=reservas)

@app.route("/reservas/nova", method=["GET", "POST"])
def reservas_nova():
    imoveis = Imovel.listar_todos()

    if request.method == "POST":
        imovel_id = request.forms.get("imovel_id")
        nome_hospede = request.forms.get("nome_hospede")
        data_checkin = request.forms.get("data_checkin")
        data_checkout = request.forms.get("data_checkout")
        total = request.forms.get("total")
        status = request.forms.get("status")

        Reserva.criar(
            imovel_id=imovel_id,
            nome_hospede=nome_hospede,
            data_checkin=data_checkin,
            data_checkout=data_checkout,
            total=total,
            status=status
        )
        return redirect("/reservas")

    return template("reservas_form", reserva=None, imoveis=imoveis)

@app.route("/reservas/<id:int>")
def reservas_detalhes(id):
    reserva = Reserva.buscar_por_id(id)
    if not reserva:
        return "Reserva não encontrada"
    return template("reservas_detalhes", reserva=reserva)

@app.route("/reservas/<id:int>/editar", method=["GET", "POST"])
def reservas_editar(id):
    reserva = Reserva.buscar_por_id(id)
    if not reserva:
        return "Reserva não encontrada"

    imoveis = Imovel.listar_todos()

    if request.method == "POST":
        imovel_id = request.forms.get("imovel_id")
        nome_hospede = request.forms.get("nome_hospede")
        data_checkin = request.forms.get("data_checkin")
        data_checkout = request.forms.get("data_checkout")
        total = request.forms.get("total")
        status = request.forms.get("status")

        reserva.atualizar(
            imovel_id=imovel_id,
            nome_hospede=nome_hospede,
            data_checkin=data_checkin,
            data_checkout=data_checkout,
            total=total,
            status=status
        )
        return redirect("/reservas")

    return template("reservas_form", reserva=reserva, imoveis=imoveis)

@app.post("/reservas/<id:int>/deletar")
def reservas_deletar(id):
    Reserva.deletar(id)
    return redirect("/reservas")

if __name__ == "__main__":
    run(app, host="localhost", port=8080, debug=True, reloader=True)
