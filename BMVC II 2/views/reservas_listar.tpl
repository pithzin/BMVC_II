% rebase("base", title="Reservas")
<section class="header-lista">
    <h2>Reservas cadastradas</h2>
    <a href="/reservas/nova" class="btn btn-primario">Nova reserva</a>
</section>

<table class="tabela">
    <thead>
        <tr>
            <th>ID</th>
            <th>Imóvel</th>
            <th>Hóspede</th>
            <th>Check-in</th>
            <th>Check-out</th>
            <th>Total</th>
            <th>Status</th>
            <th>Ações</th>
        </tr>
    </thead>
    <tbody>
    % for reserva in reservas:
        <tr>
            <td>{{reserva.id}}</td>
            <td>{{reserva.imovel.titulo if reserva.imovel else "N/A"}}</td>
            <td>{{reserva.nome_hospede}}</td>
            <td>{{reserva.data_checkin}}</td>
            <td>{{reserva.data_checkout}}</td>
            <td>R$ {{reserva.total}}</td>
            <td>{{reserva.status}}</td>
            <td>
                <a href="/reservas/{{reserva.id}}" class="link-acao">ver</a> |
                <a href="/reservas/{{reserva.id}}/editar" class="link-acao">editar</a> |
                <form action="/reservas/{{reserva.id}}/deletar" method="post" style="display:inline;" onsubmit="return confirmarExclusao();">
                    <button type="submit" class="link-acao btn-link">excluir</button>
                </form>
            </td>
        </tr>
    % end
    </tbody>
</table>
