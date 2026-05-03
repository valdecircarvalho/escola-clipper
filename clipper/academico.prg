/*
 * Fluxos academicos: matriculas, ofertas, notas, frequencias e regras.
 */

FUNCTION MatricularAluno()
   LOCAL cAluno
   LOCAL nAluno
   LOCAL nPeriodo
   LOCAL cTurma
   LOCAL nTurma
   LOCAL nCapacidade
   LOCAL nAtuais
   LOCAL cObs

   cAluno := Upper( ReadChar( "Codigo do aluno", "" ) )
   nAluno := GetAlunoId( cAluno )
   IF nAluno <= 0
      Aviso( "Aluno nao encontrado." )
      RETURN NIL
   ENDIF

   nPeriodo := ReadNum( "ID do periodo", GetPeriodoAtivo() )
   cTurma   := Upper( ReadChar( "Codigo da turma", "" ) )
   nTurma   := GetTurmaId( nPeriodo, cTurma )
   IF nTurma <= 0
      Aviso( "Turma nao encontrada." )
      RETURN NIL
   ENDIF

   IF AlunoJaEstaNaTurma( nAluno, nTurma )
      Aviso( "Aluno ja possui matricula ativa nesta turma." )
      RETURN NIL
   ENDIF

   IF AlunoJaTemMatriculaNoPeriodo( nAluno, nPeriodo )
      Aviso( "Aluno ja possui matricula ativa no periodo." )
      RETURN NIL
   ENDIF

   nCapacidade := GetTurmaCapacidade( nTurma )
   nAtuais     := ContarMatriculasAtivasDaTurma( nTurma )
   IF nAtuais >= nCapacidade
      IF ! IsAdmin()
         Aviso( "Capacidade da turma atingida." )
         RETURN NIL
      ENDIF
      cObs := ReadChar( "Justificativa para exceder capacidade", "" )
      IF Empty( cObs )
         Aviso( "Justificativa obrigatoria para ADMIN." )
         RETURN NIL
      ENDIF
   ELSE
      cObs := ReadChar( "Observacao", "" )
   ENDIF

   SELECT MATRICULAS
   SET ORDER TO 1
   APPEND BLANK
   REPLACE ID         WITH NextId( "MATRICULAS" )
   REPLACE ID_ALUNO   WITH nAluno
   REPLACE ID_TURMA   WITH nTurma
   REPLACE DATA_MATR  WITH Date()
   REPLACE SITUACAO   WITH "ATIVA"
   REPLACE OBS        WITH cObs
   REPLACE CRIADO     WITH Date()
   REPLACE ATUALIZADO WITH Date()

   Aviso( "Matricula realizada." )
RETURN NIL

FUNCTION AlterarSituacaoMatricula()
   LOCAL nMatricula
   LOCAL cSituacao
   LOCAL cObs

   ListarMatriculas()
   nMatricula := ReadNum( "ID da matricula", 0 )
   SELECT MATRICULAS
   SET ORDER TO 1
   IF ! DbSeek( nMatricula )
      Aviso( "Matricula nao encontrada." )
      RETURN NIL
   ENDIF

   cSituacao := Upper( ReadChar( "Nova situacao (ATIVA/TRANSFERIDA/CANCELADA/CONCLUIDA)", SITUACAO ) )
   cObs      := ReadChar( "Observacao", AllTrim( OBS ) )

   REPLACE SITUACAO   WITH cSituacao
   REPLACE OBS        WITH cObs
   REPLACE ATUALIZADO WITH Date()
   Aviso( "Situacao atualizada." )
RETURN NIL

FUNCTION ListarMatriculas()
   SELECT MATRICULAS
   SET ORDER TO 1
   GO TOP
   CLS
   ? "ID      ALUNO      TURMA      SITUACAO      DATA"
   ? "-----------------------------------------------------"
   DO WHILE ! Eof()
      ? PadL( LTrim( Str( ID ) ), 7 ) + "  " + ;
        PadR( GetAlunoCodigo( ID_ALUNO ), 10 ) + "  " + ;
        PadR( GetTurmaCodigoById( ID_TURMA ), 10 ) + "  " + ;
        PadR( AllTrim( SITUACAO ), 12 ) + "  " + DToC( DATA_MATR )
      SKIP
   ENDDO
   Pausa()
