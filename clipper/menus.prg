/*
 * Login e navegacao principal.
 */

FUNCTION Login()
   LOCAL cUsuario
   LOCAL cSenha

   CLS
   ? "========================================"
   ? "SISTEMA ESCOLAR - LOGIN"
   ? "Usuario padrao inicial: ADMIN / ADMIN"
   ? "Deixe o usuario em branco para encerrar."
   ? "========================================"
   cUsuario := Upper( ReadChar( "Usuario", "" ) )

   IF Empty( cUsuario )
      RETURN .F.
   ENDIF

   cSenha := Upper( ReadChar( "Senha", "" ) )

   SELECT USUARIOS
   SET ORDER TO 1
   IF ! DbSeek( cUsuario )
      Aviso( "Usuario nao encontrado." )
      RETURN Login()
   ENDIF

   IF AllTrim( STATUS ) != "ATIVO"
      Aviso( "Usuario inativo." )
      RETURN Login()
   ENDIF

   IF AllTrim( SENHA ) != SimpleHash( cSenha )
      Aviso( "Senha invalida." )
      RETURN Login()
   ENDIF

   gnUsuario := ID
   gcLogin   := AllTrim( LOGIN )
   gcNome    := AllTrim( NOME )
   gcPerfil  := GetPerfilNome( ID_PERFIL )
RETURN .T.

FUNCTION MenuPrincipal()
   LOCAL cOpcao

   DO WHILE .T.
      CLS
      ? "========================================"
      ? "SISTEMA ESCOLAR"
      ? "Usuario: " + gcNome + " (" + gcPerfil + ")"
      ? "========================================"
      ? "1  - Periodos letivos"
      ? "2  - Alunos"
      ? "3  - Professores"
      ? "4  - Materias"
      ? "5  - Turmas"
      ? "6  - Matriculas"
      ? "7  - Ofertas de materias"
      ? "8  - Vinculo de professores"
      ? "9  - Lancamento de notas"
      ? "10 - Lancamento de frequencia"
      ? "11 - Usuarios"
      ? "12 - Relatorios"
      ? "0  - Logout"
      cOpcao := ReadChar( "Opcao", "" )

      DO CASE
      CASE cOpcao == "1"
         MenuPeriodos()
      CASE cOpcao == "2"
         MenuAlunos()
      CASE cOpcao == "3"
         MenuProfessores()
      CASE cOpcao == "4"
         MenuMaterias()
      CASE cOpcao == "5"
         MenuTurmas()
      CASE cOpcao == "6"
         MenuMatriculas()
      CASE cOpcao == "7"
         MenuOfertas()
      CASE cOpcao == "8"
         MenuOfertaProfessores()
      CASE cOpcao == "9"
         MenuNotas()
      CASE cOpcao == "10"
         MenuFrequencias()
      CASE cOpcao == "11"
         MenuUsuarios()
      CASE cOpcao == "12"
         MenuRelatorios()
      CASE cOpcao == "0"
         gnUsuario := 0
         gcPerfil  := ""
         gcLogin   := ""
         gcNome    := ""
         EXIT
      OTHERWISE
         Aviso( "Opcao invalida." )
      ENDCASE
   ENDDO
RETURN NIL

FUNCTION MenuPeriodos()
   LOCAL cOpcao

   DO WHILE .T.
      CLS
      ? "PERIODOS LETIVOS"
      ? "1 - Cadastrar ou alterar"
      ? "2 - Listar"
      ? "3 - Definir ativo"
      ? "0 - Voltar"
      cOpcao := ReadChar( "Opcao", "" )
      DO CASE
      CASE cOpcao == "1"
         SalvarPeriodo()
      CASE cOpcao == "2"
         ListarPeriodos()
      CASE cOpcao == "3"
         DefinirPeriodoAtivo()
      CASE cOpcao == "0"
         EXIT
      OTHERWISE
         Aviso( "Opcao invalida." )
      ENDCASE
   ENDDO
RETURN NIL

FUNCTION MenuAlunos()
   MenuEntidade( "ALUNOS" )
RETURN NIL

FUNCTION MenuProfessores()
   MenuEntidade( "PROFESSORES" )
RETURN NIL

FUNCTION MenuMaterias()
   MenuEntidade( "MATERIAS" )
RETURN NIL

FUNCTION MenuUsuarios()
   IF ! IsAdmin()
      Aviso( "Somente ADMIN pode manter usuarios." )
      RETURN NIL
   ENDIF
   MenuEntidade( "USUARIOS" )
RETURN NIL

FUNCTION MenuEntidade( cEntidade )
   LOCAL cOpcao

   DO WHILE .T.
      CLS
      ? cEntidade
      ? "1 - Cadastrar ou alterar"
      ? "2 - Listar"
      ? "3 - Inativar"
      ? "0 - Voltar"
      cOpcao := ReadChar( "Opcao", "" )
      DO CASE
      CASE cOpcao == "1"
         DO CASE
         CASE cEntidade == "ALUNOS"
            SalvarAluno()
         CASE cEntidade == "PROFESSORES"
            SalvarProfessor()
         CASE cEntidade == "MATERIAS"
            SalvarMateria()
         CASE cEntidade == "USUARIOS"
            SalvarUsuario()
         ENDCASE
      CASE cOpcao == "2"
         DO CASE
         CASE cEntidade == "ALUNOS"
            ListarAlunos()
         CASE cEntidade == "PROFESSORES"
            ListarProfessores()
         CASE cEntidade == "MATERIAS"
            ListarMaterias()
         CASE cEntidade == "USUARIOS"
            ListarUsuarios()
         ENDCASE
      CASE cOpcao == "3"
         DO CASE
         CASE cEntidade == "ALUNOS"
            InativarAluno()
         CASE cEntidade == "PROFESSORES"
            InativarProfessor()
         CASE cEntidade == "MATERIAS"
            InativarMateria()
         CASE cEntidade == "USUARIOS"
            InativarUsuario()
         ENDCASE
      CASE cOpcao == "0"
         EXIT
      OTHERWISE
         Aviso( "Opcao invalida." )
      ENDCASE
   ENDDO
