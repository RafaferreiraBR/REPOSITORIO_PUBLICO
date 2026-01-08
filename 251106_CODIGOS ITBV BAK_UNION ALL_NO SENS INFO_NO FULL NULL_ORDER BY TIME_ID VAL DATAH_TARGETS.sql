/*
--BooleanValues

	--PARTE COMUM A TODAS AS TABELAS .[rec] -- INÍCIO
	SELECT
	   --ITEM COMUM DE CLASSIFICAÇÃO DA BASE DE DADOS E DA BASE DE EVENTOS.[cnf]
	   b.[Identifier]
	   --PARTE CARACTERÍSTICA DA BASE DE GRAVAÇÃO DE DADOS .[rec]
	  --,[IdDatum] --
      ,[TimeStamp]
      --,[Quality]
      --,[Value] -- RESERVADO -- VALOR A SER NORMATIZADO
	  ,[Value] AS Valor_Normalizado --DEVOLVE O VALOR NORMALIZADO (COMO SE TRATA DE DADO BOOLEANO NÃO HÁ NECESSIDADE DE NORMALIZAR)

	  --PARTE CARACTERÍSTICA DA BASE DE EVENTOS(ALARMES, FALHAS, INCIDENTES, ETC..) .[evt]
	  --,[TimeStamp] COLUNA SERIA REDUNDANTE POIS A DE MESMO NOME JÁ FOI CHAMADA NA BASE DE DADOS
      --,NULL AS [IdCategoriesSet]
      --,NULL AS [IdEventAttributesSet]
      --,NULL AS [ErrorUnknownSet]
      --,NULL AS [Text] -- RESERVADO -- SUPRIMIDO
      
	  --PARTE CARACTERÍSTICA DA BASE DE DEFINIÇÃO DE DADOS(NULL PARA EVENTOS) .[cnf]
      --,b.[Identifier] --CHAMADO NO INÍCIO PARA FIGURAR NA PRIMEIRA COLUNA DO RESULTADO DA QUARY
      --,b.[InternalName] -- RESERVADO -- SUPRIMIDO
      --,b.[Name] -- RESERVADO -- SUPRIMIDO
      --,b.[Description] -- RESERVADO -- SUPRIMIDO
      --,b.[SourceAddress] -- RESERVADO -- SUPRIMIDO
      --,b.[Type]
      --,b.[Unit]
      --,b.[LowBound] -- RESERVADO -- SUPRIMIDO
      --,b.[HighBound] -- RESERVADO -- SUPRIMIDO
      --,b.[CorrectionName] -- RESERVADO -- SUPRIMIDO
      --,b.[CorrectionCoeffA] -- RESERVADO -- SUPRIMIDO
      --,b.[CorrectionCoeffB] -- RESERVADO -- SUPRIMIDO
      --,b.[IdCategoriesSet]
      --,b.[IdRecordingConfig]

	  --PARTE CARACTERÍSTICA DA BASE DE DEFINIÇÃO DE EVENTOS('NULL AS' PARA DADOS / b. PARA EVENTOS ) .[cnf]
	  --,b.[Identifier] --DEVE SER COMENTADO PARA DADOS
      --,NULL AS [EventAttribute0Value]
      --,NULL AS [EventAttribute1Value]
      --,NULL AS [EventAttribute2Value]
      --,NULL AS [EventAttribute3Value] --FULL NULL
      --,NULL AS [EventAttribute4Value] --FULL NULL

	  --PARTE COMUM A BASE DE DEFINIÇÃO DE EVENTOS E A BASE DE DADOS.[cnf]
      --,c.[Identifier] 
      --,c.[Category0Value]
      --,c.[Category1Value]
      --,c.[Category2Value]
      --,c.[Category3Value]
      --,c.[Category4Value]
      --,c.[Category5Value] -- RESERVADO -- SUPRIMIDO
      --,c.[Category6Value]
      --,c.[Category7Value]
      --,c.[Category8Value] --FULL NULL
      --,c.[Category9Value] --FULL NULL

	  --PARTE COMUM A TODAS AS TABELAS .[rec] -- FIM

   FROM [BdD-Storage-Unit].[rec].[BooleanValues]
   LEFT JOIN [BdD-Storage-Unit].[cnf].[DataDefinitions] b ON [idDatum]=b.[Identifier]
   --LEFT JOIN [BdD-Storage-Unit].[cnf].[CategoriesSets] c ON c.[Identifier]=b.[IdCategoriesSet]

UNION ALL


--DoubleValues
	--PARTE COMUM A TODAS AS TABELAS .[rec] -- INÍCIO
	SELECT
	   --ITEM COMUM DE CLASSIFICAÇÃO DA BASE DE DADOS E DA BASE DE EVENTOS.[cnf]
	   b.[Identifier]
	   --PARTE CARACTERÍSTICA DA BASE DE GRAVAÇÃO DE DADOS .[rec]
	  --,[IdDatum] --
      ,[TimeStamp]
      --,[Quality]
      --,[Value] -- RESERVADO -- VALOR A SER NORMALIZADO
	  , CASE 
			WHEN MAX(Value) OVER (PARTITION BY b.Identifier) - MIN(Value) OVER (PARTITION BY b.Identifier) = 0 THEN Value
			ELSE (Value - MIN(Value) OVER (PARTITION BY b.Identifier))/(MAX(Value) OVER (PARTITION BY b.Identifier) - MIN(Value) OVER (PARTITION BY b.Identifier))
		END AS Valor_Normalizado --GERA O VALOR NORMALIZADO

	  --PARTE CARACTERÍSTICA DA BASE DE EVENTOS(ALARMES, FALHAS, INCIDENTES, ETC..) .[evt]
	  --,[TimeStamp] COLUNA SERIA REDUNDANTE POIS A DE MESMO NOME JÁ FOI CHAMADA NA BASE DE DADOS
      --,NULL AS [IdCategoriesSet]
      --,NULL AS [IdEventAttributesSet]
      --,NULL AS [ErrorUnknownSet]
      --,NULL AS [Text] -- RESERVADO -- SUPRIMIDO
      
	  --PARTE CARACTERÍSTICA DA BASE DE DEFINIÇÃO DE DADOS(NULL PARA EVENTOS) .[cnf]
      --,b.[Identifier] --CHAMADO NO INÍCIO PARA FIGURAR NA PRIMEIRA COLUNA DO RESULTADO DA QUARY
      --,b.[InternalName] -- RESERVADO -- SUPRIMIDO
      --,b.[Name] -- RESERVADO -- SUPRIMIDO
      --,b.[Description] -- RESERVADO -- SUPRIMIDO
      --,b.[SourceAddress] -- RESERVADO -- SUPRIMIDO
      --,b.[Type]
      --,b.[Unit]
      --,b.[LowBound] -- RESERVADO -- SUPRIMIDO
      --,b.[HighBound] -- RESERVADO -- SUPRIMIDO
      --,b.[CorrectionName] -- RESERVADO -- SUPRIMIDO
      --,b.[CorrectionCoeffA] -- RESERVADO -- SUPRIMIDO
      --,b.[CorrectionCoeffB] -- RESERVADO -- SUPRIMIDO
      --,b.[IdCategoriesSet]
      --,b.[IdRecordingConfig]

	  --PARTE CARACTERÍSTICA DA BASE DE DEFINIÇÃO DE EVENTOS('NULL AS' PARA DADOS / b. PARA EVENTOS ) .[cnf]
	  --,b.[Identifier] --DEVE SER COMENTADO PARA DADOS
      --,NULL AS [EventAttribute0Value]
      --,NULL AS [EventAttribute1Value]
      --,NULL AS [EventAttribute2Value]
      --,NULL AS [EventAttribute3Value] --FULL NULL
      --,NULL AS [EventAttribute4Value] --FULL NULL

	  --PARTE COMUM A BASE DE DEFINIÇÃO DE EVENTOS E A BASE DE DADOS.[cnf]
      --,c.[Identifier] --CHAMADO NO INÍCIO PARA FIGURAR NA PRIMEIRA COLUNA DO RESULTADO DA QUARY
      --,c.[Category0Value]
      --,c.[Category1Value]
      --,c.[Category2Value]
      --,c.[Category3Value]
      --,c.[Category4Value]
      --,c.[Category5Value] -- RESERVADO -- SUPRIMIDO
      --,c.[Category6Value]
      --,c.[Category7Value]
      --,c.[Category8Value] --FULL NULL
      --,c.[Category9Value] --FULL NULL

	  --PARTE COMUM A TODAS AS TABELAS .[rec] -- FIM

   FROM [BdD-Storage-Unit].[rec].[DoubleValues]
   LEFT JOIN [BdD-Storage-Unit].[cnf].[DataDefinitions] b ON [idDatum]=b.[Identifier]
   --LEFT JOIN [BdD-Storage-Unit].[cnf].[CategoriesSets] c ON c.[Identifier]=b.[IdCategoriesSet]


UNION ALL

--FloatValues ###

	--PARTE COMUM A TODAS AS TABELAS .[rec] -- INÍCIO
	SELECT
	   --ITEM COMUM DE CLASSIFICAÇÃO DA BASE DE DADOS E DA BASE DE EVENTOS.[cnf]
	   b.[Identifier]
	   --PARTE CARACTERÍSTICA DA BASE DE GRAVAÇÃO DE DADOS .[rec]
	  --,[IdDatum] --
      ,[TimeStamp]
      --,[Quality]
      --,[Value] -- RESERVADO -- VALOR A SER NORMALIZADO
	  , CASE 
			WHEN MAX(Value) OVER (PARTITION BY b.Identifier) - MIN(Value) OVER (PARTITION BY b.Identifier) = 0 THEN Value
			ELSE (Value - MIN(Value) OVER (PARTITION BY b.Identifier))/(MAX(Value) OVER (PARTITION BY b.Identifier) - MIN(Value) OVER (PARTITION BY b.Identifier))
		END AS Valor_Normalizado --GERA O VALOR NORMALIZADO

	  --PARTE CARACTERÍSTICA DA BASE DE EVENTOS(ALARMES, FALHAS, INCIDENTES, ETC..) .[evt]
	  --,[TimeStamp] COLUNA SERIA REDUNDANTE POIS A DE MESMO NOME JÁ FOI CHAMADA NA BASE DE DADOS
      --,NULL AS [IdCategoriesSet]
      --,NULL AS [IdEventAttributesSet]
      --,NULL AS [ErrorUnknownSet]
      --,NULL AS [Text] -- RESERVADO -- SUPRIMIDO
      
	  --PARTE CARACTERÍSTICA DA BASE DE DEFINIÇÃO DE DADOS(NULL PARA EVENTOS) .[cnf]
      --,b.[Identifier] --CHAMADO NO INÍCIO PARA FIGURAR NA PRIMEIRA COLUNA DO RESULTADO DA QUARY
      --,b.[InternalName] -- RESERVADO -- SUPRIMIDO
      --,b.[Name] -- RESERVADO -- SUPRIMIDO
      --,b.[Description] -- RESERVADO -- SUPRIMIDO
      --,b.[SourceAddress] -- RESERVADO -- SUPRIMIDO
      --,b.[Type]
      --,b.[Unit]
      --,b.[LowBound] -- RESERVADO -- SUPRIMIDO
      --,b.[HighBound] -- RESERVADO -- SUPRIMIDO
      --,b.[CorrectionName] -- RESERVADO -- SUPRIMIDO
      --,b.[CorrectionCoeffA] -- RESERVADO -- SUPRIMIDO
      --,b.[CorrectionCoeffB] -- RESERVADO -- SUPRIMIDO
      --,b.[IdCategoriesSet]
      --,b.[IdRecordingConfig]

	  --PARTE CARACTERÍSTICA DA BASE DE DEFINIÇÃO DE EVENTOS('NULL AS' PARA DADOS / b. PARA EVENTOS ) .[cnf]
	  --,b.[Identifier] --DEVE SER COMENTADO PARA DADOS
      --,NULL AS [EventAttribute0Value]
      --,NULL AS [EventAttribute1Value]
      --,NULL AS [EventAttribute2Value]
      --,NULL AS [EventAttribute3Value] --FULL NULL
      --,NULL AS [EventAttribute4Value] --FULL NULL

	  --PARTE COMUM A BASE DE DEFINIÇÃO DE EVENTOS E A BASE DE DADOS.[cnf]
      --,c.[Identifier] --CHAMADO NO INÍCIO PARA FIGURAR NA PRIMEIRA COLUNA DO RESULTADO DA QUARY
      --,c.[Category0Value]
      --,c.[Category1Value]
      --,c.[Category2Value]
      --,c.[Category3Value]
      --,c.[Category4Value]
      --,c.[Category5Value] -- RESERVADO -- SUPRIMIDO
      --,c.[Category6Value]
      --,c.[Category7Value]
      --,c.[Category8Value] --FULL NULL
      --,c.[Category9Value] --FULL NULL

	  --PARTE COMUM A TODAS AS TABELAS .[rec] -- FIM

   FROM [BdD-Storage-Unit].[rec].[FloatValues]
   LEFT JOIN [BdD-Storage-Unit].[cnf].[DataDefinitions] b ON [idDatum]=b.[Identifier]
   --LEFT JOIN [BdD-Storage-Unit].[cnf].[CategoriesSets] c ON c.[Identifier]=b.[IdCategoriesSet]


UNION ALL

--IntegerValues ###

	--PARTE COMUM A TODAS AS TABELAS .[rec] -- INÍCIO
	SELECT
	   --ITEM COMUM DE CLASSIFICAÇÃO DA BASE DE DADOS E DA BASE DE EVENTOS.[cnf]
	   b.[Identifier]
	   --PARTE CARACTERÍSTICA DA BASE DE GRAVAÇÃO DE DADOS .[rec]
	  --,[IdDatum] --
      ,[TimeStamp]
      --,[Quality]
      --,[Value] -- RESERVADO -- VALOR A SER NORMALIZADO
	  , CASE 
			WHEN MAX(Value) OVER (PARTITION BY b.Identifier) - MIN(Value) OVER (PARTITION BY b.Identifier) = 0 THEN Value
			ELSE (Value - MIN(Value) OVER (PARTITION BY b.Identifier))/(MAX(Value) OVER (PARTITION BY b.Identifier) - MIN(Value) OVER (PARTITION BY b.Identifier))
		END AS Valor_Normalizado --GERA O VALOR NORMALIZADO

	  --PARTE CARACTERÍSTICA DA BASE DE EVENTOS(ALARMES, FALHAS, INCIDENTES, ETC..) .[evt]
	  --,[TimeStamp] COLUNA SERIA REDUNDANTE POIS A DE MESMO NOME JÁ FOI CHAMADA NA BASE DE DADOS
      --,NULL AS [IdCategoriesSet]
      --,NULL AS [IdEventAttributesSet]
      --,NULL AS [ErrorUnknownSet]
      --,NULL AS [Text] -- RESERVADO -- SUPRIMIDO
      
	  --PARTE CARACTERÍSTICA DA BASE DE DEFINIÇÃO DE DADOS(NULL PARA EVENTOS) .[cnf]
      --,b.[Identifier] --CHAMADO NO INÍCIO PARA FIGURAR NA PRIMEIRA COLUNA DO RESULTADO DA QUARY
      --,b.[InternalName] -- RESERVADO -- SUPRIMIDO
      --,b.[Name] -- RESERVADO -- SUPRIMIDO
      --,b.[Description] -- RESERVADO -- SUPRIMIDO
      --,b.[SourceAddress] -- RESERVADO -- SUPRIMIDO
      --,b.[Type]
      --,b.[Unit]
      --,b.[LowBound] -- RESERVADO -- SUPRIMIDO
      --,b.[HighBound] -- RESERVADO -- SUPRIMIDO
      --,b.[CorrectionName] -- RESERVADO -- SUPRIMIDO
      --,b.[CorrectionCoeffA] -- RESERVADO -- SUPRIMIDO
      --,b.[CorrectionCoeffB] -- RESERVADO -- SUPRIMIDO
      --,b.[IdCategoriesSet]
      --,b.[IdRecordingConfig]

	  --PARTE CARACTERÍSTICA DA BASE DE DEFINIÇÃO DE EVENTOS('NULL AS' PARA DADOS / b. PARA EVENTOS ) .[cnf]
	  --,b.[Identifier] --DEVE SER COMENTADO PARA DADOS
      --,NULL AS [EventAttribute0Value]
      --,NULL AS [EventAttribute1Value]
      --,NULL AS [EventAttribute2Value]
      --,NULL AS [EventAttribute3Value] --FULL NULL
      --,NULL AS [EventAttribute4Value] --FULL NULL

	  --PARTE COMUM A BASE DE DEFINIÇÃO DE EVENTOS E A BASE DE DADOS.[cnf]
      --,c.[Identifier] --CHAMADO NO INÍCIO PARA FIGURAR NA PRIMEIRA COLUNA DO RESULTADO DA QUARY
      --,c.[Category0Value]
      --,c.[Category1Value]
      --,c.[Category2Value]
      --,c.[Category3Value]
      --,c.[Category4Value]
      --,c.[Category5Value] -- RESERVADO -- SUPRIMIDO
      --,c.[Category6Value]
      --,c.[Category7Value]
      --,c.[Category8Value] --FULL NULL
      --,c.[Category9Value] --FULL NULL

	  --PARTE COMUM A TODAS AS TABELAS .[rec] -- FIM

   FROM [BdD-Storage-Unit].[rec].[IntegerValues]
   LEFT JOIN [BdD-Storage-Unit].[cnf].[DataDefinitions] b ON [idDatum]=b.[Identifier]
   --LEFT JOIN [BdD-Storage-Unit].[cnf].[CategoriesSets] c ON c.[Identifier]=b.[IdCategoriesSet]

ORDER BY [TimeStamp]

UNION ALL

*/

