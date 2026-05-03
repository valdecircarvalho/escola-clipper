/*
 * Cadastros basicos e manutencao de entidades.
 */

FUNCTION SalvarPeriodo()
   LOCAL nId
   LOCAL cDescricao
   LOCAL dIni
   LOCAL dFim
   LOCAL cAtivo

   nId := ReadNum( "ID do periodo (0 para novo)", 0 )
   SELECT PERIODOS
   SET ORDER TO 1
   IF nId > 0 .AND. DbSeek( nId )
      cDescricao := ReadChar( "Descricao", AllTrim( DESCRICAO ) )
      dIni       := ReadDate( "Data inicio", DATA_INI )
      dFim       := ReadDate( "Data fim", DATA_FIM )
      cAtivo     := Upper( ReadChar( "Ativo (S/N)", ATIVO ) )
   ELSE
      APPEND BLANK
      REPLACE ID WITH NextId( "PERIODOS" )
      cDescricao := ReadChar( "Descricao", "" )
      dIni       := ReadDate( "Data inicio", Date() )
      dFim       := ReadDate( "Data fim", Date() )
      cAtivo     := Upper( ReadChar( "Ativo (S/N)", "S" ) )
   ENDIF

   REPLACE DESCRICAO WITH cDescricao
   REPLACE DATA_INI  WITH dIni
   REPLACE DATA_FIM  WITH dFim
   REPLACE ATIVO     WITH IIF( cAtivo == "S", "S", "N" )

   IF ATIVO == "S"
      MarcarSomentePeriodoAtivo( ID )
   ENDIF

   Aviso( "Periodo salvo." )
RETURN NIL

FUNCTION ListarPeriodos()
   SELECT PERIODOS
   SET ORDER TO 1
   GO TOP
   CLS
   ? "ID    DESCRICAO                               INICIO      FIM         ATIVO"
   ? "--------------------------------------------------------------------------"
   DO WHILE ! Eof()
      ? PadL( LTrim( Str( ID ) ), 4 ) + "  " + ;
        PadR( AllTrim( DESCRICAO ), 38 ) + "  " + ;
        DToC( DATA_INI ) + "  " + DToC( DATA_FIM ) + "  " + ATIVO
      SKIP
   ENDDO
   Pausa()
RETURN NIL

FUNCTION DefinirPeriodoAtivo()
   LOCAL nId

   ListarPeriodos()
   nId := ReadNum( "ID do periodo ativo", 0 )
   IF nId <= 0
      RETURN NIL
   ENDIF

   SELECT PERIODOS
   SET ORDER TO 1
   IF ! DbSeek( nId )
      Aviso( "Periodo nao encontrado." )
      RETURN NIL
   ENDIF

   MarcarSomentePeriodoAtivo( nId )
   Aviso( "Periodo ativo atualizado." )
RETURN NIL

FUNCTION MarcarSomentePeriodoAtivo( nId )
   SELECT PERIODOS
   SET ORDER TO 1
   GO TOP
   DO WHILE ! Eof()
      REPLACE ATIVO WITH IIF( ID == nId, "S", "N" )
      SKIP
   ENDDO
RETURN NIL

FUNCTION SalvarAluno()
   LOCAL cCodigo
   LOCAL lNovo := .F.

   SELECT ALUNOS
   SET ORDER TO 1
   cCodigo := Upper( ReadChar( "Codigo do aluno", "" ) )
   IF Empty( cCodigo )
      RETURN NIL
   ENDIF

   IF ! DbSeek( cCodigo )
      lNovo := .T.
      APPEND BLANK
      REPLACE ID     WITH NextId( "ALUNOS" )
      REPLACE CODIGO WITH cCodigo
      REPLACE CRIADO WITH Date()
   ENDIF

   REPLACE CODIGO      WITH cCodigo
   REPLACE NOME        WITH ReadChar( "Nome completo", AllTrim( NOME ) )
   REPLACE NASCIMENTO  WITH ReadDate( "Nascimento", NASCIMENTO )
   REPLACE SEXO        WITH Upper( ReadChar( "Sexo", SEXO ) )
   REPLACE DOCUMENTO   WITH ReadChar( "CPF/documento", AllTrim( DOCUMENTO ) )
   REPLACE RESPONSAVEL WITH ReadChar( "Responsavel", AllTrim( RESPONSAVEL ) )
   REPLACE TELEFONE    WITH ReadChar( "Telefone", AllTrim( TELEFONE ) )
   REPLACE EMAIL       WITH ReadChar( "Email", AllTrim( EMAIL ) )
   REPLACE ENDERECO    WITH ReadChar( "Endereco", AllTrim( ENDERECO ) )
   REPLACE STATUS      WITH Upper( ReadChar( "Status", IIF( lNovo, "ATIVO", STATUS ) ) )
   REPLACE ATUALIZADO  WITH Date()

   Aviso( "Aluno salvo." )
