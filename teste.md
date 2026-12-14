flowchart LR
    %% Definição de estilos idênticos aos da imagem
    classDef ator fill:#e6e6fa,stroke:#9370db,stroke-width:1px,color:#1a1a1a
    classDef casoUso fill:#e6e6fa,stroke:#9370db,stroke-width:1px,color:#1a1a1a
    classDef sistema fill:#ffffff,stroke:#555555,stroke-width:1.5px

    %% Atores (lado esquerdo)
    Sensor[Sensor]:::ator
    Operador[Operador]:::ator
    Admin[Administrador]:::ator

    %% Fronteira do Sistema
    subgraph miniSCADA ["Sistema mini-SCADA"]
        direction TB
        
        %% Fluxo do Sensor (inclui / estende)
        CU02((CU02<br/>Recolher leitura<br/>de sensor)):::casoUso
        CU03((CU03<br/>Validar leitura<br/>recebida)):::casoUso
        CU04((CU04<br/>Verificar limites<br/>da leitura)):::casoUso
        CU05((CU05<br/>Gerar alarme por<br/>limite ultrapassado)):::casoUso

        %% Casos de Uso de Operação e Partilhados
        CU01((CU01<br/>Autenticar<br/>utilizador)):::casoUso
        CU06((CU06<br/>Consultar alarmes<br/>ativos)):::casoUso
        CU07((CU07<br/>Reconhecer<br/>alarme)):::casoUso
        CU08((CU08<br/>Consultar histórico<br/>de leituras)):::casoUso
        CU09((CU09<br/>Consultar estado<br/>dos sensores)):::casoUso
        CU13((CU13<br/>Comunicar<br/>anomalia)):::casoUso
        CU14((CU14<br/>Solicitar alteração<br/>de limites)):::casoUso

        %% Casos de Uso do Administrador
        CU10((CU10<br/>Registar<br/>sensor)):::casoUso
        CU11((CU11<br/>Atualizar dados<br/>do sensor)):::casoUso
        CU12((CU12<br/>Configurar limites<br/>dos sensores)):::casoUso
        CU15((CU15<br/>Validar pedido de<br/>alteração de limites)):::casoUso

        %% Relações entre Casos de Uso (Tabela 2 do relatório)
        CU02 -. inclui .-> CU03
        CU02 -. inclui .-> CU04
        CU04 -. estende .-> CU05
        CU07 -. inclui .-> CU06
        CU15 -. estende .-> CU12
    end
    class miniSCADA sistema

    %% Ligações do Sensor
    Sensor --> CU02

    %% Ligações do Operador
    Operador --> CU01
    Operador --> CU06
    Operador --> CU07
    Operador --> CU08
    Operador --> CU09
    Operador --> CU13
    Operador --> CU14

    %% Ligações do Administrador
    Admin --> CU01
    Admin --> CU08
    Admin --> CU09
    Admin --> CU10
    Admin --> CU11
    Admin --> CU12
    Admin --> CU15
