flowchart LR
    Admin([👤 Administrador])
    Op([👤 Operador])
    Sensor([📡 Sensor])

    subgraph miniSCADA ["Sistema mini-SCADA"]
        CU01(CU01 - Autenticar Utilizador)
        CU02(CU02 - Recolher Leitura de Sensor)
        CU03(CU03 - Validar Leitura Recebida)
        CU04(CU04 - Verificar Limites da Leitura)
        CU05(CU05 - Gerar Alarme por Limite Ultrapassado)
        CU06(CU06 - Consultar Alarmes Ativos)
        CU07(CU07 - Reconhecer Alarme)
        CU08(CU08 - Consultar Histórico de Leituras)
        CU09(CU09 - Consultar Estado dos Sensores)
        CU10(CU10 - Registar Sensor)
        CU11(CU11 - Atualizar Dados do Sensor)
        CU12(CU12 - Configurar Limites dos Sensores)
        CU13(CU13 - Comunicar Anomalia)
        CU14(CU14 - Solicitar Alteração de Limites)
        CU15(CU15 - Validar Pedido de Alteração de Limites)

        CU02 -. "<<include>>" .-> CU03
        CU02 -. "<<include>>" .-> CU04
        CU05 -. "<<extend>>" .-> CU04
        CU07 -. "<<include>>" .-> CU06
        CU15 -. "<<extend>>" .-> CU12
    end

    Admin --> CU01
    Admin --> CU08
    Admin --> CU09
    Admin --> CU10
    Admin --> CU11
    Admin --> CU12
    Admin --> CU15

    Op --> CU01
    Op --> CU06
    Op --> CU07
    Op --> CU08
    Op --> CU09
    Op --> CU13
    Op --> CU14

    Sensor --> CU02