RETURN NIL

FUNCTION SalvarOferta()
   LOCAL nPeriodo
   LOCAL cTurma
   LOCAL nTurma
   LOCAL cMateria
   LOCAL nMateria
   LOCAL cChave

   nPeriodo := ReadNum( "ID do periodo", GetPeriodoAtivo() )
   cTurma   := Upper( ReadChar( "Codigo da turma", "" ) )
   cMateria := Upper( ReadChar( "Codigo da materia", "" ) )

   nTurma   := GetTurmaId( nPeriodo, cTurma )
   nMateria := GetMateriaId( cMateria )

   IF nTurma <= 0 .OR. nMateria <= 0
      Aviso( "Turma ou materia invalida." )
      RETURN NIL
   ENDIF

   cChave := Str( nTurma, 6 ) + Str( nMateria, 6 )

   SELECT OFERTAS
   SET ORDER TO 2
   IF ! DbSeek( cChave )
      APPEND BLANK
      REPLACE ID         WITH NextId( "OFERTAS" )
      REPLACE ID_TURMA   WITH nTurma
      REPLACE ID_MATERIA WITH nMateria
   ENDIF

   REPLACE CARGA  WITH ReadNum( "Carga planejada", CARGA )
   REPLACE STATUS WITH Upper( ReadChar( "Status", IIF( Empty( STATUS ), "ATIVO", STATUS ) ) )
   Aviso( "Oferta salva." )
RETURN NIL

FUNCTION ListarOfertas()
   LOCAL nPeriodo
   LOCAL cTurma
   LOCAL nTurma

   nPeriodo := ReadNum( "ID do periodo", GetPeriodoAtivo() )
   cTurma   := Upper( ReadChar( "Codigo da turma (vazio lista tudo)", "" ) )
   nTurma   := IIF( Empty( cTurma ), 0, GetTurmaId( nPeriodo, cTurma ) )

   SELECT OFERTAS
   SET ORDER TO 1
   GO TOP
   CLS
   ? "ID     TURMA       MATERIA     CARGA STATUS"
   ? "-----------------------------------------------"
   DO WHILE ! Eof()
      IF nTurma == 0 .OR. ID_TURMA == nTurma
         ? PadL( LTrim( Str( ID ) ), 6 ) + "  " + ;
           PadR( GetTurmaCodigoById( ID_TURMA ), 10 ) + "  " + ;
           PadR( GetMateriaCodigo( ID_MATERIA ), 10 ) + "  " + ;
           PadL( LTrim( Str( CARGA ) ), 5 ) + "  " + STATUS
      ENDIF
      SKIP
   ENDDO
   Pausa()
RETURN NIL

FUNCTION InativarOferta()
   LOCAL nId

   ListarOfertas()
   nId := ReadNum( "ID da oferta", 0 )
   SELECT OFERTAS
   SET ORDER TO 1
   IF ! DbSeek( nId )
      Aviso( "Oferta nao encontrada." )
      RETURN NIL
   ENDIF

   REPLACE STATUS WITH "INATIVO"
   Aviso( "Oferta inativada." )
RETURN NIL

