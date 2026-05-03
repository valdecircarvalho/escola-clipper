/*
 * Estrutura de dados e inicializacao das tabelas DBF/NTX.
 */

FUNCTION InitDatabase()
   IF ! File( TablePath( "perfis.dbf" ) )
      DbCreate( TablePath( "perfis.dbf" ), ;
         { ;
            { "ID", "N", 6, 0 }, ;
            { "NOME", "C", 20, 0 }, ;
            { "DESCR", "C", 60, 0 } ;
         } )
   ENDIF

   IF ! File( TablePath( "usuarios.dbf" ) )
      DbCreate( TablePath( "usuarios.dbf" ), ;
         { ;
            { "ID", "N", 6, 0 }, ;
            { "ID_PERFIL", "N", 6, 0 }, ;
            { "LOGIN", "C", 20, 0 }, ;
            { "SENHA", "C", 20, 0 }, ;
            { "NOME", "C", 60, 0 }, ;
            { "EMAIL", "C", 60, 0 }, ;
            { "STATUS", "C", 10, 0 }, ;
            { "CRIADO", "D", 8, 0 }, ;
            { "ATUALIZADO", "D", 8, 0 } ;
         } )
   ENDIF

   IF ! File( TablePath( "periodos.dbf" ) )
      DbCreate( TablePath( "periodos.dbf" ), ;
         { ;
            { "ID", "N", 6, 0 }, ;
            { "DESCRICAO", "C", 40, 0 }, ;
            { "DATA_INI", "D", 8, 0 }, ;
            { "DATA_FIM", "D", 8, 0 }, ;
            { "ATIVO", "C", 1, 0 } ;
         } )
   ENDIF

   IF ! File( TablePath( "alunos.dbf" ) )
      DbCreate( TablePath( "alunos.dbf" ), ;
         { ;
            { "ID", "N", 6, 0 }, ;
            { "CODIGO", "C", 10, 0 }, ;
            { "NOME", "C", 60, 0 }, ;
            { "NASCIMENTO", "D", 8, 0 }, ;
            { "SEXO", "C", 1, 0 }, ;
            { "DOCUMENTO", "C", 20, 0 }, ;
            { "RESPONSAVEL", "C", 60, 0 }, ;
            { "TELEFONE", "C", 20, 0 }, ;
            { "EMAIL", "C", 60, 0 }, ;
            { "ENDERECO", "C", 80, 0 }, ;
            { "STATUS", "C", 10, 0 }, ;
            { "CRIADO", "D", 8, 0 }, ;
            { "ATUALIZADO", "D", 8, 0 } ;
         } )
   ENDIF

   IF ! File( TablePath( "professores.dbf" ) )
      DbCreate( TablePath( "professores.dbf" ), ;
         { ;
            { "ID", "N", 6, 0 }, ;
            { "CODIGO", "C", 10, 0 }, ;
            { "NOME", "C", 60, 0 }, ;
            { "DOCUMENTO", "C", 20, 0 }, ;
            { "TELEFONE", "C", 20, 0 }, ;
            { "EMAIL", "C", 60, 0 }, ;
            { "ESPECIALID", "C", 40, 0 }, ;
            { "STATUS", "C", 10, 0 }, ;
            { "CRIADO", "D", 8, 0 }, ;
            { "ATUALIZADO", "D", 8, 0 } ;
         } )
   ENDIF

   IF ! File( TablePath( "materias.dbf" ) )
      DbCreate( TablePath( "materias.dbf" ), ;
         { ;
            { "ID", "N", 6, 0 }, ;
            { "CODIGO", "C", 10, 0 }, ;
            { "NOME", "C", 40, 0 }, ;
            { "DESCR", "C", 60, 0 }, ;
            { "CARGA", "N", 5, 0 }, ;
            { "NOTA_MIN", "N", 6, 2 }, ;
            { "LIM_FALT", "N", 5, 0 }, ;
            { "STATUS", "C", 10, 0 }, ;
            { "CRIADO", "D", 8, 0 }, ;
            { "ATUALIZADO", "D", 8, 0 } ;
         } )
   ENDIF

   IF ! File( TablePath( "turmas.dbf" ) )
      DbCreate( TablePath( "turmas.dbf" ), ;
         { ;
            { "ID", "N", 6, 0 }, ;
            { "ID_PERIODO", "N", 6, 0 }, ;
            { "CODIGO", "C", 10, 0 }, ;
            { "NOME", "C", 40, 0 }, ;
            { "SERIE", "C", 20, 0 }, ;
            { "TURNO", "C", 15, 0 }, ;
            { "CAPACIDADE", "N", 5, 0 }, ;
            { "STATUS", "C", 10, 0 }, ;
            { "CRIADO", "D", 8, 0 }, ;
            { "ATUALIZADO", "D", 8, 0 } ;
         } )
   ENDIF

   IF ! File( TablePath( "matriculas.dbf" ) )
      DbCreate( TablePath( "matriculas.dbf" ), ;
         { ;
            { "ID", "N", 7, 0 }, ;
            { "ID_ALUNO", "N", 6, 0 }, ;
            { "ID_TURMA", "N", 6, 0 }, ;
            { "DATA_MATR", "D", 8, 0 }, ;
            { "SITUACAO", "C", 12, 0 }, ;
            { "OBS", "C", 80, 0 }, ;
            { "CRIADO", "D", 8, 0 }, ;
            { "ATUALIZADO", "D", 8, 0 } ;
         } )
   ENDIF

   IF ! File( TablePath( "ofertas.dbf" ) )
      DbCreate( TablePath( "ofertas.dbf" ), ;
         { ;
            { "ID", "N", 6, 0 }, ;
            { "ID_TURMA", "N", 6, 0 }, ;
            { "ID_MATERIA", "N", 6, 0 }, ;
            { "CARGA", "N", 5, 0 }, ;
            { "STATUS", "C", 10, 0 } ;
         } )
   ENDIF

   IF ! File( TablePath( "oferta_prof.dbf" ) )
      DbCreate( TablePath( "oferta_prof.dbf" ), ;
         { ;
            { "ID", "N", 6, 0 }, ;
            { "ID_OFERTA", "N", 6, 0 }, ;
            { "ID_PROF", "N", 6, 0 }, ;
            { "PRINCIPAL", "C", 1, 0 }, ;
            { "STATUS", "C", 10, 0 } ;
         } )
   ENDIF

   IF ! File( TablePath( "avaliacoes.dbf" ) )
      DbCreate( TablePath( "avaliacoes.dbf" ), ;
         { ;
            { "ID", "N", 6, 0 }, ;
            { "ID_OFERTA", "N", 6, 0 }, ;
            { "NOME", "C", 10, 0 }, ;
            { "TIPO", "C", 15, 0 }, ;
            { "PESO", "N", 6, 2 }, ;
            { "ORDEM", "N", 2, 0 }, ;
            { "DATA_PREV", "D", 8, 0 }, ;
            { "STATUS", "C", 10, 0 } ;
         } )
   ENDIF

   IF ! File( TablePath( "notas.dbf" ) )
      DbCreate( TablePath( "notas.dbf" ), ;
         { ;
            { "ID", "N", 7, 0 }, ;
            { "ID_MATRIC", "N", 7, 0 }, ;
            { "ID_AVALIAC", "N", 6, 0 }, ;
            { "VALOR", "N", 6, 2 }, ;
            { "OBS", "C", 60, 0 }, ;
            { "LANCADO", "N", 6, 0 }, ;
            { "DT_LANC", "D", 8, 0 }, ;
            { "DT_ALT", "D", 8, 0 } ;
         } )
   ENDIF

   IF ! File( TablePath( "frequencias.dbf" ) )
      DbCreate( TablePath( "frequencias.dbf" ), ;
         { ;
            { "ID", "N", 7, 0 }, ;
            { "ID_MATRIC", "N", 7, 0 }, ;
            { "ID_OFERTA", "N", 6, 0 }, ;
            { "DATA_AULA", "D", 8, 0 }, ;
            { "SITUACAO", "C", 12, 0 }, ;
            { "OBS", "C", 60, 0 }, ;
            { "LANCADO", "N", 6, 0 }, ;
            { "DT_LANC", "D", 8, 0 }, ;
            { "DT_ALT", "D", 8, 0 } ;
         } )
   ENDIF

   IF ! File( TablePath( "auditoria.dbf" ) )
      DbCreate( TablePath( "auditoria.dbf" ), ;
         { ;
            { "ID", "N", 7, 0 }, ;
            { "ID_USU", "N", 6, 0 }, ;
            { "ENTIDADE", "C", 20, 0 }, ;
            { "ID_REG", "N", 7, 0 }, ;
            { "OPERACAO", "C", 15, 0 }, ;
            { "ANTERIOR", "C", 120, 0 }, ;
            { "NOVO", "C", 120, 0 }, ;
            { "DATA_EVT", "D", 8, 0 } ;
         } )
   ENDIF
