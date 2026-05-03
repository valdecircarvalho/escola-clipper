# Sistema Escolar em Clipper

Aplicacao gerada a partir das especificacoes em `escola/specs`.

## Escopo coberto
- Login com usuario inicial `ADMIN / ADMIN`
- Cadastro de perfis, usuarios, periodos, alunos, professores, materias e turmas
- Matricula com validacao de duplicidade, periodo e capacidade
- Oferta de materias por turma
- Vinculo de professores por oferta
- Lancamento de notas com regra `0..10`, media final e recuperacao
- Lancamento de frequencia com bloqueio de duplicidade por data
- Auditoria minima para notas e frequencias
- Relatorios textuais em `relatorios/`

## Estrutura
- [sistema_escolar.prg](/Users/vcarva/workdir/aidoks-tech-study/escola/clipper/sistema_escolar.prg): ponto de entrada
- [db.prg](/Users/vcarva/workdir/aidoks-tech-study/escola/clipper/db.prg): criacao de tabelas, indices e seeds
- [menus.prg](/Users/vcarva/workdir/aidoks-tech-study/escola/clipper/menus.prg): login e navegacao
- [cadastros.prg](/Users/vcarva/workdir/aidoks-tech-study/escola/clipper/cadastros.prg): manutencao de periodos, usuarios e cadastros-base
- [academico.prg](/Users/vcarva/workdir/aidoks-tech-study/escola/clipper/academico.prg): matriculas, ofertas, notas, frequencias e auditoria
- [relatorios.prg](/Users/vcarva/workdir/aidoks-tech-study/escola/clipper/relatorios.prg): relatorios texto
- [util.prg](/Users/vcarva/workdir/aidoks-tech-study/escola/clipper/util.prg): funcoes auxiliares e buscas
- `data/` para arquivos `DBF/NTX`
- `relatorios/` para saidas `.txt`

## Compilacao com Harbour
Executar dentro de `escola/clipper`:

```bash
hbmk2 sistema_escolar.prg db.prg menus.prg cadastros.prg academico.prg relatorios.prg util.prg
./sistema_escolar
```

## Observacoes
- O projeto foi separado por responsabilidade para facilitar leitura, analise e manutencao.
- A persistencia usa `DBF/NTX`, alinhada com o estilo tradicional Clipper.
- O login do perfil `PROFESSOR` espera que o `login` do usuario seja igual ao `codigo` do professor para validacao de permissao nas ofertas.
- Os relatorios sao gerados em arquivos texto simples para manter compatibilidade com ambientes legados.
