function confirmarExclusao() {
    return confirm("Tem certeza de que deseja excluir este registro?");
}

document.addEventListener("DOMContentLoaded", function () {
    const topbar = document.querySelector(".topbar");
    if (!topbar) return;

    const botaoTema = document.createElement("button");
    botaoTema.textContent = "Alternar tema";
    botaoTema.className = "btn";
    botaoTema.style.marginLeft = "12px";

    botaoTema.addEventListener("click", function () {
        document.body.classList.toggle("tema-escuro");
    });

    topbar.appendChild(botaoTema);
});