RETURN NIL

FUNCTION ListarAlunos()
   SELECT ALUNOS
   SET ORDER TO 1
   GO TOP
   CLS
   ? "CODIGO      NOME                                         STATUS"
   ? "---------------------------------------------------------------------"
   DO WHILE ! Eof()
      ? PadR( AllTrim( CODIGO ), 10 ) + "  " + PadR( AllTrim( NOME ), 42 ) + "  " + STATUS
      SKIP
   ENDDO
   Pausa()
RETURN NIL

FUNCTION InativarAluno()
   LOCAL cCodigo

   SELECT ALUNOS
   SET ORDER TO 1
   cCodigo := Upper( ReadChar( "Codigo do aluno", "" ) )
   IF ! DbSeek( cCodigo )
      Aviso( "Aluno nao encontrado." )
      RETURN NIL
   ENDIF

   REPLACE STATUS     WITH "INATIVO"
   REPLACE ATUALIZADO WITH Date()
   Aviso( "Aluno inativado." )
RETURN NIL

FUNCTION SalvarProfessor()
   LOCAL cCodigo
   LOCAL lNovo := .F.

   SELECT PROFESSORES
   SET ORDER TO 1
   cCodigo := Upper( ReadChar( "Codigo do professor", "" ) )
   IF Empty( cCodigo )
      RETURN NIL
   ENDIF

   IF ! DbSeek( cCodigo )
      lNovo := .T.
      APPEND BLANK
      REPLACE ID     WITH NextId( "PROFESSORES" )
      REPLACE CODIGO WITH cCodigo
      REPLACE CRIADO WITH Date()
   ENDIF

   REPLACE CODIGO     WITH cCodigo
   REPLACE NOME       WITH ReadChar( "Nome completo", AllTrim( NOME ) )
   REPLACE DOCUMENTO  WITH ReadChar( "CPF/documento", AllTrim( DOCUMENTO ) )
   REPLACE TELEFONE   WITH ReadChar( "Telefone", AllTrim( TELEFONE ) )
   REPLACE EMAIL      WITH ReadChar( "Email", AllTrim( EMAIL ) )
   REPLACE ESPECIALID WITH ReadChar( "Especialidade", AllTrim( ESPECIALID ) )
   REPLACE STATUS     WITH Upper( ReadChar( "Status", IIF( lNovo, "ATIVO", STATUS ) ) )
   REPLACE ATUALIZADO WITH Date()

   Aviso( "Professor salvo." )
RETURN NIL

FUNCTION ListarProfessores()
   SELECT PROFESSORES
   SET ORDER TO 1
   GO TOP
   CLS
   ? "CODIGO      NOME                                         STATUS"
   ? "---------------------------------------------------------------------"
   DO WHILE ! Eof()
      ? PadR( AllTrim( CODIGO ), 10 ) + "  " + PadR( AllTrim( NOME ), 42 ) + "  " + STATUS
      SKIP
   ENDDO
   Pausa()
RETURN NIL

FUNCTION InativarProfessor()
   LOCAL cCodigo

   SELECT PROFESSORES
   SET ORDER TO 1
   cCodigo := Upper( ReadChar( "Codigo do professor", "" ) )
   IF ! DbSeek( cCodigo )
      Aviso( "Professor nao encontrado." )
      RETURN NIL
   ENDIF

   IF ProfessorPossuiVinculoAtivo( ID )
      Aviso( "Professor possui vinculo ativo com oferta." )
      RETURN NIL
   ENDIF

   REPLACE STATUS     WITH "INATIVO"
   REPLACE ATUALIZADO WITH Date()
   Aviso( "Professor inativado." )
RETURN NIL

