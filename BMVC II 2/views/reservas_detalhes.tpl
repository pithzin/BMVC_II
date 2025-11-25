% rebase("base", title="Detalhes da reserva")
<article class="detalhes">
    <div class="detalhes-conteudo">
        <h2>Reserva {{reserva.id}}</h2>
        <p>Imóvel: {{reserva.imovel.titulo if reserva.imovel else "N/A"}}</p>
        <p>Hóspede: {{reserva.nome_hospede}}</p>
        <p>Check-in: {{reserva.data_checkin}}</p>
        <p>Check-out: {{reserva.data_checkout}}</p>
        <p>Total: R$ {{reserva.total}}</p>
        <p>Status: {{reserva.status}}</p>

        <a href="/reservas/{{reserva.id}}/editar" class="btn btn-primario">Editar</a>
        <a href="/reservas" class="btn">Voltar</a>
    </div>
</article>
