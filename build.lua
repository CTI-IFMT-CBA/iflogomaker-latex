-- Configuração l3build do pacote iflogomaker
module = "iflogomaker"

sourcefiles = {"iflogomaker.sty"}

docfiledir = "doc"
typesetfiles = {"iflogomaker-doc.tex"}
typesetruns = 2

testfiledir = "testfiles"
checkengines = {"pdftex"}
stdengine = "pdftex"

installfiles = {"iflogomaker.sty"}
unpackfiles = {}

-- Arquivos de texto enviados à CTAN (l3build copia LICENSE/README/CHANGELOG
-- apenas quando listados explicitamente; arquivos sem extensão não entram
-- na lista padrão).
textfiles = {"LICENSE", "README.md", "CHANGELOG.md", "AUTHORS.md", "CITATION.cff"}
