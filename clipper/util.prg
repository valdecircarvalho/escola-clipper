/*
 * Utilitarios, lookups e regras de apoio.
 */

FUNCTION CloseAlias( cAlias )
   IF Select( cAlias ) > 0
      dbSelectArea( cAlias )
      USE
   ENDIF
RETURN NIL

FUNCTION NextId( cAlias )
   LOCAL nAtual

   dbSelectArea( cAlias )
   DO CASE
   CASE cAlias == "PERFIS" .OR. cAlias == "PERIODOS" .OR. cAlias == "MATRICULAS" .OR. ;
        cAlias == "OFERTAS" .OR. cAlias == "OFERTA_PROF" .OR. cAlias == "AVALIACOES" .OR. ;
        cAlias == "NOTAS" .OR. cAlias == "FREQUENCIAS" .OR. cAlias == "AUDITORIA"
      SET ORDER TO 1
   OTHERWISE
      SET ORDER TO 2
   ENDCASE
   GO BOTTOM
   IF LastRec() == 0
      RETURN 1
   ENDIF
   nAtual := FieldGet( 1 )
RETURN nAtual + 1

FUNCTION TablePath( cFile )
RETURN "data/" + cFile

FUNCTION ReadChar( cPrompt, cDefault )
   LOCAL cValor := ""

   ?? cPrompt
   IF ! Empty( cDefault )
      ?? " [" + cDefault + "]"
   ENDIF
   ?? ": "
   ACCEPT TO cValor

   IF Empty( AllTrim( cValor ) )
      cValor := cDefault
   ENDIF
RETURN AllTrim( cValor )

FUNCTION ReadNum( cPrompt, nDefault )
RETURN Val( ReadChar( cPrompt, LTrim( Str( nDefault ) ) ) )

FUNCTION ReadDec( cPrompt, nDefault )
RETURN Val( ReadChar( cPrompt, Transform( nDefault, "999.99" ) ) )

FUNCTION ReadDate( cPrompt, dDefault )
   LOCAL cData
   LOCAL dValor

   cData  := ReadChar( cPrompt, IIF( Empty( dDefault ), "", DToC( dDefault ) ) )
   dValor := CTOD( cData )
   IF Empty( dValor )
      dValor := dDefault
   ENDIF
RETURN dValor

FUNCTION Pausa()
   ReadChar( "Enter para continuar", "" )
RETURN NIL

FUNCTION Aviso( cTexto )
   ?
   ? cTexto
   Pausa()
RETURN NIL

FUNCTION Confirmar( cPergunta )
RETURN Upper( ReadChar( cPergunta, "N" ) ) == "S"

FUNCTION SimpleHash( cTexto )
   LOCAL nPos
   LOCAL nHash := 7

   cTexto := Upper( AllTrim( cTexto ) )
   FOR nPos := 1 TO Len( cTexto )
      nHash := Mod( ( nHash * 31 ) + Asc( SubStr( cTexto, nPos, 1 ) ), 100000000 )
   NEXT
RETURN Right( "00000000" + LTrim( Str( nHash ) ), 8 )

FUNCTION CRLF()
RETURN Chr( 13 ) + Chr( 10 )

FUNCTION IsAdmin()
RETURN gcPerfil == "ADMIN"

FUNCTION GetPerfilId( cNome )
   SELECT PERFIS
   SET ORDER TO 2
   IF DbSeek( Upper( AllTrim( cNome ) ) )
      RETURN ID
   ENDIF
RETURN 0

FUNCTION GetPerfilNome( nId )
   SELECT PERFIS
   SET ORDER TO 1
   IF DbSeek( nId )
      RETURN AllTrim( NOME )
   ENDIF
RETURN ""

FUNCTION GetPeriodoAtivo()
   SELECT PERIODOS
   SET ORDER TO 1
   GO TOP
   DO WHILE ! Eof()
      IF ATIVO == "S"
         RETURN ID
      ENDIF
      SKIP
   ENDDO
RETURN 0

FUNCTION PeriodoExiste( nId )
   SELECT PERIODOS
   SET ORDER TO 1
RETURN DbSeek( nId )