FUNCTION VincularProfessorOferta()
   LOCAL nOferta
   LOCAL cProfessor
   LOCAL nProfessor
   LOCAL cChave
   LOCAL cPrincipal

   ListarOfertas()
   nOferta    := ReadNum( "ID da oferta", 0 )
   cProfessor := Upper( ReadChar( "Codigo do professor", "" ) )
   nProfessor := GetProfessorId( cProfessor )

   IF ! OfertaExiste( nOferta ) .OR. nProfessor <= 0
      Aviso( "Oferta ou professor invalido." )
      RETURN NIL
   ENDIF

   cChave := Str( nOferta, 6 ) + Str( nProfessor, 6 )
   SELECT OFERTA_PROF
   SET ORDER TO 2
   IF ! DbSeek( cChave )
      APPEND BLANK
      REPLACE ID        WITH NextId( "OFERTA_PROF" )
      REPLACE ID_OFERTA WITH nOferta
      REPLACE ID_PROF   WITH nProfessor
   ENDIF

   cPrincipal := Upper( ReadChar( "Responsavel principal (S/N)", PRINCIPAL ) )
   IF cPrincipal == "S"
      LimparPrincipalDaOferta( nOferta )
   ENDIF

   REPLACE PRINCIPAL WITH IIF( cPrincipal == "S", "S", "N" )
   REPLACE STATUS    WITH "ATIVO"
   Aviso( "Professor vinculado." )
RETURN NIL

FUNCTION LimparPrincipalDaOferta( nOferta )
   SELECT OFERTA_PROF
   SET ORDER TO 1
   GO TOP
   DO WHILE ! Eof()
      IF ID_OFERTA == nOferta
         REPLACE PRINCIPAL WITH "N"
      ENDIF
      SKIP
   ENDDO
RETURN NIL

FUNCTION ListarProfessoresOferta()
   SELECT OFERTA_PROF
   SET ORDER TO 1
   GO TOP
   CLS
   ? "OFERTA  PROFESSOR   PRINCIPAL STATUS"
   ? "-----------------------------------------"
   DO WHILE ! Eof()
      ? PadL( LTrim( Str( ID_OFERTA ) ), 6 ) + "  " + ;
        PadR( GetProfessorCodigo( ID_PROF ), 10 ) + "  " + ;
        PadR( PRINCIPAL, 9 ) + " " + STATUS
      SKIP
   ENDDO
   Pausa()
RETURN NIL

FUNCTION LancarNota()
   LOCAL nPeriodo
   LOCAL cTurma
   LOCAL cMateria
   LOCAL cAluno
   LOCAL cAval
   LOCAL nTurma
   LOCAL nOferta
   LOCAL nAluno
   LOCAL nMatricula
   LOCAL nAval
   LOCAL nValor
   LOCAL cObs
   LOCAL cAnterior

   nPeriodo := ReadNum( "ID do periodo", GetPeriodoAtivo() )
   cTurma   := Upper( ReadChar( "Codigo da turma", "" ) )
   cMateria := Upper( ReadChar( "Codigo da materia", "" ) )
   cAluno   := Upper( ReadChar( "Codigo do aluno", "" ) )
   cAval    := Upper( ReadChar( "Avaliacao (AV1/AV2/REC)", "AV1" ) )

   nTurma     := GetTurmaId( nPeriodo, cTurma )
   nOferta    := GetOfertaId( nTurma, GetMateriaId( cMateria ) )
   nAluno     := GetAlunoId( cAluno )
   nMatricula := GetMatriculaAtiva( nAluno, nTurma )

   IF nOferta <= 0 .OR. nMatricula <= 0
      Aviso( "Oferta ou matricula invalida." )
      RETURN NIL
   ENDIF

   IF ! UsuarioPodeLancarOferta( nOferta )
      Aviso( "Usuario sem permissao para a oferta." )
      RETURN NIL
   ENDIF

   nValor := ReadDec( "Nota 0..10", 0 )
   IF nValor < 0 .OR. nValor > 10
      Aviso( "Nota fora da faixa." )
      RETURN NIL
   ENDIF

   nAval := EnsureAvaliacao( nOferta, cAval )
   cObs  := ReadChar( "Observacao", "" )

   SELECT NOTAS
   SET ORDER TO 2
   IF DbSeek( Str( nMatricula, 7 ) + Str( nAval, 6 ) )
      cAnterior := Transform( VALOR, "99.99" )
      REPLACE VALOR   WITH nValor
      REPLACE OBS     WITH cObs
      REPLACE LANCADO WITH gnUsuario
      REPLACE DT_ALT  WITH Date()
      LogAuditoria( "NOTA", ID, "ALTERACAO", cAnterior, Transform( nValor, "99.99" ) )
   ELSE
      APPEND BLANK
      REPLACE ID         WITH NextId( "NOTAS" )
      REPLACE ID_MATRIC  WITH nMatricula
      REPLACE ID_AVALIAC WITH nAval
      REPLACE VALOR      WITH nValor
      REPLACE OBS        WITH cObs
      REPLACE LANCADO    WITH gnUsuario
      REPLACE DT_LANC    WITH Date()
      REPLACE DT_ALT     WITH Date()
      LogAuditoria( "NOTA", ID, "INCLUSAO", "", Transform( nValor, "99.99" ) )
   ENDIF

   Aviso( "Nota salva. Media final atual: " + Transform( MediaFinal( nMatricula, nOferta ), "99.99" ) )