RETURN NIL

FUNCTION OpenTables()
   USE ( TablePath( "perfis.dbf" ) ) NEW ALIAS PERFIS
   EnsureIndex( "PERFIS", "ID", "perfis_id.ntx" )
   EnsureIndex( "PERFIS", "Upper( AllTrim( NOME ) )", "perfis_nome.ntx" )
   SET INDEX TO ( TablePath( "perfis_id.ntx" ) ), ( TablePath( "perfis_nome.ntx" ) )

   USE ( TablePath( "usuarios.dbf" ) ) NEW ALIAS USUARIOS
   EnsureIndex( "USUARIOS", "Upper( AllTrim( LOGIN ) )", "usuarios_login.ntx" )
   EnsureIndex( "USUARIOS", "ID", "usuarios_id.ntx" )
   SET INDEX TO ( TablePath( "usuarios_login.ntx" ) ), ( TablePath( "usuarios_id.ntx" ) )

   USE ( TablePath( "periodos.dbf" ) ) NEW ALIAS PERIODOS
   EnsureIndex( "PERIODOS", "ID", "periodos_id.ntx" )
   EnsureIndex( "PERIODOS", "ATIVO + Str( ID, 6 )", "periodos_ativo.ntx" )
   SET INDEX TO ( TablePath( "periodos_id.ntx" ) ), ( TablePath( "periodos_ativo.ntx" ) )

   USE ( TablePath( "alunos.dbf" ) ) NEW ALIAS ALUNOS
   EnsureIndex( "ALUNOS", "Upper( AllTrim( CODIGO ) )", "alunos_codigo.ntx" )
   EnsureIndex( "ALUNOS", "ID", "alunos_id.ntx" )
   SET INDEX TO ( TablePath( "alunos_codigo.ntx" ) ), ( TablePath( "alunos_id.ntx" ) )

   USE ( TablePath( "professores.dbf" ) ) NEW ALIAS PROFESSORES
   EnsureIndex( "PROFESSORES", "Upper( AllTrim( CODIGO ) )", "prof_codigo.ntx" )
   EnsureIndex( "PROFESSORES", "ID", "prof_id.ntx" )
   SET INDEX TO ( TablePath( "prof_codigo.ntx" ) ), ( TablePath( "prof_id.ntx" ) )

   USE ( TablePath( "materias.dbf" ) ) NEW ALIAS MATERIAS
   EnsureIndex( "MATERIAS", "Upper( AllTrim( CODIGO ) )", "mat_codigo.ntx" )
   EnsureIndex( "MATERIAS", "ID", "mat_id.ntx" )
   SET INDEX TO ( TablePath( "mat_codigo.ntx" ) ), ( TablePath( "mat_id.ntx" ) )

   USE ( TablePath( "turmas.dbf" ) ) NEW ALIAS TURMAS
   EnsureIndex( "TURMAS", "Str( ID_PERIODO, 6 ) + Upper( AllTrim( CODIGO ) )", "turmas_chave.ntx" )
   EnsureIndex( "TURMAS", "ID", "turmas_id.ntx" )
   SET INDEX TO ( TablePath( "turmas_chave.ntx" ) ), ( TablePath( "turmas_id.ntx" ) )

   USE ( TablePath( "matriculas.dbf" ) ) NEW ALIAS MATRICULAS
   EnsureIndex( "MATRICULAS", "ID", "matric_id.ntx" )
   EnsureIndex( "MATRICULAS", "Str( ID_ALUNO, 6 ) + Str( ID_TURMA, 6 ) + Upper( AllTrim( SITUACAO ) )", "matric_atu.ntx" )
   EnsureIndex( "MATRICULAS", "Str( ID_TURMA, 6 ) + Upper( AllTrim( SITUACAO ) )", "matric_turma.ntx" )
   SET INDEX TO ( TablePath( "matric_id.ntx" ) ), ( TablePath( "matric_atu.ntx" ) ), ( TablePath( "matric_turma.ntx" ) )

   USE ( TablePath( "ofertas.dbf" ) ) NEW ALIAS OFERTAS
   EnsureIndex( "OFERTAS", "ID", "ofertas_id.ntx" )
   EnsureIndex( "OFERTAS", "Str( ID_TURMA, 6 ) + Str( ID_MATERIA, 6 )", "ofertas_chave.ntx" )
   SET INDEX TO ( TablePath( "ofertas_id.ntx" ) ), ( TablePath( "ofertas_chave.ntx" ) )

   USE ( TablePath( "oferta_prof.dbf" ) ) NEW ALIAS OFERTA_PROF
   EnsureIndex( "OFERTA_PROF", "ID", "ofprof_id.ntx" )
   EnsureIndex( "OFERTA_PROF", "Str( ID_OFERTA, 6 ) + Str( ID_PROF, 6 )", "ofprof_chave.ntx" )
   SET INDEX TO ( TablePath( "ofprof_id.ntx" ) ), ( TablePath( "ofprof_chave.ntx" ) )

   USE ( TablePath( "avaliacoes.dbf" ) ) NEW ALIAS AVALIACOES
   EnsureIndex( "AVALIACOES", "ID", "aval_id.ntx" )
   EnsureIndex( "AVALIACOES", "Str( ID_OFERTA, 6 ) + Upper( AllTrim( NOME ) )", "aval_chave.ntx" )
   SET INDEX TO ( TablePath( "aval_id.ntx" ) ), ( TablePath( "aval_chave.ntx" ) )

   USE ( TablePath( "notas.dbf" ) ) NEW ALIAS NOTAS
   EnsureIndex( "NOTAS", "ID", "notas_id.ntx" )
   EnsureIndex( "NOTAS", "Str( ID_MATRIC, 7 ) + Str( ID_AVALIAC, 6 )", "notas_chave.ntx" )
   SET INDEX TO ( TablePath( "notas_id.ntx" ) ), ( TablePath( "notas_chave.ntx" ) )

   USE ( TablePath( "frequencias.dbf" ) ) NEW ALIAS FREQUENCIAS
   EnsureIndex( "FREQUENCIAS", "ID", "freq_id.ntx" )
   EnsureIndex( "FREQUENCIAS", "Str( ID_MATRIC, 7 ) + Str( ID_OFERTA, 6 ) + DToS( DATA_AULA )", "freq_chave.ntx" )
   SET INDEX TO ( TablePath( "freq_id.ntx" ) ), ( TablePath( "freq_chave.ntx" ) )

   USE ( TablePath( "auditoria.dbf" ) ) NEW ALIAS AUDITORIA
   EnsureIndex( "AUDITORIA", "ID", "audit_id.ntx" )
   SET INDEX TO ( TablePath( "audit_id.ntx" ) )