-- EventTexts ###

	--PARTE COMUM A TODAS AS TABELAS .[evt] -- INÍCIO
	SELECT DISTINCT
	   --ITEM COMUM DE CLASSIFICAÇÃO DA BASE DE DADOS E DA BASE DE EVENTOS.[cnf]
	   c.[Identifier]
	   --PARTE CARACTERÍSTICA DA BASE DE GRAVAÇÃO DE DADOS .[rec]
	  --,NULL AS [IdDatum] --
      ,[TimeStamp]
      --,NULL AS [Quality]
      --,NULL AS [Value] -- RESERVADO -- VALOR A SER NORMATIZADO
	  ,CASE 
		WHEN b.[EventAttribute0Value] = 'Alarm' AND b.[EventAttribute2Value]='Appearance' THEN 1
		WHEN b.[EventAttribute0Value] = 'Alarm' AND b.[EventAttribute2Value]='Disappearance' THEN 0
		END
		AS Valor_Normalizado --Valor 2 indica Alarme Aparecendo

	  --PARTE CARACTERÍSTICA DA BASE DE EVENTOS(ALARMES, FALHAS, INCIDENTES, ETC..) .[evt]
	  --,[TimeStamp] COLUNA SERIA REDUNDANTE POIS A DE MESMO NOME JÁ FOI CHAMADA NA BASE DE DADOS
      --,[IdCategoriesSet]
      --,[IdEventAttributesSet]
      --,[ErrorUnknownSet]
      --,[Text] -- RESERVADO -- VALOR A SER NORMATIZADO
      
	  --PARTE CARACTERÍSTICA DA BASE DE DEFINIÇÃO DE DADOS(NULL PARA EVENTOS) .[cnf]
      --,NULL AS [Identifier] --DEVE SER COMENTADO PARA EVENTOS
      --,NULL AS [InternalName] -- RESERVADO -- SUPRIMIDO
      --,NULL AS [Name] -- RESERVADO -- SUPRIMIDO
      --,NULL AS [Description] -- RESERVADO -- SUPRIMIDO
      --,NULL AS [SourceAddress] -- RESERVADO -- SUPRIMIDO
      --,NULL AS [Type]
      --,NULL AS [Unit]
      --,NULL AS [LowBound] -- RESERVADO -- SUPRIMIDO
      --,NULL AS [HighBound] -- RESERVADO -- SUPRIMIDO
      --,NULL AS [CorrectionName] -- RESERVADO -- SUPRIMIDO
      --,NULL AS [CorrectionCoeffA] -- RESERVADO -- SUPRIMIDO
      --,NULL AS [CorrectionCoeffB] -- RESERVADO -- SUPRIMIDO
      --,NULL AS [IdCategoriesSet]
      --,NULL AS [IdRecordingConfig]

	  --PARTE CARACTERÍSTICA DA BASE DE DEFINIÇÃO DE EVENTOS('NULL AS' PARA DADOS / b. PARA EVENTOS ) .[cnf]
	  --,b.[Identifier] --DEVE SER COMENTADO PARA DADOS
      --,b.[EventAttribute0Value]
      --,b.[EventAttribute1Value]
      --,b.[EventAttribute2Value]
      --,b.[EventAttribute3Value] --FULL NULL
      --,b.[EventAttribute4Value] --FULL NULL

	  --PARTE COMUM A BASE DE DEFINIÇÃO DE EVENTOS E A BASE DE DADOS.[cnf]
      --,c.[Identifier] --CHAMADO NO INÍCIO PARA FIGURAR NA PRIMEIRA COLUNA DO RESULTADO DA QUARY
      --,c.[Category0Value]
      --,c.[Category1Value]
      --,c.[Category2Value]
      --,c.[Category3Value]
      --,c.[Category4Value]
      --,c.[Category5Value] -- RESERVADO -- SUPRIMIDO
      --,c.[Category6Value]
      --,c.[Category7Value]
      --,c.[Category8Value] --FULL NULL
      --,c.[Category9Value] --FULL NULL

	  --PARTE COMUM A TODAS AS TABELAS .[rec] -- FIM

   FROM [BdD-Storage-Unit].[evt].[EventTexts]
   LEFT JOIN [BdD-Storage-Unit].[cnf].[EventAttributesSets] b ON [IdEventAttributesSet]=b.[Identifier]
   LEFT JOIN [BdD-Storage-Unit].[cnf].[CategoriesSets] c ON [IdCategoriesSet]=c.[Identifier]

   WHERE b.[EventAttribute0Value]='Alarm' AND (b.[EventAttribute2Value]='Appearance' OR b.[EventAttribute2Value]='Disappearance') --FILTRO PARA PEGAR APENAS ALARMES ENTRANDO E SAINDO (Valor 2 indica Alarme Aparecendo e 3 para desaparecendo)
        AND CAST([TimeStamp] AS datetime2) BETWEEN CAST('2021-04-30 14:41:22' AS datetime2) AND CAST('2021-04-30 14:41:23' AS datetime2)
   ORDER BY [TimeStamp]