RETURN NIL

FUNCTION MenuTurmas()
   LOCAL cOpcao

   DO WHILE .T.
      CLS
      ? "TURMAS"
      ? "1 - Cadastrar ou alterar"
      ? "2 - Listar"
      ? "3 - Inativar"
      ? "0 - Voltar"
      cOpcao := ReadChar( "Opcao", "" )
      DO CASE
      CASE cOpcao == "1"
         SalvarTurma()
      CASE cOpcao == "2"
         ListarTurmas()
      CASE cOpcao == "3"
         InativarTurma()
      CASE cOpcao == "0"
         EXIT
      OTHERWISE
         Aviso( "Opcao invalida." )
      ENDCASE
   ENDDO
RETURN NIL

FUNCTION MenuMatriculas()
   LOCAL cOpcao

   DO WHILE .T.
      CLS
      ? "MATRICULAS"
      ? "1 - Matricular aluno"
      ? "2 - Alterar situacao"
      ? "3 - Listar matriculas"
      ? "0 - Voltar"
      cOpcao := ReadChar( "Opcao", "" )
      DO CASE
      CASE cOpcao == "1"
         MatricularAluno()
      CASE cOpcao == "2"
         AlterarSituacaoMatricula()
      CASE cOpcao == "3"
         ListarMatriculas()
      CASE cOpcao == "0"
         EXIT
      OTHERWISE
         Aviso( "Opcao invalida." )
      ENDCASE
   ENDDO
RETURN NIL

FUNCTION MenuOfertas()
   LOCAL cOpcao

   DO WHILE .T.
      CLS
      ? "OFERTAS DE MATERIAS"
      ? "1 - Vincular materia a turma"
      ? "2 - Listar ofertas por turma"
      ? "3 - Inativar oferta"
      ? "0 - Voltar"
      cOpcao := ReadChar( "Opcao", "" )
      DO CASE
      CASE cOpcao == "1"
         SalvarOferta()
      CASE cOpcao == "2"
         ListarOfertas()
      CASE cOpcao == "3"
         InativarOferta()
      CASE cOpcao == "0"
         EXIT
      OTHERWISE
         Aviso( "Opcao invalida." )
      ENDCASE
   ENDDO
RETURN NIL

FUNCTION MenuOfertaProfessores()
   LOCAL cOpcao

   DO WHILE .T.
      CLS
      ? "VINCULO DE PROFESSORES"
      ? "1 - Vincular professor a oferta"
      ? "2 - Listar vinculos"
      ? "0 - Voltar"
      cOpcao := ReadChar( "Opcao", "" )
      DO CASE
      CASE cOpcao == "1"
         VincularProfessorOferta()
      CASE cOpcao == "2"
         ListarProfessoresOferta()
      CASE cOpcao == "0"
         EXIT
      OTHERWISE
         Aviso( "Opcao invalida." )
      ENDCASE
   ENDDO
RETURN NIL

FUNCTION MenuNotas()
   LOCAL cOpcao

   DO WHILE .T.
      CLS
      ? "LANCAMENTO DE NOTAS"
      ? "1 - Lancar ou alterar nota"
      ? "2 - Consultar media do aluno"
      ? "0 - Voltar"
      cOpcao := ReadChar( "Opcao", "" )
      DO CASE
      CASE cOpcao == "1"
         LancarNota()
      CASE cOpcao == "2"
         ConsultarMedia()
      CASE cOpcao == "0"
         EXIT
      OTHERWISE
         Aviso( "Opcao invalida." )
      ENDCASE
   ENDDO
RETURN NIL

FUNCTION MenuFrequencias()
   LOCAL cOpcao

   DO WHILE .T.
      CLS
      ? "LANCAMENTO DE FREQUENCIA"
      ? "1 - Lancar ou alterar frequencia"
      ? "2 - Consultar resumo do aluno"
      ? "0 - Voltar"
      cOpcao := ReadChar( "Opcao", "" )
      DO CASE
      CASE cOpcao == "1"
         LancarFrequencia()
      CASE cOpcao == "2"
         ConsultarFrequenciaAluno()
      CASE cOpcao == "0"
         EXIT
      OTHERWISE
         Aviso( "Opcao invalida." )
      ENDCASE
   ENDDO
RETURN NIL

FUNCTION MenuRelatorios()
   LOCAL cOpcao

   DO WHILE .T.
      CLS
      ? "RELATORIOS"
      ? "1 - Turmas"
      ? "2 - Alunos"
      ? "3 - Notas por aluno"
      ? "4 - Frequencia por aluno"
      ? "5 - Materias"
      ? "6 - Professores"
      ? "0 - Voltar"
      cOpcao := ReadChar( "Opcao", "" )
      DO CASE
      CASE cOpcao == "1"
         RelatorioTurmas()
      CASE cOpcao == "2"
         RelatorioAlunos()
      CASE cOpcao == "3"
         RelatorioNotasAluno()
      CASE cOpcao == "4"
         RelatorioFrequenciaAluno()
      CASE cOpcao == "5"
         RelatorioMaterias()
      CASE cOpcao == "6"
         RelatorioProfessores()
      CASE cOpcao == "0"
         EXIT
      OTHERWISE
         Aviso( "Opcao invalida." )
      ENDCASE
   ENDDO
RETURN NIL