FUNCTION GetAlunoId( cCodigo )
   SELECT ALUNOS
   SET ORDER TO 1
   IF DbSeek( Upper( AllTrim( cCodigo ) ) )
      RETURN ID
   ENDIF
RETURN 0

FUNCTION GetAlunoCodigo( nId )
   SELECT ALUNOS
   SET ORDER TO 2
   IF DbSeek( nId )
      RETURN AllTrim( CODIGO )
   ENDIF
RETURN ""

FUNCTION GetAlunoNome( nId )
   SELECT ALUNOS
   SET ORDER TO 2
   IF DbSeek( nId )
      RETURN AllTrim( NOME )
   ENDIF
RETURN ""

FUNCTION GetProfessorId( cCodigo )
   SELECT PROFESSORES
   SET ORDER TO 1
   IF DbSeek( Upper( AllTrim( cCodigo ) ) )
      RETURN ID
   ENDIF
RETURN 0

FUNCTION GetProfessorCodigo( nId )
   SELECT PROFESSORES
   SET ORDER TO 2
   IF DbSeek( nId )
      RETURN AllTrim( CODIGO )
   ENDIF
RETURN ""

FUNCTION GetMateriaId( cCodigo )
   SELECT MATERIAS
   SET ORDER TO 1
   IF DbSeek( Upper( AllTrim( cCodigo ) ) )
      RETURN ID
   ENDIF
RETURN 0

FUNCTION GetMateriaCodigo( nId )
   SELECT MATERIAS
   SET ORDER TO 2
   IF DbSeek( nId )
      RETURN AllTrim( CODIGO )
   ENDIF
RETURN ""

FUNCTION GetMateriaNome( nId )
   SELECT MATERIAS
   SET ORDER TO 2
   IF DbSeek( nId )
      RETURN AllTrim( NOME )
   ENDIF
RETURN ""

FUNCTION GetMateriaNotaMin( nId )
   SELECT MATERIAS
   SET ORDER TO 2
   IF DbSeek( nId )
      RETURN NOTA_MIN
   ENDIF
RETURN 0

FUNCTION GetMateriaLimiteFaltas( nId )
   SELECT MATERIAS
   SET ORDER TO 2
   IF DbSeek( nId )
      RETURN LIM_FALT
   ENDIF
RETURN 0

FUNCTION GetTurmaId( nPeriodo, cCodigo )
   SELECT TURMAS
   SET ORDER TO 1
   IF DbSeek( Str( nPeriodo, 6 ) + Upper( AllTrim( cCodigo ) ) )
      RETURN ID
   ENDIF
RETURN 0

FUNCTION GetTurmaCodigoById( nId )
   SELECT TURMAS
   SET ORDER TO 2
   IF DbSeek( nId )
      RETURN AllTrim( CODIGO )
   ENDIF
RETURN ""

FUNCTION GetTurmaNome( nId )
   SELECT TURMAS
   SET ORDER TO 2
   IF DbSeek( nId )
      RETURN AllTrim( NOME )
   ENDIF
RETURN ""

FUNCTION GetTurmaCapacidade( nId )
   SELECT TURMAS
   SET ORDER TO 2
   IF DbSeek( nId )
      RETURN CAPACIDADE
   ENDIF
RETURN 0

FUNCTION GetTurmaPeriodo( nId )
   SELECT TURMAS
   SET ORDER TO 2
   IF DbSeek( nId )
      RETURN ID_PERIODO
   ENDIF
RETURN 0

FUNCTION GetOfertaId( nTurma, nMateria )
   SELECT OFERTAS
   SET ORDER TO 2
   IF DbSeek( Str( nTurma, 6 ) + Str( nMateria, 6 ) )
      RETURN ID
   ENDIF
RETURN 0

FUNCTION OfertaExiste( nId )
   SELECT OFERTAS
   SET ORDER TO 1
RETURN DbSeek( nId )

FUNCTION GetMateriaDaOferta( nOferta )
   SELECT OFERTAS
   SET ORDER TO 1
   IF DbSeek( nOferta )
      RETURN ID_MATERIA
   ENDIF
RETURN 0

