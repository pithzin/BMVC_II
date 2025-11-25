% rebase("base", title="Detalhes do imóvel")
<article class="detalhes">
    <img src="{{imovel.url_imagem}}" alt="Foto de {{imovel.titulo}}" class="detalhes-img">

    <div class="detalhes-conteudo">
        <h2>{{imovel.titulo}}</h2>
        <p class="cidade">{{imovel.cidade}}</p>
        <p>R$ {{imovel.preco_noite}} / noite</p>
        <p>Até {{imovel.max_hospedes}} hóspedes</p>
        <p>{{imovel.descricao}}</p>
        <p>
            Status:
            % if imovel.disponivel:
                <span class="badge badge-verde">Disponível</span>
            % else:
                <span class="badge badge-cinza">Indisponível</span>
            % end
        </p>

        <a href="/imoveis/{{imovel.id}}/editar" class="btn btn-primario">Editar</a>
        <a href="/imoveis" class="btn">Voltar</a>
    </div>
</article>
