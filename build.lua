-- Configuração l3build do pacote instituto-federal-logomaker
module = "instituto-federal-logomaker"

sourcefiles = {"instituto-federal-logomaker.sty"}

docfiledir = "doc"
typesetfiles = {"instituto-federal-logomaker-doc.tex"}
typesetruns = 2

testfiledir = "testfiles"
checkengines = {"pdftex"}
stdengine = "pdftex"

installfiles = {"instituto-federal-logomaker.sty"}
unpackfiles = {}

-- Arquivos de texto enviados à CTAN (l3build copia LICENSE/README/CHANGELOG
-- apenas quando listados explicitamente; arquivos sem extensão não entram
-- na lista padrão).
textfiles = {"LICENSE", "README.md", "CHANGELOG.md", "AUTHORS.md", "CITATION.cff"}