FUNCTION GetAvaliacaoId( nOferta, cNome )
   SELECT AVALIACOES
   SET ORDER TO 2
   IF DbSeek( Str( nOferta, 6 ) + Upper( AllTrim( cNome ) ) )
      RETURN ID
   ENDIF
RETURN 0

FUNCTION GetMatriculaAtiva( nAluno, nTurma )
   SELECT MATRICULAS
   SET ORDER TO 2
   IF DbSeek( Str( nAluno, 6 ) + Str( nTurma, 6 ) + "ATIVA" )
      RETURN ID
   ENDIF
RETURN 0

FUNCTION AlunoJaEstaNaTurma( nAluno, nTurma )
RETURN GetMatriculaAtiva( nAluno, nTurma ) > 0

FUNCTION AlunoJaTemMatriculaNoPeriodo( nAluno, nPeriodo )
   SELECT MATRICULAS
   SET ORDER TO 1
   GO TOP
   DO WHILE ! Eof()
      IF ID_ALUNO == nAluno .AND. AllTrim( SITUACAO ) == "ATIVA" .AND. GetTurmaPeriodo( ID_TURMA ) == nPeriodo
         RETURN .T.
      ENDIF
      SKIP
   ENDDO
RETURN .F.

FUNCTION ContarMatriculasAtivasDaTurma( nTurma )
   LOCAL nTotal := 0

   SELECT MATRICULAS
   SET ORDER TO 3
   GO TOP
   DO WHILE ! Eof()
      IF ID_TURMA == nTurma .AND. AllTrim( SITUACAO ) == "ATIVA"
         nTotal++
      ENDIF
      SKIP
   ENDDO
RETURN nTotal

FUNCTION ContarOfertasAtivasDaTurma( nTurma )
   LOCAL nTotal := 0

   SELECT OFERTAS
   SET ORDER TO 1
   GO TOP
   DO WHILE ! Eof()
      IF ID_TURMA == nTurma .AND. AllTrim( STATUS ) == "ATIVO"
         nTotal++
      ENDIF
      SKIP
   ENDDO
RETURN nTotal

FUNCTION ContarProfessoresDaTurma( nTurma )
   LOCAL nTotal := 0

   SELECT OFERTA_PROF
   SET ORDER TO 1
   GO TOP
   DO WHILE ! Eof()
      IF AllTrim( STATUS ) == "ATIVO" .AND. GetTurmaDaOferta( ID_OFERTA ) == nTurma
         nTotal++
      ENDIF
      SKIP
   ENDDO
RETURN nTotal

FUNCTION ContarTurmasDaMateria( nMateria )
   LOCAL nTotal := 0

   SELECT OFERTAS
   SET ORDER TO 1
   GO TOP
   DO WHILE ! Eof()
      IF ID_MATERIA == nMateria .AND. AllTrim( STATUS ) == "ATIVO"
         nTotal++
      ENDIF
      SKIP
   ENDDO
RETURN nTotal

FUNCTION ContarVinculosProfessor( nProfessor )
   LOCAL nTotal := 0

   SELECT OFERTA_PROF
   SET ORDER TO 1
   GO TOP
   DO WHILE ! Eof()
      IF ID_PROF == nProfessor .AND. AllTrim( STATUS ) == "ATIVO"
         nTotal++
      ENDIF
      SKIP
   ENDDO
RETURN nTotal

FUNCTION GetTurmaDaOferta( nOferta )
   SELECT OFERTAS
   SET ORDER TO 1
   IF DbSeek( nOferta )
      RETURN ID_TURMA
   ENDIF
RETURN 0

FUNCTION ProfessorPossuiVinculoAtivo( nProfessor )
RETURN ContarVinculosProfessor( nProfessor ) > 0

FUNCTION MateriaPossuiVinculoAtivo( nMateria )
RETURN ContarTurmasDaMateria( nMateria ) > 0

FUNCTION TurmaPossuiVinculoAtivo( nTurma )
RETURN ContarMatriculasAtivasDaTurma( nTurma ) > 0 .OR. ContarOfertasAtivasDaTurma( nTurma ) > 0
