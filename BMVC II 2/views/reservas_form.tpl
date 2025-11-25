% if reserva:
    % rebase("base", title="Editar reserva")
    % action_url = "/reservas/%d/editar" % reserva.id
    % titulo_pagina = "Editar reserva"
% else:
    % rebase("base", title="Nova reserva")
    % action_url = "/reservas/nova"
    % titulo_pagina = "Nova reserva"
% end

<h2>{{titulo_pagina}}</h2>

<form action="{{action_url}}" method="post" class="formulario">
    <label>
        Imóvel
        <select name="imovel_id" required>
            <option value="">Selecione...</option>
            % for imovel in imoveis:
                % selected = ""
                % if reserva and reserva.imovel_id == imovel.id:
                    % selected = "selected"
                % end
                <option value="{{imovel.id}}" {{selected}}>
                    {{imovel.titulo}} ({{imovel.cidade}})
                </option>
            % end
        </select>
    </label>

    <label>
        Nome do hóspede
        <input type="text" name="nome_hospede" value="{{reserva.nome_hospede if reserva else ''}}" required>
    </label>

    <label>
        Data de check-in
        <input type="date" name="data_checkin" value="{{reserva.data_checkin if reserva else ''}}" required>
    </label>

    <label>
        Data de check-out
        <input type="date" name="data_checkout" value="{{reserva.data_checkout if reserva else ''}}" required>
    </label>

    <label>
        Valor total
        <input type="number" step="0.01" name="total" value="{{reserva.total if reserva else ''}}" required>
    </label>

    <label>
        Status
        <select name="status">
            % statuses = ["confirmada", "pendente", "cancelada"]
            % atual = reserva.status if reserva else "confirmada"
            % for s in statuses:
                <option value="{{s}}" {{'selected' if s == atual else ''}}>{{s}}</option>
            % end
        </select>
    </label>

    <button type="submit" class="btn btn-primario">Salvar</button>
    <a href="/reservas" class="btn">Cancelar</a>
</form>