RETURN NIL

FUNCTION ConsultarMedia()
   LOCAL nPeriodo
   LOCAL cTurma
   LOCAL cMateria
   LOCAL cAluno
   LOCAL nTurma
   LOCAL nOferta
   LOCAL nAluno
   LOCAL nMatricula
   LOCAL nMedia
   LOCAL cSit

   nPeriodo := ReadNum( "ID do periodo", GetPeriodoAtivo() )
   cTurma   := Upper( ReadChar( "Codigo da turma", "" ) )
   cMateria := Upper( ReadChar( "Codigo da materia", "" ) )
   cAluno   := Upper( ReadChar( "Codigo do aluno", "" ) )

   nTurma     := GetTurmaId( nPeriodo, cTurma )
   nOferta    := GetOfertaId( nTurma, GetMateriaId( cMateria ) )
   nAluno     := GetAlunoId( cAluno )
   nMatricula := GetMatriculaAtiva( nAluno, nTurma )

   IF nOferta <= 0 .OR. nMatricula <= 0
      Aviso( "Dados invalidos." )
      RETURN NIL
   ENDIF

   nMedia := MediaFinal( nMatricula, nOferta )
   cSit   := SituacaoFinal( nMatricula, nOferta )
   Aviso( "Media: " + Transform( nMedia, "99.99" ) + " | Situacao: " + cSit )
RETURN NIL

FUNCTION LancarFrequencia()
   LOCAL nPeriodo
   LOCAL cTurma
   LOCAL cMateria
   LOCAL cAluno
   LOCAL dData
   LOCAL cSituacao
   LOCAL cObs
   LOCAL nTurma
   LOCAL nOferta
   LOCAL nAluno
   LOCAL nMatricula
   LOCAL cAnterior

   nPeriodo  := ReadNum( "ID do periodo", GetPeriodoAtivo() )
   cTurma    := Upper( ReadChar( "Codigo da turma", "" ) )
   cMateria  := Upper( ReadChar( "Codigo da materia", "" ) )
   cAluno    := Upper( ReadChar( "Codigo do aluno", "" ) )
   dData     := ReadDate( "Data da aula", Date() )
   cSituacao := Upper( ReadChar( "Situacao (PRESENTE/FALTA/JUSTIFICADA)", "PRESENTE" ) )

   nTurma     := GetTurmaId( nPeriodo, cTurma )
   nOferta    := GetOfertaId( nTurma, GetMateriaId( cMateria ) )
   nAluno     := GetAlunoId( cAluno )
   nMatricula := GetMatriculaAtiva( nAluno, nTurma )

   IF nOferta <= 0 .OR. nMatricula <= 0
      Aviso( "Oferta ou matricula invalida." )
      RETURN NIL
   ENDIF

   IF ! UsuarioPodeLancarOferta( nOferta )
      Aviso( "Usuario sem permissao para a oferta." )
      RETURN NIL
   ENDIF

   cObs := ReadChar( "Observacao", "" )

   SELECT FREQUENCIAS
   SET ORDER TO 2
   IF DbSeek( Str( nMatricula, 7 ) + Str( nOferta, 6 ) + DToS( dData ) )
      cAnterior := AllTrim( SITUACAO )
      REPLACE SITUACAO WITH cSituacao
      REPLACE OBS      WITH cObs
      REPLACE LANCADO  WITH gnUsuario
      REPLACE DT_ALT   WITH Date()
      LogAuditoria( "FREQUENCIA", ID, "ALTERACAO", cAnterior, cSituacao )
   ELSE
      APPEND BLANK
      REPLACE ID        WITH NextId( "FREQUENCIAS" )
      REPLACE ID_MATRIC WITH nMatricula
      REPLACE ID_OFERTA WITH nOferta
      REPLACE DATA_AULA WITH dData
      REPLACE SITUACAO  WITH cSituacao
      REPLACE OBS       WITH cObs
      REPLACE LANCADO   WITH gnUsuario
      REPLACE DT_LANC   WITH Date()
      REPLACE DT_ALT    WITH Date()
      LogAuditoria( "FREQUENCIA", ID, "INCLUSAO", "", cSituacao )
   ENDIF

   Aviso( "Frequencia salva." )
