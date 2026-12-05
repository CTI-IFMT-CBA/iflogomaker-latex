# iflogomaker — a marca Instituto Federal em LaTeX

[![CI](https://github.com/CTI-IFMT-CBA/iflogomaker-latex/actions/workflows/ci.yml/badge.svg)](https://github.com/CTI-IFMT-CBA/iflogomaker-latex/actions/workflows/ci.yml)
[![Licença: LPPL 1.3c](https://img.shields.io/badge/licen%C3%A7a-LPPL%201.3c-green.svg)](LICENSE)

**Autor:** Robert de Amorim Pontes ([@geosmina](https://github.com/geosmina)) — robert.pontes@ifmt.edu.br — [ORCID 0009-0005-6606-7755](https://orcid.org/0009-0005-6606-7755)

Pacote LaTeX (TikZ) para desenhar as assinaturas oficiais da marca
**Instituto Federal** diretamente em documentos, seguindo o *Manual de
Aplicação da Marca Instituto Federal*, 3. ed. (2015).

- Versão: **1.0.0**
- Licença: **LPPL 1.3c** (ver LICENSE)
- Requer: LaTeX2e, TikZ, iftex e **Open Sans** — via **opensans** (pdfLaTeX)
  ou **fontspec** (XeLaTeX/LuaLaTeX). A fonte é obrigatória.
- Motores: **pdfLaTeX**, **XeLaTeX**, **LuaLaTeX**
- Documentação: [doc/iflogomaker-doc.pdf](doc/iflogomaker-doc.pdf)

## Instalação

Em uma instalação TeX Live por usuário:

    mkdir -p ~/texmf/tex/latex/iflogomaker
    cp iflogomaker.sty ~/texmf/tex/latex/iflogomaker/
    mktexlsr ~/texmf

Ou use a pasta local do projeto:

    TEXINPUTS=./iflogomaker-latex: pdflatex artigo.tex

Para instalar pela árvore do sistema, copie para
TEXMFDIST/tex/latex/iflogomaker e rode mktexlsr (requer permissão de
administrador).

## Uso

    \documentclass{article}
    \usepackage{iflogomaker}
    \begin{document}
    \iflogomaker[layout=horizontal, variacao=nome, instituto={Mato Grosso}]{25mm}
    \end{document}

O argumento obrigatório é a **altura total do símbolo**. O pacote não
depende de imagens externas: tudo é desenhado em TikZ.

## Chaves

| Chave | Valores |
| --- | --- |
| layout | horizontal (padrão), vertical |
| variacao | institucional, nome (padrão), nome-estrutura, completa, completa-nome |
| instituto | nome exibido na 2ª linha (ex.: Mato Grosso) |
| campus | nome da estrutura; aceita \\ para quebrar linha |
| tipo-estrutura | Campus (padrão), Campus Avançado, Polo de Inovação, Reitoria… |
| esquema | colorida, colorida-escura, mono-positiva, mono-negativa, cinza |
| fundo | transparente (padrão), branco, escuro |
| reserva | true/false — reserva de integridade de 1x |
| cooperada | true/false — afastamento de 3x |
| lado-cooperada | direita (padrão), esquerda, cima, baixo |
| separador | true (padrão) — régua antes da estrutura na vertical |
| estrito | true — transforma o aviso de redução máxima em erro |

## Exemplos

    % Marca + nome + campus (horizontal)
    \iflogomaker[layout=horizontal, variacao=nome-estrutura,
            instituto={Mato Grosso},
            campus={Cuiabá - Cel. Octayde Jorge da Silva}]{18mm}

    % Vertical: o tipo fica na primeira linha e \ controla as quebras
    \iflogomaker[layout=vertical, variacao=nome-estrutura,
            instituto={Mato Grosso},
            campus={Cuiabá \\ Cel. Octayde \\ Jorge da Silva}]{20mm}

    % Monocromática negativa sobre fundo escuro
    \iflogomaker[esquema=mono-negativa, fundo=escuro, variacao=nome,
            instituto={Mato Grosso}]{15mm}

    % Assinatura cooperada (3x) sobre caixa branca
    \iflogomaker[variacao=nome, instituto={Mato Grosso},
            fundo=branco, cooperada=true]{20mm}

## Fontes

A Open Sans é **obrigatória** (manual, p. 16). O pacote não gera a marca com
outra fonte:

- **pdfLaTeX**: carrega o pacote opensans; se ele faltar, a compilação para
  com erro explícito.
- **XeLaTeX/LuaLaTeX**: carrega fontspec, procura a família "Open Sans" no
  sistema e, se necessário, os arquivos OpenSans-Regular.ttf /
  OpenSans-Bold.ttf da distribuição TeX; sem eles, também há erro.
- A altura de caixa é medida na fonte carregada, garantindo 0,75x de caixa
  em qualquer motor.

## Desenvolvimento

O pacote usa l3build:

    l3build doc      # compila doc/iflogomaker-doc.tex
    l3build check    # compila testfiles/test-basico.lvt
    l3build install  # instala no TEXMFHOME
    l3build ctan     # gera o arquivo para a CTAN

O repositório [iflogomaker](https://github.com/CTI-IFMT-CBA/iflogomaker) gera as
mesmas assinaturas em SVG, PNG e PDF a partir do mesmo núcleo geométrico.

## Como citar

    @software{iflogomaker_latex,
      author  = {Pontes, Robert de Amorim},
      title   = {iflogomaker: a marca Instituto Federal em LaTeX},
      year    = {2026},
      version = {1.0.0},
      url     = {https://github.com/CTI-IFMT-CBA/iflogomaker-latex},
      doi     = {10.5281/zenodo.24867271}
    }

DOI: [10.5281/zenodo.24867271](https://doi.org/10.5281/zenodo.24867271)

## Uso de IA generativa

Foi usada IA generativa (DeepSeek) para escrever e rodar testes, melhorar o
código e alinhá-lo aos padrões do Manual de Aplicação da Marca. Toda mudança é
revisada e testada pelos mantenedores, que respondem pelas releases publicadas.

## Sobre o projeto

Projeto de hobby, feito de forma independente, sem vínculo com o MEC, a Setec,
os Institutos Federais ou qualquer órgão público, e sem intenção comercial. A
marca Instituto Federal é um símbolo institucional do Governo Federal; este
pacote não concede direitos sobre ela.

Manual de referência: MEC/Setec, *Manual de Aplicação da Marca Instituto
Federal*, 3. ed., 2015.
