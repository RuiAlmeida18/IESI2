```mermaid
classDiagram
    class EstadoSensor {
        <<enumeration>>
        ATIVO
        INATIVO
        EM_ALARME
        SEM_SINAL
    }
    class EstadoLeitura {
        <<enumeration>>
        VALIDA
        INVALIDA
        SUSPEITA
    }
    class EstadoAlarme {
        <<enumeration>>
        ATIVO
        RECONHECIDO
        RESOLVIDO
    }
    class Utilizador {
        -int id
        -string nome
        -string email
        -string passwordHash
        -bool ativo
        +autenticar(string email, string password) bool
        +terminarSessao() void
    }
    class Administrador {
        -string nivelAcesso
        +registarSensor(Sensor sensor) void
        +atualizarSensor(int idSensor, map dados) void
        +configurarLimites(int idSensor, float min, float max) void
        +validarPedidoLimite(int idPedido, bool aprovado) void
    }
    class Operador {
        -string codigoOperador
        -string turnoAtual
        +consultarAlarmesAtivos() List~Alarme~
        +reconhecerAlarme(int idAlarme, string obs) Reconhecimento
        +consultarHistorico(int idSensor, DateTime inicio, DateTime fim) List~Leitura~
        +consultarEstadoSensores() List~Sensor~
        +comunicarAnomalia(int idSensor, string descricao) Anomalia
        +solicitarAlteracaoLimite(int idSensor, float min, float max, string motivo) PedidoLimite
    }
    class Sensor {
        -int id
        -string codigo
        -string nome
        -string tipo
        -string localizacao
        -string unidadeMedida
        -EstadoSensor estado
        -DateTime ultimaComunicacao
        +recolherLeitura(float valor, string unidade, DateTime dataHora) Leitura
        +atualizarEstado(EstadoSensor novoEstado) void
        +obterLimitesAtivos() Limite
    }
    class Leitura {
        -int id
        -float valor
        -string unidade
        -DateTime dataHora
        -EstadoLeitura estado
        +validarFormato() bool
        +classificar(Limite limite) EstadoLeitura
    }
    class Limite {
        -int id
        -float valorMinimo
        -float valorMaximo
        -DateTime dataAtualizacao
        -bool ativo
        +estaForaDosLimites(float valor) bool
        +obterTipoViolacao(float valor) string
    }
    class Alarme {
        -int id
        -string tipoProblema
        -string gravidade
        -float valorRegistado
        -float limiteUltrapassado
        -DateTime dataHoraCriacao
        -DateTime dataHoraAtualizacao
        -EstadoAlarme estado
        +atualizarEstado(EstadoAlarme novoEstado) void
        +marcarComoReconhecido(Reconhecimento reconhecimento) void
    }
    class Reconhecimento {
        -int id
        -DateTime dataHora
        -string observacoes
        +registar(int idAlarme, int idOperador, string obs) void
    }
    class Anomalia {
        -int id
        -string descricao
        -DateTime dataHora
        -string estado
        +registarAnomalia(int idOperador, int idSensor) void
    }
    class PedidoLimite {
        -int id
        -float valorMinProposto
        -float valorMaxProposto
        -string justificacao
        -string estado
        -DateTime dataPedido
        +aprovar(int idAdmin) void
        +rejeitar(int idAdmin, string motivo) void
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
```