RETURN NIL

FUNCTION ConsultarFrequenciaAluno()
   LOCAL nPeriodo
   LOCAL cTurma
   LOCAL cMateria
   LOCAL cAluno
   LOCAL nTurma
   LOCAL nOferta
   LOCAL nAluno
   LOCAL nMatricula
   LOCAL aResumo

   nPeriodo := ReadNum( "ID do periodo", GetPeriodoAtivo() )
   cTurma   := Upper( ReadChar( "Codigo da turma", "" ) )
   cMateria := Upper( ReadChar( "Codigo da materia", "" ) )
   cAluno   := Upper( ReadChar( "Codigo do aluno", "" ) )

   nTurma     := GetTurmaId( nPeriodo, cTurma )
   nOferta    := GetOfertaId( nTurma, GetMateriaId( cMateria ) )
   nAluno     := GetAlunoId( cAluno )
   nMatricula := GetMatriculaAtiva( nAluno, nTurma )
   aResumo    := ResumoFrequencia( nMatricula, nOferta )

   Aviso( "Aulas: " + LTrim( Str( aResumo[ 1 ] ) ) + ;
          " Presencas: " + LTrim( Str( aResumo[ 2 ] ) ) + ;
          " Faltas: " + LTrim( Str( aResumo[ 3 ] ) ) + ;
          " Justificadas: " + LTrim( Str( aResumo[ 4 ] ) ) )
RETURN NIL

FUNCTION UsuarioPodeLancarOferta( nOferta )
   IF gcPerfil == "ADMIN" .OR. gcPerfil == "SECRETARIA" .OR. gcPerfil == "COORDENACAO"
      RETURN .T.
   ENDIF

   IF gcPerfil != "PROFESSOR"
      RETURN .F.
   ENDIF
RETURN ProfessorDoUsuarioEstaNaOferta( gnUsuario, nOferta )

FUNCTION ProfessorDoUsuarioEstaNaOferta( nUsuario, nOferta )
   LOCAL cCodigoProf
   LOCAL nProfessor

   SELECT USUARIOS
   SET ORDER TO 2
   IF ! DbSeek( nUsuario )
      RETURN .F.
   ENDIF

   cCodigoProf := Upper( AllTrim( LOGIN ) )
   nProfessor  := GetProfessorId( cCodigoProf )
   IF nProfessor <= 0
      RETURN .F.
   ENDIF

   SELECT OFERTA_PROF
   SET ORDER TO 1
   GO TOP
   DO WHILE ! Eof()
      IF ID_OFERTA == nOferta .AND. ID_PROF == nProfessor .AND. AllTrim( STATUS ) == "ATIVO"
         RETURN .T.
      ENDIF
      SKIP
   ENDDO
