% if imovel:
    % rebase("base", title="Editar imóvel")
    % action_url = "/imoveis/%d/editar" % imovel.id
    % titulo_pagina = "Editar imóvel"
% else:
    % rebase("base", title="Novo imóvel")
    % action_url = "/imoveis/novo"
    % titulo_pagina = "Novo imóvel"
% end

<h2>{{titulo_pagina}}</h2>

<form action="{{action_url}}" method="post" class="formulario">
    <label>
        Título
        <input type="text" name="titulo" value="{{imovel.titulo if imovel else ''}}" required>
    </label>

    <label>
        Cidade
        <input type="text" name="cidade" value="{{imovel.cidade if imovel else ''}}" required>
    </label>

    <label>
        Preço por noite
        <input type="number" step="0.01" name="preco_noite" value="{{imovel.preco_noite if imovel else ''}}" required>
    </label>

    <label>
        Máximo de hóspedes
        <input type="number" name="max_hospedes" value="{{imovel.max_hospedes if imovel else ''}}" required>
    </label>

    <label>
        URL da imagem
        <input type="url" name="url_imagem" value="{{imovel.url_imagem if imovel else ''}}" required>
    </label>

    <label>
        Descrição
        <textarea name="descricao" rows="4">{{imovel.descricao if imovel else ''}}</textarea>
    </label>

    <label class="checkbox">
        <input type="checkbox" name="disponivel" {{'checked' if (imovel and imovel.disponivel) or not imovel else ''}}>
        Disponível para reserva
    </label>

    <button type="submit" class="btn btn-primario">Salvar</button>
    <a href="/imoveis" class="btn">Cancelar</a>
</form>