FUNCTION SalvarMateria()
   LOCAL cCodigo
   LOCAL lNovo := .F.

   SELECT MATERIAS
   SET ORDER TO 1
   cCodigo := Upper( ReadChar( "Codigo da materia", "" ) )
   IF Empty( cCodigo )
      RETURN NIL
   ENDIF

   IF ! DbSeek( cCodigo )
      lNovo := .T.
      APPEND BLANK
      REPLACE ID     WITH NextId( "MATERIAS" )
      REPLACE CODIGO WITH cCodigo
      REPLACE CRIADO WITH Date()
   ENDIF

   REPLACE CODIGO     WITH cCodigo
   REPLACE NOME       WITH ReadChar( "Nome", AllTrim( NOME ) )
   REPLACE DESCR      WITH ReadChar( "Descricao", AllTrim( DESCR ) )
   REPLACE CARGA      WITH ReadNum( "Carga horaria", CARGA )
   REPLACE NOTA_MIN   WITH ReadDec( "Nota minima", NOTA_MIN )
   REPLACE LIM_FALT   WITH ReadNum( "Limite de faltas", LIM_FALT )
   REPLACE STATUS     WITH Upper( ReadChar( "Status", IIF( lNovo, "ATIVO", STATUS ) ) )
   REPLACE ATUALIZADO WITH Date()

   Aviso( "Materia salva." )
RETURN NIL

FUNCTION ListarMaterias()
   SELECT MATERIAS
   SET ORDER TO 1
   GO TOP
   CLS
   ? "CODIGO      NOME                                CARGA  MIN   FALTAS STATUS"
   ? "----------------------------------------------------------------------------"
   DO WHILE ! Eof()
      ? PadR( AllTrim( CODIGO ), 10 ) + "  " + ;
        PadR( AllTrim( NOME ), 34 ) + "  " + ;
        PadL( LTrim( Str( CARGA ) ), 5 ) + "  " + ;
        Transform( NOTA_MIN, "99.99" ) + "  " + ;
        PadL( LTrim( Str( LIM_FALT ) ), 6 ) + "  " + STATUS
      SKIP
   ENDDO
   Pausa()
RETURN NIL

FUNCTION InativarMateria()
   LOCAL cCodigo

   SELECT MATERIAS
   SET ORDER TO 1
   cCodigo := Upper( ReadChar( "Codigo da materia", "" ) )
   IF ! DbSeek( cCodigo )
      Aviso( "Materia nao encontrada." )
      RETURN NIL
   ENDIF

   IF MateriaPossuiVinculoAtivo( ID )
      Aviso( "Materia possui oferta ativa." )
      RETURN NIL
   ENDIF

   REPLACE STATUS     WITH "INATIVO"
   REPLACE ATUALIZADO WITH Date()
   Aviso( "Materia inativada." )
RETURN NIL

FUNCTION SalvarUsuario()
   LOCAL cLogin
   LOCAL lNovo := .F.
   LOCAL cPerfil
   LOCAL nPerfil

   SELECT USUARIOS
   SET ORDER TO 1
   cLogin := Upper( ReadChar( "Login", "" ) )
   IF Empty( cLogin )
      RETURN NIL
   ENDIF

   IF ! DbSeek( cLogin )
      lNovo := .T.
      APPEND BLANK
      REPLACE ID     WITH NextId( "USUARIOS" )
      REPLACE LOGIN  WITH cLogin
      REPLACE CRIADO WITH Date()
   ENDIF

   cPerfil := Upper( ReadChar( "Perfil (ADMIN/SECRETARIA/COORDENACAO/PROFESSOR)", GetPerfilNome( ID_PERFIL ) ) )
   nPerfil := GetPerfilId( cPerfil )
   IF nPerfil <= 0
      Aviso( "Perfil invalido." )
      RETURN NIL
   ENDIF

   REPLACE LOGIN      WITH cLogin
   REPLACE ID_PERFIL  WITH nPerfil
   REPLACE NOME       WITH ReadChar( "Nome", AllTrim( NOME ) )
   REPLACE EMAIL      WITH ReadChar( "Email", AllTrim( EMAIL ) )
   IF lNovo .OR. Confirmar( "Alterar senha (S/N)" )
      REPLACE SENHA WITH SimpleHash( Upper( ReadChar( "Senha", "" ) ) )
   ENDIF
   REPLACE STATUS     WITH Upper( ReadChar( "Status", IIF( lNovo, "ATIVO", STATUS ) ) )
   REPLACE ATUALIZADO WITH Date()

   Aviso( "Usuario salvo." )
RETURN NIL

