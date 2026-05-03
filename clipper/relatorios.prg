/*
 * Emissao de relatorios texto.
 */

FUNCTION RelatorioTurmas()
   LOCAL nPeriodo
   LOCAL cSaida := CabecalhoRelatorio( "Relatorio de Turmas" )

   nPeriodo := ReadNum( "ID do periodo", GetPeriodoAtivo() )

   SELECT TURMAS
   SET ORDER TO 1
   GO TOP
   DO WHILE ! Eof()
      IF ID_PERIODO == nPeriodo
         cSaida += AllTrim( CODIGO ) + " | " + AllTrim( NOME ) + ;
                   " | Cap: " + LTrim( Str( CAPACIDADE ) ) + ;
                   " | Alunos: " + LTrim( Str( ContarMatriculasAtivasDaTurma( ID ) ) ) + ;
                   " | Materias: " + LTrim( Str( ContarOfertasAtivasDaTurma( ID ) ) ) + ;
                   " | Professores: " + LTrim( Str( ContarProfessoresDaTurma( ID ) ) ) + CRLF()
      ENDIF
      SKIP
   ENDDO

   GerarRelatorio( "turmas.txt", cSaida )
RETURN NIL

FUNCTION RelatorioAlunos()
   LOCAL nPeriodo
   LOCAL cSaida := CabecalhoRelatorio( "Relatorio de Alunos" )
   LOCAL cTurma
   LOCAL nTurma

   nPeriodo := ReadNum( "ID do periodo", GetPeriodoAtivo() )
   cTurma   := Upper( ReadChar( "Codigo da turma (opcional)", "" ) )
   nTurma   := IIF( Empty( cTurma ), 0, GetTurmaId( nPeriodo, cTurma ) )

   SELECT MATRICULAS
   SET ORDER TO 1
   GO TOP
   DO WHILE ! Eof()
      IF ( nTurma == 0 .OR. ID_TURMA == nTurma ) .AND. GetTurmaPeriodo( ID_TURMA ) == nPeriodo
         cSaida += GetAlunoCodigo( ID_ALUNO ) + " | " + GetAlunoNome( ID_ALUNO ) + ;
                   " | Turma: " + GetTurmaCodigoById( ID_TURMA ) + ;
                   " | Situacao: " + AllTrim( SITUACAO ) + CRLF()
      ENDIF
      SKIP
   ENDDO

   GerarRelatorio( "alunos.txt", cSaida )
RETURN NIL

FUNCTION RelatorioNotasAluno()
   LOCAL nPeriodo
   LOCAL cTurma
   LOCAL cAluno
   LOCAL nTurma
   LOCAL nAluno
   LOCAL nMatricula
   LOCAL cSaida := CabecalhoRelatorio( "Relatorio de Notas por Aluno" )

   nPeriodo   := ReadNum( "ID do periodo", GetPeriodoAtivo() )
   cTurma     := Upper( ReadChar( "Codigo da turma", "" ) )
   cAluno     := Upper( ReadChar( "Codigo do aluno", "" ) )
   nTurma     := GetTurmaId( nPeriodo, cTurma )
   nAluno     := GetAlunoId( cAluno )
   nMatricula := GetMatriculaAtiva( nAluno, nTurma )

   cSaida += "Aluno: " + GetAlunoNome( nAluno ) + CRLF()
   cSaida += "Turma: " + GetTurmaNome( nTurma ) + CRLF() + CRLF()
   cSaida += RelatorioNotasPorMatricula( nMatricula, nTurma )
   GerarRelatorio( "notas_aluno.txt", cSaida )
RETURN NIL

FUNCTION RelatorioFrequenciaAluno()
   LOCAL nPeriodo
   LOCAL cTurma
   LOCAL cAluno
   LOCAL nTurma
   LOCAL nAluno
   LOCAL nMatricula
   LOCAL cSaida := CabecalhoRelatorio( "Relatorio de Frequencia por Aluno" )

   nPeriodo   := ReadNum( "ID do periodo", GetPeriodoAtivo() )
   cTurma     := Upper( ReadChar( "Codigo da turma", "" ) )
   cAluno     := Upper( ReadChar( "Codigo do aluno", "" ) )
   nTurma     := GetTurmaId( nPeriodo, cTurma )
   nAluno     := GetAlunoId( cAluno )
   nMatricula := GetMatriculaAtiva( nAluno, nTurma )

   cSaida += "Aluno: " + GetAlunoNome( nAluno ) + CRLF()
   cSaida += "Turma: " + GetTurmaNome( nTurma ) + CRLF() + CRLF()
   cSaida += RelatorioFrequenciaPorMatricula( nMatricula, nTurma )
   GerarRelatorio( "frequencia_aluno.txt", cSaida )
