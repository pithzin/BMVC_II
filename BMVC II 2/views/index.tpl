% rebase("base", title="Início")
<h2>Imóveis em destaque</h2>

<div class="cards">
    % for imovel in imoveis:
        <article class="card">
            <img src="{{imovel.url_imagem}}" alt="Foto de {{imovel.titulo}}">
            <div class="card-body">
                <h3>{{imovel.titulo}}</h3>
                <p class="cidade">{{imovel.cidade}}</p>
                <p>R$ {{imovel.preco_noite}} / noite · até {{imovel.max_hospedes}} hóspedes</p>
                % if imovel.disponivel:
                    <span class="badge badge-verde">Disponível</span>
                % else:
                    <span class="badge badge-cinza">Indisponível</span>
                % end
                <a class="btn btn-primario" href="/imoveis/{{imovel.id}}">Ver detalhes</a>
            </div>
        </article>
    % end
</div>
