% rebase("base", title="Imóveis")
<section class="header-lista">
    <h2>Imóveis cadastrados</h2>
    <a href="/imoveis/novo" class="btn btn-primario">Novo imóvel</a>
</section>

<table class="tabela">
    <thead>
        <tr>
            <th>ID</th>
            <th>Título</th>
            <th>Cidade</th>
            <th>Preço/noite</th>
            <th>Máx. hóspedes</th>
            <th>Disponível</th>
            <th>Ações</th>
        </tr>
    </thead>
    <tbody>
    % for imovel in imoveis:
        <tr>
            <td>{{imovel.id}}</td>
            <td>{{imovel.titulo}}</td>
            <td>{{imovel.cidade}}</td>
            <td>R$ {{imovel.preco_noite}}</td>
            <td>{{imovel.max_hospedes}}</td>
            <td>{{"Sim" if imovel.disponivel else "Não"}}</td>
            <td>
                <a href="/imoveis/{{imovel.id}}" class="link-acao">ver</a> |
                <a href="/imoveis/{{imovel.id}}/editar" class="link-acao">editar</a> |
                <form action="/imoveis/{{imovel.id}}/deletar" method="post" style="display:inline;" onsubmit="return confirmarExclusao();">
                    <button type="submit" class="link-acao btn-link">excluir</button>
                </form>
            </td>
        </tr>
    % end
    </tbody>
</table>
