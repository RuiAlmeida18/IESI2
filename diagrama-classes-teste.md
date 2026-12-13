@startuml miniSCADA_Diagrama_Classes
skinparam classAttributeIconSize 0
skinparam monochrome false
skinparam shadowing false
left to right direction

enum EstadoSensor {
  ATIVO
  INATIVO
  EM_ALARME
  SEM_SINAL
}

enum EstadoLeitura {
  VALIDA
  INVALIDA
  SUSPEITA
}

enum EstadoAlarme {
  ATIVO
  RECONHECIDO
  RESOLVIDO
}

class Utilizador {
  -id : int
  -nome : string
  -email : string
  -passwordHash : string
  -ativo : bool
  +autenticar(email : string, password : string) : bool
  +terminarSessao() : void
}

class Administrador {
  -nivelAcesso : string
  +registarSensor(sensor : Sensor) : void
  +atualizarSensor(idSensor : int, dados : map) : void
  +configurarLimites(idSensor : int, min : float, max : float) : void
  +validarPedidoLimite(idPedido : int, aprovado : bool) : void
}

class Operador {
  -codigoOperador : string
  -turnoAtual : string
  +consultarAlarmesAtivos() : List<Alarme>
  +reconhecerAlarme(idAlarme : int, obs : string) : Reconhecimento
  +consultarHistorico(idSensor : int, inicio : DateTime, fim : DateTime) : List<Leitura>
  +consultarEstadoSensores() : List<Sensor>
  +comunicarAnomalia(idSensor : int, descricao : string) : Anomalia
  +solicitarAlteracaoLimite(idSensor : int, min : float, max : float, motivo : string) : PedidoLimite
}

class Sensor {
  -id : int
  -codigo : string
  -nome : string
  -tipo : string
  -localizacao : string
  -unidadeMedida : string
  -estado : EstadoSensor
  -ultimaComunicacao : DateTime
  +recolherLeitura(valor : float, unidade : string, dataHora : DateTime) : Leitura
  +atualizarEstado(novoEstado : EstadoSensor) : void
  +obterLimitesAtivos() : Limite
}

class Leitura {
  -id : int
  -valor : float
  -unidade : string
  -dataHora : DateTime
  -estado : EstadoLeitura
  +validarFormato() : bool
  +classificar(limite : Limite) : EstadoLeitura
}

class Limite {
  -id : int
  -valorMinimo : float
  -valorMaximo : float
  -dataAtualizacao : DateTime
  -ativo : bool
  +estaForaDosLimites(valor : float) : bool
  +obterTipoViolacao(valor : float) : string
}

class Alarme {
  -id : int
  -tipoProblema : string
  -gravidade : string
  -valorRegistado : float
  -limiteUltrapassado : float
  -dataHoraCriacao : DateTime
  -dataHoraAtualizacao : DateTime
  -estado : EstadoAlarme
  +atualizarEstado(novoEstado : EstadoAlarme) : void
  +marcarComoReconhecido(reconhecimento : Reconhecimento) : void
}

class Reconhecimento {
  -id : int
  -dataHora : DateTime
  -observacoes : string
  +registar(idAlarme : int, idOperador : int, obs : string) : void
}

class Anomalia {
  -id : int
  -descricao : string
  -dataHora : DateTime
  -estado : string
  +registarAnomalia(idOperador : int, idSensor : int) : void
}

class PedidoLimite {
  -id : int
  -valorMinProposto : float
  -valorMaxProposto : float
  -justificacao : string
  -estado : string
  -dataPedido : DateTime
  +aprovar(idAdmin : int) : void
  +rejeitar(idAdmin : int, motivo : string) : void
}

Utilizador <|-- Administrador
Utilizador <|-- Operador

Administrador "1" --> "0..*" Sensor : gere
Administrador "1" --> "0..*" Limite : configura
Administrador "1" --> "0..*" PedidoLimite : valida

Operador "1" --> "0..*" Reconhecimento : realiza
Operador "1" --> "0..*" Anomalia : comunica
Operador "1" --> "0..*" PedidoLimite : solicita

Sensor "1" --> "0..*" Leitura : regista
Sensor "1" --> "0..*" Limite : possui
Sensor "1" --> "0..*" Anomalia : associa
Sensor "1" --> "0..*" PedidoLimite : alvo

Leitura "0..1" --> "0..*" Alarme : origina
Alarme "1" --> "0..1" Reconhecimento : tem

Sensor ..> EstadoSensor
Leitura ..> EstadoLeitura
Alarme ..> EstadoAlarme

@enduml
```[cite: 56, 57, 114]

### Como usar no GitHub e no relatório
* Guarda o bloco acima num ficheiro `.puml` no teu repositório do GitHub para ficares com o código-fonte versionado (muito bom para o historial de commits e avaliação)[cite: 56].
* Exporta a imagem gerada em **PNG ou SVG** com boa resolução para colar no documento Word do Trabalho Prático N.º 2[cite: 56, 114].

Queres também o código PlantUML do **Diagrama de Casos de Uso** (`CU01`–`CU15`) para colocares no GitHub ao lado deste?