RETURN NIL

FUNCTION RelatorioMaterias()
   LOCAL cSaida := CabecalhoRelatorio( "Relatorio de Materias" )

   SELECT MATERIAS
   SET ORDER TO 1
   GO TOP
   DO WHILE ! Eof()
      cSaida += AllTrim( CODIGO ) + " | " + AllTrim( NOME ) + ;
                " | Carga: " + LTrim( Str( CARGA ) ) + ;
                " | Turmas: " + LTrim( Str( ContarTurmasDaMateria( ID ) ) ) + CRLF()
      SKIP
   ENDDO
   GerarRelatorio( "materias.txt", cSaida )
RETURN NIL

FUNCTION RelatorioProfessores()
   LOCAL cSaida := CabecalhoRelatorio( "Relatorio de Professores" )

   SELECT PROFESSORES
   SET ORDER TO 1
   GO TOP
   DO WHILE ! Eof()
      cSaida += AllTrim( CODIGO ) + " | " + AllTrim( NOME ) + ;
                " | Especialidade: " + AllTrim( ESPECIALID ) + ;
                " | Vinculos: " + LTrim( Str( ContarVinculosProfessor( ID ) ) ) + CRLF()
      SKIP
   ENDDO
   GerarRelatorio( "professores.txt", cSaida )
RETURN NIL

FUNCTION CabecalhoRelatorio( cTitulo )
   LOCAL cSaida := ""
   cSaida += cTitulo + CRLF()
   cSaida += "Emitido em: " + DToC( Date() ) + " " + Time() + CRLF()
   cSaida += Replicate( "-", 70 ) + CRLF()
RETURN cSaida

FUNCTION GerarRelatorio( cArquivo, cConteudo )
   MemoWrit( "relatorios/" + cArquivo, cConteudo )
   Aviso( "Relatorio gerado em relatorios/" + cArquivo )
RETURN NIL

FUNCTION RelatorioNotasPorMatricula( nMatricula, nTurma )
   LOCAL cSaida := ""
   LOCAL nOferta

   SELECT OFERTAS
   SET ORDER TO 1
   GO TOP
   DO WHILE ! Eof()
      IF ID_TURMA == nTurma .AND. AllTrim( STATUS ) == "ATIVO"
         nOferta := ID
         cSaida += GetMateriaCodigo( ID_MATERIA ) + " - " + GetMateriaNome( ID_MATERIA ) + ;
                   " | AV1: " + Transform( NotaPorNome( nMatricula, nOferta, "AV1" ), "99.99" ) + ;
                   " | AV2: " + Transform( NotaPorNome( nMatricula, nOferta, "AV2" ), "99.99" ) + ;
                   " | REC: " + Transform( NotaPorNome( nMatricula, nOferta, "REC" ), "99.99" ) + ;
                   " | Media: " + Transform( MediaFinal( nMatricula, nOferta ), "99.99" ) + ;
                   " | Situacao: " + SituacaoFinal( nMatricula, nOferta ) + CRLF()
      ENDIF
      SKIP
   ENDDO
RETURN cSaida

FUNCTION RelatorioFrequenciaPorMatricula( nMatricula, nTurma )
   LOCAL cSaida := ""
   LOCAL nOferta
   LOCAL aResumo
   LOCAL nPerc

   SELECT OFERTAS
   SET ORDER TO 1
   GO TOP
   DO WHILE ! Eof()
      IF ID_TURMA == nTurma .AND. AllTrim( STATUS ) == "ATIVO"
         nOferta := ID
         aResumo := ResumoFrequencia( nMatricula, nOferta )
         nPerc := IIF( aResumo[ 1 ] == 0, 0, ( aResumo[ 2 ] / aResumo[ 1 ] ) * 100 )
         cSaida += GetMateriaCodigo( ID_MATERIA ) + " - " + GetMateriaNome( ID_MATERIA ) + ;
                   " | Aulas: " + LTrim( Str( aResumo[ 1 ] ) ) + ;
                   " | Presencas: " + LTrim( Str( aResumo[ 2 ] ) ) + ;
                   " | Faltas: " + LTrim( Str( aResumo[ 3 ] ) ) + ;
                   " | Justif: " + LTrim( Str( aResumo[ 4 ] ) ) + ;
                   " | Presenca %: " + Transform( nPerc, "999.99" ) + ;
                   " | Situacao: " + SituacaoFinal( nMatricula, nOferta ) + CRLF()
      ENDIF
      SKIP
   ENDDO
RETURN cSaida