FUNCTION ListarUsuarios()
   SELECT USUARIOS
   SET ORDER TO 1
   GO TOP
   CLS
   ? "LOGIN       PERFIL           NOME                                STATUS"
   ? "--------------------------------------------------------------------------"
   DO WHILE ! Eof()
      ? PadR( AllTrim( LOGIN ), 10 ) + "  " + ;
        PadR( GetPerfilNome( ID_PERFIL ), 15 ) + "  " + ;
        PadR( AllTrim( NOME ), 34 ) + "  " + STATUS
      SKIP
   ENDDO
   Pausa()
RETURN NIL

FUNCTION InativarUsuario()
   LOCAL cLogin

   SELECT USUARIOS
   SET ORDER TO 1
   cLogin := Upper( ReadChar( "Login", "" ) )
   IF ! DbSeek( cLogin )
      Aviso( "Usuario nao encontrado." )
      RETURN NIL
   ENDIF

   REPLACE STATUS     WITH "INATIVO"
   REPLACE ATUALIZADO WITH Date()
   Aviso( "Usuario inativado." )
RETURN NIL

FUNCTION SalvarTurma()
   LOCAL nPeriodo
   LOCAL cCodigo
   LOCAL cChave
   LOCAL lNovo := .F.

   nPeriodo := ReadNum( "ID do periodo letivo", GetPeriodoAtivo() )
   IF ! PeriodoExiste( nPeriodo )
      Aviso( "Periodo invalido." )
      RETURN NIL
   ENDIF

   cCodigo := Upper( ReadChar( "Codigo da turma", "" ) )
   IF Empty( cCodigo )
      RETURN NIL
   ENDIF

   cChave := Str( nPeriodo, 6 ) + cCodigo
   SELECT TURMAS
   SET ORDER TO 1
   IF ! DbSeek( cChave )
      lNovo := .T.
      APPEND BLANK
      REPLACE ID         WITH NextId( "TURMAS" )
      REPLACE ID_PERIODO WITH nPeriodo
      REPLACE CODIGO     WITH cCodigo
      REPLACE CRIADO     WITH Date()
   ENDIF

   REPLACE ID_PERIODO WITH nPeriodo
   REPLACE CODIGO     WITH cCodigo
   REPLACE NOME       WITH ReadChar( "Nome da turma", AllTrim( NOME ) )
   REPLACE SERIE      WITH ReadChar( "Serie", AllTrim( SERIE ) )
   REPLACE TURNO      WITH ReadChar( "Turno", AllTrim( TURNO ) )
   REPLACE CAPACIDADE WITH ReadNum( "Capacidade maxima", CAPACIDADE )
   REPLACE STATUS     WITH Upper( ReadChar( "Status", IIF( lNovo, "ATIVO", STATUS ) ) )
   REPLACE ATUALIZADO WITH Date()

   Aviso( "Turma salva." )
RETURN NIL

FUNCTION ListarTurmas()
   SELECT TURMAS
   SET ORDER TO 1
   GO TOP
   CLS
   ? "PER   CODIGO      NOME                                CAP  STATUS"
   ? "-------------------------------------------------------------------"
   DO WHILE ! Eof()
      ? PadL( LTrim( Str( ID_PERIODO ) ), 3 ) + "  " + ;
        PadR( AllTrim( CODIGO ), 10 ) + "  " + ;
        PadR( AllTrim( NOME ), 34 ) + "  " + ;
        PadL( LTrim( Str( CAPACIDADE ) ), 3 ) + "  " + STATUS
      SKIP
   ENDDO
   Pausa()
RETURN NIL

FUNCTION InativarTurma()
   LOCAL nPeriodo
   LOCAL cCodigo

   nPeriodo := ReadNum( "ID do periodo", 0 )
   cCodigo  := Upper( ReadChar( "Codigo da turma", "" ) )

   SELECT TURMAS
   SET ORDER TO 1
   IF ! DbSeek( Str( nPeriodo, 6 ) + cCodigo )
      Aviso( "Turma nao encontrada." )
      RETURN NIL
   ENDIF

   IF TurmaPossuiVinculoAtivo( ID )
      Aviso( "Turma possui matriculas ou ofertas ativas." )
      RETURN NIL
   ENDIF

   REPLACE STATUS     WITH "INATIVO"
   REPLACE ATUALIZADO WITH Date()
   Aviso( "Turma inativada." )
RETURN NIL