RETURN NIL

FUNCTION CloseTables()
   CloseAlias( "PERFIS" )
   CloseAlias( "USUARIOS" )
   CloseAlias( "PERIODOS" )
   CloseAlias( "ALUNOS" )
   CloseAlias( "PROFESSORES" )
   CloseAlias( "MATERIAS" )
   CloseAlias( "TURMAS" )
   CloseAlias( "MATRICULAS" )
   CloseAlias( "OFERTAS" )
   CloseAlias( "OFERTA_PROF" )
   CloseAlias( "AVALIACOES" )
   CloseAlias( "NOTAS" )
   CloseAlias( "FREQUENCIAS" )
   CloseAlias( "AUDITORIA" )
RETURN NIL

FUNCTION EnsureIndex( cAlias, cExpr, cIndexFile )
   dbSelectArea( cAlias )
   INDEX ON &( cExpr ) TO ( TablePath( cIndexFile ) )
RETURN NIL

FUNCTION SeedPerfis()
   EnsurePerfil( "ADMIN", "Administrador" )
   EnsurePerfil( "SECRETARIA", "Operacao academica" )
   EnsurePerfil( "COORDENACAO", "Acompanhamento e relatorios" )
   EnsurePerfil( "PROFESSOR", "Lancamento academico" )
RETURN NIL

FUNCTION EnsurePerfil( cNome, cDescr )
   SELECT PERFIS
   SET ORDER TO 2
   IF ! DbSeek( Upper( AllTrim( cNome ) ) )
      APPEND BLANK
      REPLACE ID    WITH NextId( "PERFIS" )
      REPLACE NOME  WITH Upper( AllTrim( cNome ) )
      REPLACE DESCR WITH cDescr
   ENDIF
RETURN NIL

FUNCTION SeedAdmin()
   LOCAL nPerfil

   nPerfil := GetPerfilId( "ADMIN" )

   SELECT USUARIOS
   SET ORDER TO 1
   IF ! DbSeek( "ADMIN" )
      APPEND BLANK
      REPLACE ID         WITH NextId( "USUARIOS" )
      REPLACE ID_PERFIL  WITH nPerfil
      REPLACE LOGIN      WITH "ADMIN"
      REPLACE SENHA      WITH SimpleHash( "ADMIN" )
      REPLACE NOME       WITH "Administrador padrao"
      REPLACE EMAIL      WITH "admin@localhost"
      REPLACE STATUS     WITH "ATIVO"
      REPLACE CRIADO     WITH Date()
      REPLACE ATUALIZADO WITH Date()
   ENDIF
RETURN NIL