RETURN .F.

FUNCTION EnsureAvaliacao( nOferta, cNome )
   SELECT AVALIACOES
   SET ORDER TO 2
   IF ! DbSeek( Str( nOferta, 6 ) + Upper( AllTrim( cNome ) ) )
      APPEND BLANK
      REPLACE ID        WITH NextId( "AVALIACOES" )
      REPLACE ID_OFERTA WITH nOferta
      REPLACE NOME      WITH Upper( AllTrim( cNome ) )
      REPLACE TIPO      WITH "PADRAO"
      REPLACE PESO      WITH 1
      REPLACE ORDEM     WITH IIF( cNome == "AV1", 1, IIF( cNome == "AV2", 2, 3 ) )
      REPLACE DATA_PREV WITH Date()
      REPLACE STATUS    WITH "ATIVO"
   ENDIF
RETURN ID

FUNCTION NotaPorNome( nMatricula, nOferta, cNome )
   LOCAL nAval := GetAvaliacaoId( nOferta, cNome )

   IF nAval <= 0
      RETURN 0
   ENDIF

   SELECT NOTAS
   SET ORDER TO 2
   IF DbSeek( Str( nMatricula, 7 ) + Str( nAval, 6 ) )
      RETURN VALOR
   ENDIF
RETURN 0

FUNCTION MediaFinal( nMatricula, nOferta )
   LOCAL nAv1 := NotaPorNome( nMatricula, nOferta, "AV1" )
   LOCAL nAv2 := NotaPorNome( nMatricula, nOferta, "AV2" )
   LOCAL nRec := NotaPorNome( nMatricula, nOferta, "REC" )
   LOCAL nMedia := ( nAv1 + nAv2 ) / 2

   IF nRec > nMedia
      nMedia := nRec
   ENDIF
RETURN nMedia

FUNCTION SituacaoFinal( nMatricula, nOferta )
   LOCAL nMateria
   LOCAL aResumo
   LOCAL nMedia

   nMateria := GetMateriaDaOferta( nOferta )
   aResumo  := ResumoFrequencia( nMatricula, nOferta )
   nMedia   := MediaFinal( nMatricula, nOferta )

   IF nMedia >= GetMateriaNotaMin( nMateria ) .AND. aResumo[ 3 ] <= GetMateriaLimiteFaltas( nMateria )
      RETURN "APROVADO"
   ENDIF
RETURN "REPROVADO"

FUNCTION ResumoFrequencia( nMatricula, nOferta )
   LOCAL nTotal := 0
   LOCAL nPres  := 0
   LOCAL nFalt  := 0
   LOCAL nJust  := 0

   SELECT FREQUENCIAS
   SET ORDER TO 1
   GO TOP
   DO WHILE ! Eof()
      IF ID_MATRIC == nMatricula .AND. ID_OFERTA == nOferta
         nTotal++
         DO CASE
         CASE AllTrim( SITUACAO ) == "PRESENTE"
            nPres++
         CASE AllTrim( SITUACAO ) == "FALTA"
            nFalt++
         CASE AllTrim( SITUACAO ) == "JUSTIFICADA"
            nFalt++
            nJust++
         ENDCASE
      ENDIF
      SKIP
   ENDDO
RETURN { nTotal, nPres, nFalt, nJust }

FUNCTION LogAuditoria( cEntidade, nIdReg, cOper, cAnterior, cNovo )
   SELECT AUDITORIA
   SET ORDER TO 1
   APPEND BLANK
   REPLACE ID       WITH NextId( "AUDITORIA" )
   REPLACE ID_USU   WITH gnUsuario
   REPLACE ENTIDADE WITH cEntidade
   REPLACE ID_REG   WITH nIdReg
   REPLACE OPERACAO WITH cOper
   REPLACE ANTERIOR WITH Left( cAnterior, 120 )
   REPLACE NOVO     WITH Left( cNovo, 120 )
   REPLACE DATA_EVT WITH Date()
RETURN NIL
