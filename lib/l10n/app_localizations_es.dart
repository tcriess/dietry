// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Dietry';

  @override
  String get overviewTitle => 'Resumen';

  @override
  String get addFoodTitle => 'Añadir alimento';

  @override
  String get nutrientCalories => 'Calorías';

  @override
  String get nutrientProtein => 'Proteína';

  @override
  String get nutrientFat => 'Grasa';

  @override
  String get nutrientCarbs => 'Carbohidratos';

  @override
  String get nutrientFiber => 'Fibra';

  @override
  String get nutrientSugar => 'Azúcar';

  @override
  String get nutrientSalt => 'Sal';

  @override
  String get nutrientSaturatedFat => 'Grasas saturadas';

  @override
  String get ofWhichCarbs => 'de los cuales azúcares';

  @override
  String get ofWhichFat => 'de los cuales saturadas';

  @override
  String get satFatExceedsFat => 'No puede superar la grasa total';

  @override
  String get goal => 'Meta';

  @override
  String get consumed => 'Consumido';

  @override
  String get remaining => 'Restante';

  @override
  String get goalReached => 'Objetivo alcanzado';

  @override
  String get today => 'Hoy';

  @override
  String get yesterday => 'Ayer';

  @override
  String get tomorrow => 'Mañana';

  @override
  String get moveOrCopy => 'Mover o copiar';

  @override
  String get copy => 'Copiar';

  @override
  String get move => 'Mover';

  @override
  String get pickDate => 'Elegir fecha…';

  @override
  String get daySectionLabel => 'Día';

  @override
  String get mealSectionLabel => 'Comida';

  @override
  String get entryCopied => 'Entrada copiada';

  @override
  String get entryMoved => 'Entrada movida';

  @override
  String get activityCopied => 'Actividad copiada';

  @override
  String get activityMoved => 'Actividad movida';

  @override
  String get cancel => 'Cancelar';

  @override
  String get save => 'Guardar';

  @override
  String get saving => 'Guardando...';

  @override
  String get delete => 'Eliminar';

  @override
  String get edit => 'Editar';

  @override
  String get add => 'Agregar';

  @override
  String get requiredField => 'Requerido';

  @override
  String errorPrefix(String error) {
    return 'Error: $error';
  }

  @override
  String get previousDay => 'Día Anterior';

  @override
  String get nextDay => 'Día Siguiente';

  @override
  String get loading => 'Cargando...';

  @override
  String get navOverview => 'Resumen';

  @override
  String get navEntries => 'Entradas';

  @override
  String get navActivities => 'Actividades';

  @override
  String get navReports => 'Informes';

  @override
  String get mealBreakfast => 'Desayuno';

  @override
  String get mealLunch => 'Almuerzo';

  @override
  String get mealDinner => 'Cena';

  @override
  String get mealSnack => 'Refrigerio';

  @override
  String get genderMale => 'Masculino';

  @override
  String get genderFemale => 'Femenino';

  @override
  String get activityLevelSedentary => 'Sedentario (Trabajo de oficina)';

  @override
  String get activityLevelLight => 'Ligero (1-3x/semana ejercicio)';

  @override
  String get activityLevelModerate => 'Moderado (3-5x/semana ejercicio)';

  @override
  String get activityLevelActive => 'Activo (6-7x/semana ejercicio)';

  @override
  String get activityLevelVeryActive => 'Muy activo (entrenamiento 2x diario)';

  @override
  String get activityDailySedentary => 'Mayormente sentado (p. ej. oficina)';

  @override
  String get activityDailyLight => 'En parte de pie o caminando';

  @override
  String get activityDailyModerate =>
      'Mucho tiempo de pie (p. ej. enfermería, hostelería)';

  @override
  String get activityDailyActive => 'Trabajo físico (p. ej. oficios)';

  @override
  String get activityDailyVeryActive =>
      'Trabajo físico pesado (p. ej. construcción)';

  @override
  String get weightGoalLose => 'Perder Peso (0.5 kg/semana)';

  @override
  String get weightGoalMaintain => 'Mantener Peso';

  @override
  String get weightGoalGain => 'Aumentar Peso (Construir músculo)';

  @override
  String get caloriesBurned => 'Quemado';

  @override
  String get netCalories => 'Neto';

  @override
  String get date => 'Fecha';

  @override
  String get noGoalTitle => 'Sin Objetivo Nutricional';

  @override
  String get noGoalMessage =>
      'Crea tu primer objetivo nutricional para seguir tu progreso.';

  @override
  String get createGoal => 'Crear Objetivo Nutricional';

  @override
  String get entriesTitle => 'Entradas';

  @override
  String get entriesEmpty => 'Sin entradas';

  @override
  String get entriesEmptyHint => '¡Agrega tu primera comida!';

  @override
  String get deleteEntryTitle => '¿Eliminar Entrada?';

  @override
  String deleteEntryConfirm(String name) {
    return '¿Realmente quieres eliminar \"$name\"?';
  }

  @override
  String get entryDeleted => 'Entrada eliminada';

  @override
  String get mealTemplateReplaceTitle => '¿Reemplazar las entradas?';

  @override
  String mealTemplateReplaceBody(int count, String name) {
    return '$count entradas se convierten en una porción de \"$name\". Los valores nutricionales del día no cambian.';
  }

  @override
  String get mealTemplateReplaceConfirm => 'Reemplazar';

  @override
  String get mealTemplateReplaceKeep => 'Mantener';

  @override
  String get mealTemplateReplaced => 'Entradas reemplazadas por la plantilla';

  @override
  String get mealTemplateFromEntries => 'Guardar como plantilla';

  @override
  String get mealTemplateFromEntriesTooltip =>
      'Selecciona entradas y guárdalas como plantilla de comida';

  @override
  String mealTemplateSelectionCount(int count) {
    return '$count seleccionadas';
  }

  @override
  String get mealTemplateSelectionEmpty => 'Nada seleccionado';

  @override
  String repeatYesterdaysMeal(String meal) {
    return 'Repetir $meal de ayer';
  }

  @override
  String repeatTodaysMeal(String meal) {
    return 'Repetir $meal de hoy';
  }

  @override
  String get repeatSelectTitle => 'Selecciona los elementos a repetir';

  @override
  String repeatSelectedCount(int count) {
    return 'Repetir ($count)';
  }

  @override
  String get selectAll => 'Seleccionar todo';

  @override
  String get deselectAll => 'Deseleccionar todo';

  @override
  String get myFoods => 'Mis Alimentos';

  @override
  String get addEntry => 'Registrar Alimento';

  @override
  String get mealTemplates => 'Plantillas de Comidas';

  @override
  String get activitiesTitle => 'Actividades';

  @override
  String get activitiesEmpty => 'Sin Actividades';

  @override
  String get activitiesEmptyHint => '¡Agrega tu primera actividad!';

  @override
  String get deleteActivityTitle => '¿Eliminar Actividad?';

  @override
  String deleteActivityConfirm(String name) {
    return '¿Realmente quieres eliminar \"$name\"?';
  }

  @override
  String get activityDeleted => 'Actividad eliminada';

  @override
  String get addActivity => 'Agregar Actividad';

  @override
  String get myActivities => 'Mis Actividades';

  @override
  String get activityQuickAdd => 'Añadir actividad rápida';

  @override
  String importHealthConnect(String healthApp) {
    return 'Importar de $healthApp';
  }

  @override
  String get healthConnectImporting => 'Importando actividades...';

  @override
  String get healthConnectNoResults => 'No se encontraron nuevas actividades';

  @override
  String healthConnectSuccess(int count) {
    return '$count actividades importadas';
  }

  @override
  String healthConnectError(String error) {
    return 'Error en la importación: $error';
  }

  @override
  String healthConnectUnavailable(String healthApp) {
    return '$healthApp no disponible en este dispositivo';
  }

  @override
  String healthConnectSuccessBody(int count) {
    return '$count mediciones importadas';
  }

  @override
  String get healthConnectImportingBody => 'Importando mediciones...';

  @override
  String get healthConnectNoResultsBody =>
      'No se encontraron nuevas mediciones';

  @override
  String get dataSourcesTitle => 'Fuentes de datos';

  @override
  String healthConnectToggleTitle(String healthApp) {
    return 'Importación de $healthApp';
  }

  @override
  String get healthConnectToggleSubtitle =>
      'Trae actividades y mediciones corporales al actualizar.';

  @override
  String get addFoodScreenTitle => 'Registrar Alimento';

  @override
  String get searchHint => 'p.ej., Manzana, Arroz, Pollo...';

  @override
  String get onlineSearch => 'Búsqueda en Línea';

  @override
  String get myDatabase => 'Mi Base de Datos';

  @override
  String get amount => 'Cantidad';

  @override
  String get unit => 'Unidad';

  @override
  String get cookedCalibrateTitle => 'Medir factor de cocción';

  @override
  String get cookedCalibrateIntro =>
      '¿Cuánto resulta de este alimento al cocinarlo? Mídelo una vez y a partir de entonces se usará tu propio factor.';

  @override
  String get cookedCalibrateRaw => 'Pesado crudo/seco (g)';

  @override
  String get cookedCalibrateCooked => 'Pesado cocido (g)';

  @override
  String cookedCalibrateResult(String factor, String fallback) {
    return 'Factor $factor (predeterminado: $fallback)';
  }

  @override
  String get cookedCalibrateOpen => 'Medir factor de cocción…';

  @override
  String get cookedCalibrateSaved => 'Factor de cocción guardado';

  @override
  String get cookedCalibrateFailed => 'No se pudo guardar el factor de cocción';

  @override
  String get cookedCalibrateReset => 'Restablecer al predeterminado';

  @override
  String get cookedFactorOwn => 'tu factor';

  @override
  String get cookedNudgeText =>
      'Los valores corresponden al producto crudo/seco.';

  @override
  String get cookedNudgeAction => '¿Lo pesaste cocido?';

  @override
  String get unitGramsRaw => 'g (crudo/seco)';

  @override
  String get unitGramsCooked => 'g (cocido)';

  @override
  String cookedHintRaw(String grams) {
    return '≈ $grams g crudo';
  }

  @override
  String get mealType => 'Comida';

  @override
  String get manualEntry => 'Manual';

  @override
  String get useFood => 'Usar';

  @override
  String get saveToDatabase => 'Agregar a la Base de Datos';

  @override
  String get entrySaved => '¡Entrada guardada!';

  @override
  String get foodDatabaseEmpty => 'Aún no hay alimentos propios';

  @override
  String get searchEnterHint => 'Presiona Enter para buscar';

  @override
  String get caloriesLabel => 'Calorías';

  @override
  String get proteinLabel => 'Proteína';

  @override
  String get fatLabel => 'Grasa';

  @override
  String get carbsLabel => 'Carbohidratos';

  @override
  String get foodDatabaseTitle => 'Mis Alimentos';

  @override
  String foodAdded(String name) {
    return '\"$name\" agregado';
  }

  @override
  String foodUpdated(String name) {
    return '\"$name\" actualizado';
  }

  @override
  String get foodDeleted => 'Eliminado';

  @override
  String get deleteFoodTitle => '¿Eliminar Alimento?';

  @override
  String deleteFoodConfirm(String name) {
    return '\"$name\" se eliminará permanentemente. Las entradas existentes se conservan.';
  }

  @override
  String get foodName => 'Nombre';

  @override
  String get foodCaloriesPer100 => 'Calorías (kcal/100g)';

  @override
  String get foodProteinPer100 => 'Proteína (g/100g)';

  @override
  String get foodFatPer100 => 'Grasa (g/100g)';

  @override
  String get foodCarbsPer100 => 'Carbohidratos (g/100g)';

  @override
  String get foodCategory => 'Categoría (opcional)';

  @override
  String get foodBrand => 'Marca (opcional)';

  @override
  String get foodPortionsTitle => 'Tamaños de Porción';

  @override
  String get foodPortionsEmpty =>
      'Sin porciones definidas – siempre ingresa en g/ml';

  @override
  String get portionAddNew => '+ Nuevo tamaño de porción …';

  @override
  String get portionAddTitle => 'Nuevo tamaño de porción';

  @override
  String get portionNameLabel => 'Nombre';

  @override
  String get portionNameHint => 'p. ej. 1 barrita';

  @override
  String get portionAmountLabel => 'Cantidad por porción';

  @override
  String get portionNameRequired => 'Introduce un nombre';

  @override
  String get portionAmountInvalid => 'Introduce una cantidad mayor que 0';

  @override
  String get portionNameDuplicate =>
      'Este alimento ya tiene una porción con ese nombre';

  @override
  String get portionNameReserved =>
      '«g», «ml» y «g (cocido)» son unidades fijas: elige otro nombre';

  @override
  String portionSaved(Object name) {
    return 'Tamaño de porción «$name» guardado';
  }

  @override
  String get portionSaveFailed => 'No se pudo guardar el tamaño de porción';

  @override
  String portionCopiedToOwn(Object name) {
    return '«$name» se copió a tus propios alimentos';
  }

  @override
  String get portionRebaseLabel =>
      'Los valores nutricionales son para esta cantidad';

  @override
  String portionRebaseHint(Object current, Object rebased) {
    return '$current kcal pasa a $rebased kcal por 100 g';
  }

  @override
  String get portionRebased => 'Valores recalculados por 100 g';

  @override
  String nutritionPer100Summary(
      Object calories, Object carbs, Object fat, Object protein, Object unit) {
    return '$calories kcal · P $protein · G $fat · HC $carbs por 100 $unit';
  }

  @override
  String get foodValuesImpossible =>
      'Los valores en línea son imposibles (más de 100 g de macros o más de 950 kcal por 100 g): compruébalos con el envase.';

  @override
  String get foodValuesEnergyMismatch =>
      'Las calorías y los macros en línea no cuadran: compruébalos con el envase.';

  @override
  String get foodPublic => 'Visible para todos los usuarios';

  @override
  String get foodPublicOn => 'Todos pueden encontrar este alimento';

  @override
  String get foodPublicOff => 'Solo tú ves esta entrada';

  @override
  String get foodIsLiquid => 'Alimento líquido';

  @override
  String get foodIsLiquidHint =>
      'La cantidad cuenta para la ingesta diaria de agua';

  @override
  String get newFood => 'Nuevo Alimento';

  @override
  String get nutritionPer100 => 'Valores nutricionales por 100g';

  @override
  String get statusPublic => 'Público';

  @override
  String get statusPending => 'Pendiente';

  @override
  String get editEntryTitle => 'Editar Entrada';

  @override
  String get entryUpdated => '¡Cambios guardados!';

  @override
  String get profileTitle => 'Perfil';

  @override
  String get profileDataTitle => 'Datos de Perfil';

  @override
  String get profileDataEmpty => 'Perfil aún no configurado';

  @override
  String get setupProfile => 'Configurar Perfil';

  @override
  String get editProfile => 'Editar Perfil';

  @override
  String get goalCardTitle => 'Objetivo Nutricional';

  @override
  String get goalEmpty => 'Sin objetivo nutricional';

  @override
  String get createGoalButton => 'Crear Objetivo';

  @override
  String get adjustGoal => 'Ajustar Objetivo';

  @override
  String get measurementTitle => 'Medida Actual';

  @override
  String get measurementEmpty => 'Sin medida registrada';

  @override
  String get addWeight => 'Ingresar Peso';

  @override
  String get weight => 'Peso';

  @override
  String get height => 'Altura';

  @override
  String get birthdate => 'Fecha de Nacimiento';

  @override
  String ageYears(int age) {
    return '$age años';
  }

  @override
  String get gender => 'Género';

  @override
  String get activityLevelLabel => 'Nivel de Actividad';

  @override
  String get weightGoalLabel => 'Objetivo de Peso';

  @override
  String get bodyFat => 'Grasa Corporal';

  @override
  String get muscleMass => 'Masa Muscular';

  @override
  String get waist => 'Circunferencia de Cintura';

  @override
  String get weightProgress => 'Progreso de Peso';

  @override
  String get rangeMonth1 => '1 Mes';

  @override
  String get rangeMonths3 => '3 Meses';

  @override
  String get rangeMonths6 => '6 Meses';

  @override
  String get rangeYear1 => '1 Año';

  @override
  String get rangeAll => 'Todo';

  @override
  String get deleteMeasurementTitle => '¿Eliminar Medida?';

  @override
  String deleteMeasurementConfirm(String date) {
    return '¿Eliminar medida del $date?';
  }

  @override
  String get measurementDeleted => 'Medida eliminada';

  @override
  String get profileInfoText =>
      'Tus datos se utilizan para recomendaciones personalizadas.';

  @override
  String measurementsSection(int count) {
    return 'Medidas ($count)';
  }

  @override
  String get latestBadge => 'Actual';

  @override
  String get profileSetupTitle => 'Configurar Perfil';

  @override
  String get profileEditTitle => 'Editar Perfil';

  @override
  String get birthdateRequired => 'Por favor selecciona fecha de nacimiento';

  @override
  String get heightLabel => 'Altura *';

  @override
  String get heightInvalid => 'Altura inválida (100-250cm)';

  @override
  String get genderLabel => 'Género';

  @override
  String get activityLevelFieldLabel => 'Nivel de Actividad';

  @override
  String get weightGoalFieldLabel => 'Objetivo de Peso';

  @override
  String get profileSaved => '¡Perfil guardado!';

  @override
  String get addMeasurementTitle => 'Ingresar Medida';

  @override
  String get editMeasurementTitle => 'Editar Medida';

  @override
  String get measurementDate => 'Fecha de Medida';

  @override
  String get weightRequired => 'Por favor ingresa peso';

  @override
  String get weightInvalid => 'Peso inválido (30-300kg)';

  @override
  String get bodyFatOptional => 'Grasa Corporal (opcional)';

  @override
  String get bodyFatInvalid => 'Inválido (0-50%)';

  @override
  String get muscleOptional => 'Masa Muscular (opcional)';

  @override
  String get waistOptional => 'Circunferencia de Cintura (opcional)';

  @override
  String get notesOptional => 'Notas (opcional)';

  @override
  String get notesHint =>
      'p.ej., en ayunas por la mañana, después del ejercicio...';

  @override
  String get measurementSaved => '¡Medida guardada!';

  @override
  String get advancedOptional => 'Avanzado (opcional)';

  @override
  String get goalRecTitle => 'Calcular objetivo nutricional';

  @override
  String get recalculateGoal => 'Recalcular objetivo';

  @override
  String get bodyDataTitle => 'Tus Datos Corporales';

  @override
  String get weightLabel => 'Peso';

  @override
  String get weightInvalidRec => 'Por favor ingresa peso válido (30-300 kg)';

  @override
  String get heightRecLabel => 'Altura';

  @override
  String get heightRecInvalid => 'Por favor ingresa altura válida (100-250 cm)';

  @override
  String get birthdateLabel => 'Fecha de Nacimiento';

  @override
  String get birthdateSelect => 'Selecciona fecha';

  @override
  String birthdateDisplay(String date, int age) {
    return '$date  ($age años)';
  }

  @override
  String get birthdateSelectSnackbar =>
      'Por favor selecciona fecha de nacimiento';

  @override
  String get genderRecLabel => 'Género';

  @override
  String get activitySectionTitle => 'Tu Actividad';

  @override
  String get activityRecLabel => 'Nivel de Actividad';

  @override
  String get goalSectionTitle => 'Tu Objetivo';

  @override
  String get weightGoalRecLabel => 'Objetivo de Peso';

  @override
  String get calculateButton => 'Calcular Recomendación';

  @override
  String get recalculateButton => 'Recalcular';

  @override
  String get calculating => 'Calculando...';

  @override
  String get trackingMethodRecLabel => 'Método de seguimiento';

  @override
  String get recommendationTitle => 'Tu Recomendación';

  @override
  String trackingMethodLabel(String method) {
    return 'Método de seguimiento: $method';
  }

  @override
  String get bmrLabel => 'Tasa Metabólica Basal (TMB):';

  @override
  String get tdeeLabel => 'Gasto Energético Diario Total (TDEE):';

  @override
  String get targetCalories => 'Calorías Objetivo:';

  @override
  String get macronutrients => 'Macronutrientes';

  @override
  String get saveAsGoal => 'Guardar como Objetivo';

  @override
  String get saveBodyData => 'Guardar datos corporales para seguimiento';

  @override
  String get goalSaved => '¡Objetivo y datos corporales guardados!';

  @override
  String get goalSavedOnly => '¡Objetivo guardado!';

  @override
  String get goalSavedDialogTitle => '¡Objetivo Guardado!';

  @override
  String get goalSavedDialogContent =>
      'Tu objetivo nutricional ha sido guardado con éxito.';

  @override
  String goalTargetLine(int calories) {
    return 'Objetivo: $calories kcal/día';
  }

  @override
  String get toOverview => 'A la Descripción';

  @override
  String get personalizedRecTitle => 'Recomendación Personalizada';

  @override
  String get personalizedRecDesc =>
      'Basado en tus datos corporales calculamos tus necesidades calóricas individuales y recomendaciones de macronutrientes.';

  @override
  String get goalExplainLose =>
      'Con un déficit de ~500 kcal/día puedes perder aproximadamente 0.5 kg por semana.';

  @override
  String get goalExplainMaintain =>
      'Esta cantidad de calorías debería mantener tu peso actual.';

  @override
  String get goalExplainGain =>
      'Con un excedente de ~300 kcal/día puedes construir masa muscular de forma saludable.';

  @override
  String get trackingChooseTitle => 'Elegir Método de Seguimiento';

  @override
  String get trackingHowToTrack => '¿Cómo deseas hacer seguimiento?';

  @override
  String get trackingDescription =>
      'Elige el método que mejor se adapte a tu estilo de vida. Puedes cambiarlo en cualquier momento.';

  @override
  String get trackingRecommendedForYou => 'Tu Recomendación';

  @override
  String get trackingWhatToTrack => '¿Qué deberías hacer seguimiento?';

  @override
  String get trackingUseMethod => 'Usar Este Método';

  @override
  String get trackingMethodBmrOnlyName => 'Metabolismo basal + registrar todo';

  @override
  String get trackingMethodBmrOnlyShort =>
      'Objetivo = metabolismo basal, registra todo movimiento';

  @override
  String get trackingMethodBmrOnlyDetail =>
      'Tu objetivo de calorías es solo tu metabolismo basal: lo que tu cuerpo gasta en reposo total. Todo lo demás debes registrarlo como actividad, incluso caminar y las tareas domésticas. Estar de pie, sentado o la digestión apenas se pueden registrar, así que el objetivo suele quedar algo por debajo de lo que realmente necesitas.';

  @override
  String get trackingMethodBmrOnlyRecommended =>
      'Adecuado si:\n• un monitor de actividad registra todo tu día\n• quieres planificar de forma conservadora';

  @override
  String get trackingMethodBmrOnlyActivityHint =>
      'No se usa con este método: tu movimiento proviene de las actividades que registras.';

  @override
  String trackingMethodBmrOnlyTrackingGuideline(String healthApp) {
    return '✅ Registra: todo movimiento\n• Paseos y trayectos a pie\n• Deporte\n• Tareas domésticas y jardinería\n\nLo más fácil es con un monitor de actividad vía $healthApp.';
  }

  @override
  String get trackingMethodTdeeCompleteName => 'Todo incluido';

  @override
  String get trackingMethodTdeeCompleteShort =>
      'Vida diaria y deporte incluidos';

  @override
  String get trackingMethodTdeeCompleteDetail =>
      'Tu objetivo de calorías es tu gasto total estimado: metabolismo basal × nivel de actividad. Elige el nivel según una semana típica, deporte incluido. No registres tu entrenamiento habitual o contará dos veces; solo excepciones como una excursión de todo el día.';

  @override
  String get trackingMethodTdeeCompleteRecommended =>
      'Adecuado si:\n• tus semanas son parecidas\n• quieres registrar lo menos posible';

  @override
  String get trackingMethodTdeeCompleteActivityHint =>
      'Todo tu movimiento en una semana típica, deporte incluido.';

  @override
  String get trackingMethodTdeeCompleteTrackingGuideline =>
      '✅ Registra: solo excepciones\n• Excursión o ruta en bici de todo el día\n• Competición, maratón\n\n❌ No registres: entrenamiento habitual ni movimiento diario; ambos ya están en el objetivo.';

  @override
  String get trackingMethodTdeeHybridName =>
      'Vida diaria incluida + registrar deporte';

  @override
  String get trackingMethodTdeeHybridShort =>
      'La vida diaria está incluida, registras el deporte';

  @override
  String get trackingMethodTdeeHybridDetail =>
      'Tu objetivo de calorías es tu gasto en la vida diaria sin deporte: metabolismo basal × nivel de actividad. Elige el nivel solo según tu trabajo y tu rutina. Registra cada entrenamiento como actividad; aumenta tu presupuesto de ese día.';

  @override
  String get trackingMethodTdeeHybridRecommended =>
      'Adecuado si:\n• tu entrenamiento varía de una semana a otra\n• ya registras tus entrenamientos (p. ej. reloj inteligente)';

  @override
  String get trackingMethodTdeeHybridActivityHint =>
      'Solo trabajo y rutina diaria: no cuentes el deporte, lo registras aparte.';

  @override
  String get trackingMethodTdeeHybridTrackingGuideline =>
      '✅ Registra: cada entrenamiento\n• Fuerza, correr, ciclismo, natación\n• Clases deportivas\n\n❌ No registres: movimiento diario como ir al trabajo, compras o tareas domésticas; eso está en el nivel de actividad.';

  @override
  String get appSubtitle => 'Tu diario de nutrición personal';

  @override
  String get featureTrackTitle => 'Seguimiento de Calorías y Macros';

  @override
  String get featureTrackSubtitle => 'Registra y analiza comidas fácilmente';

  @override
  String get featureDatabaseTitle => 'Gran Base de Datos de Alimentos';

  @override
  String get featureDatabaseSubtitle =>
      'Open Food Facts, USDA y entradas propias';

  @override
  String get featureActivitiesTitle => 'Registrar Actividades';

  @override
  String get featureActivitiesSubtitle =>
      'Deporte y ejercicio en el balance diario';

  @override
  String get featureGoalsTitle => 'Objetivos Individuales';

  @override
  String get featureGoalsSubtitle =>
      'Recomendaciones basadas en tus datos corporales';

  @override
  String get loginWithGoogle => 'Iniciar sesión con Google';

  @override
  String get loginWithApple => 'Iniciar sesión con Apple';

  @override
  String get orContinueWith => 'O continuar con';

  @override
  String get loginWithEmail => 'Iniciar sesión con correo';

  @override
  String get signUpWithEmail => 'Registrarse';

  @override
  String get emailLabel => 'Correo electrónico';

  @override
  String get passwordLabel => 'Contraseña';

  @override
  String get nameOptionalLabel => 'Nombre (opcional)';

  @override
  String get passwordTooShort =>
      'Contraseña demasiado corta (mín. 8 caracteres)';

  @override
  String get alreadyHaveAccount => '¿Ya tienes cuenta? Iniciar sesión';

  @override
  String get noAccount => '¿Sin cuenta? Registrarse';

  @override
  String get signUpSuccess => '¡Registro exitoso!';

  @override
  String get privacyNote =>
      'Al iniciar sesión aceptas nuestra política de privacidad. Tus datos se almacenan de forma segura y no se comparten.';

  @override
  String get impressumLink => 'Aviso Legal y Privacidad';

  @override
  String loginFailed(String error) {
    return 'Error de inicio de sesión: $error';
  }

  @override
  String get continueAsGuest => 'Continuar como Invitado';

  @override
  String get guestModeNote =>
      'Tus datos se almacenan localmente solo en este dispositivo. ¡No se necesita cuenta!';

  @override
  String get guestModeError => 'Error al activar modo invitado';

  @override
  String get guestModeSignIn => 'Inicia sesión para sincronizar';

  @override
  String get infoTitle => 'Info y Aviso Legal';

  @override
  String get infoImpressumSection => 'Aviso Legal';

  @override
  String get infoPrivacySection => 'Privacidad';

  @override
  String get infoExternalServices => 'Servicios Externos y Fuentes de Datos';

  @override
  String get infoOpenSource => 'Bibliotecas de Código Abierto';

  @override
  String get infoDisclaimerSection => 'Descargo de Responsabilidad';

  @override
  String infoVersion(String version) {
    return 'Versión $version';
  }

  @override
  String get infoDisclaimerText =>
      'Las recomendaciones nutricionales y los cálculos de calorías en esta aplicación se basan en fórmulas científicas y sirven solo como orientación. No reemplazan el asesoramiento profesional nutricional o médico.';

  @override
  String get infoTmgNotice => 'Información según § 5 TMG';

  @override
  String get infoContact => 'Contacto';

  @override
  String get infoEmail => 'Email: info@dietry.de';

  @override
  String get infoResponsible =>
      'Responsable del contenido según § 55 párr. 2 RStV: Thorsten Rieß (dirección como arriba)';

  @override
  String get infoDataStoredTitle => '¿Qué datos se almacenan?';

  @override
  String get infoDataGoogleAccount =>
      'Datos de cuenta (email, nombre) para la autenticación';

  @override
  String get infoDataBody =>
      'Datos corporales (peso, altura, fecha de nacimiento, género)';

  @override
  String get infoDataMeals =>
      'Registros de comidas y base de datos de alimentos';

  @override
  String get infoDataActivities => 'Actividades y objetivos nutricionales';

  @override
  String get infoDataStorageText =>
      'Todos los datos se almacenan en una base de datos segura (Neon PostgreSQL). No se comparten datos con terceros. La autenticación se realiza mediante Neon Auth (Google OAuth 2.0 o correo/contraseña).';

  @override
  String get infoDataDeletion =>
      'Los datos pueden eliminarse en cualquier momento borrando la cuenta.';

  @override
  String get infoOpenSourceText =>
      'Esta aplicación fue desarrollada con Flutter y utiliza los siguientes paquetes:';

  @override
  String get infoOffDescription =>
      'Base de datos mundial de alimentos para información nutricional. Los datos están disponibles bajo la Open Database License (ODbL).';

  @override
  String get infoUsdaDescription =>
      'Base de datos de nutrientes alimentarios del Departamento de Agricultura de EE. UU.';

  @override
  String get infoBlsName => 'Bundeslebensmittelschlüssel 4.0 (BLS)';

  @override
  String get infoBlsDescription =>
      'Base de datos nacional alemana de composición de alimentos publicada por el Max Rubner-Institut (MRI) y el Ministerio Federal de Alimentación y Agricultura de Alemania.';

  @override
  String get infoBlsLicense => '© Max Rubner-Institut / BMEL';

  @override
  String get infoNeonName => 'Neon (Base de datos y autenticación)';

  @override
  String get infoNeonDescription =>
      'Base de datos PostgreSQL sin servidor y servicio de autenticación OAuth 2.0.';

  @override
  String get infoNeonLicense => 'Servicio propietario';

  @override
  String get infoGoogleDescription =>
      'Autenticación opcional mediante cuenta de Google. Solo se transmiten la dirección de correo electrónico y el nombre.';

  @override
  String get infoNrvName =>
      'Valores de Referencia de Nutrientes de la UE (NRV)';

  @override
  String get infoNrvDescription =>
      'Las recomendaciones diarias de micronutrientes se basan en los Valores de Referencia de Nutrientes (NRV) según el Reglamento (UE) n.º 1169/2011 del Parlamento Europeo y del Consejo.';

  @override
  String get infoNrvLicense => 'Reglamento (UE) n.º 1169/2011';

  @override
  String get cannotNavigateToFuture => 'No puedes navegar al futuro';

  @override
  String noGoalForDate(String date) {
    return 'No hay objetivo nutricional para $date';
  }

  @override
  String get infoCopyright => '© 2025 Thorsten Rieß · dietry.de';

  @override
  String get offlineMode =>
      'Sin conexión – los cambios se sincronizarán al restaurar la conexión';

  @override
  String get pendingSyncCount => 'cambios pendientes de sincronización';

  @override
  String get syncNow => 'Sincronizar';

  @override
  String get sessionExpired => 'Sesión caducada – inicia sesión de nuevo';

  @override
  String get signInAgain => 'Iniciar sesión';

  @override
  String get refreshTooltip => 'Actualizar';

  @override
  String get appBarTitle => 'Dietry';

  @override
  String get profileTooltip => 'Perfil';

  @override
  String get infoTooltip => 'Info y Aviso Legal';

  @override
  String get userManual => 'Manual del usuario';

  @override
  String get languageTooltip => 'Cambiar idioma';

  @override
  String get themeTooltip => 'Cambiar tema';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get logoutTooltip => 'Cerrar sesión';

  @override
  String get accountSectionTitle => 'Cuenta y datos';

  @override
  String get exportDataButton => 'Exportar datos';

  @override
  String get exportDataDescription =>
      'Descargar todas tus entradas como archivos CSV';

  @override
  String get deleteAccountButton => 'Eliminar cuenta';

  @override
  String get deleteAccountDescription =>
      'Eliminar permanentemente todos tus datos y cerrar sesión';

  @override
  String get deleteAccountConfirmTitle => '¿Realmente eliminar la cuenta?';

  @override
  String get deleteAccountConfirmText =>
      'Todas tus entradas de alimentos, actividades, mediciones corporales y objetivos se eliminarán permanentemente. Esta acción no se puede deshacer.';

  @override
  String get deleteAccountConfirmButton => 'Eliminar permanentemente';

  @override
  String get deleteAccountCredentialsHint =>
      'Nota: Debido a las limitaciones actuales del proveedor de autenticación (Neon Auth), tus credenciales de inicio de sesión no pueden eliminarse automáticamente junto con tus datos. Contacta con el soporte si también necesitas que se eliminen.';

  @override
  String get deleteAccountSuccess => 'Todos los datos han sido eliminados.';

  @override
  String get exportDataSuccess => 'Exportación exitosa';

  @override
  String exportDataError(String error) {
    return 'Error en la exportación: $error';
  }

  @override
  String deleteAccountError(String error) {
    return 'Error al eliminar: $error';
  }

  @override
  String get emailVerificationTitle => '¡Confirma tu correo electrónico!';

  @override
  String emailVerificationBody(String email) {
    return 'Hemos enviado un enlace de confirmación a $email. Haz clic en él para activar tu cuenta e inicia sesión.';
  }

  @override
  String get emailVerificationBack => 'Volver al inicio de sesión';

  @override
  String get forgotPassword => '¿Olvidaste tu contraseña?';

  @override
  String get resetPasswordTitle => 'Restablecer contraseña';

  @override
  String get sendResetLink => 'Enviar enlace';

  @override
  String get resetLinkSent => '¡Enlace enviado!';

  @override
  String resetLinkSentBody(String email) {
    return 'Hemos enviado un enlace de restablecimiento de contraseña a $email.';
  }

  @override
  String get waterTitle => 'Ingesta de agua';

  @override
  String waterGoalLabel(int amount) {
    return 'Objetivo: $amount ml';
  }

  @override
  String get waterAdd => 'Agregar agua';

  @override
  String get waterRemove => 'Quitar agua';

  @override
  String get devBannerText =>
      '⚠️ Versión preliminar · Base de datos de desarrollo · Los datos no se guardan permanentemente';

  @override
  String get guestModeBannerText =>
      '👤 Modo invitado · Datos almacenados localmente · Inicia sesión para sincronizar';

  @override
  String get waterGoalFieldLabel => 'Objetivo de agua';

  @override
  String get waterGoalFieldHint =>
      'Recomendación: aprox. 25 ml por kg de peso corporal (solo bebidas)';

  @override
  String waterGoalRecommended(int amount) {
    return 'Recomendado: $amount ml (solo bebidas)';
  }

  @override
  String get useRecommendation => 'Usar recomendación';

  @override
  String get waterReminderTitle => 'Recordatorios de agua';

  @override
  String get waterReminderSubtitle => 'Recordar beber agua cada 4 horas';

  @override
  String get foodLogReminderTitle => 'Recordatorio de comidas';

  @override
  String get foodLogReminderSubtitle =>
      'Avisar por la tarde si aún no se ha registrado nada';

  @override
  String get waterFromFood => 'de alimentos';

  @override
  String get waterManual => 'manual';

  @override
  String get cheatDayTitle => 'Día Trampa';

  @override
  String get cheatDayBanner =>
      '¡Día trampa! Disfrútalo — excluido de los informes.';

  @override
  String get markAsCheatDay => 'Día Trampa';

  @override
  String get cheatDayMarked => 'Día trampa marcado ✓';

  @override
  String get cheatDayRemoved => 'Día trampa eliminado';

  @override
  String get closeDay => 'Cerrar día';

  @override
  String get dayClosedBanner => 'Día cerrado. Reábrelo para hacer cambios.';

  @override
  String get reopenDay => 'Reabrir';

  @override
  String get dayClosedSnack => 'Día cerrado 🔒';

  @override
  String get dayReopenedSnack => 'Día reabierto';

  @override
  String get autoCloseDaysTitle => 'Cerrar días automáticamente';

  @override
  String get autoCloseDaysSubtitle =>
      'Cierra un día cuando ha terminado el día siguiente';

  @override
  String get moveTargetDayClosed => 'Este día está cerrado.';

  @override
  String cheatDayMonthlyNudge(int count) {
    return 'Has tenido $count días trampa este mes. ¡Sin problema, sin juicios!';
  }

  @override
  String get holidaysTitle => 'Vacaciones';

  @override
  String get holidaysProfileSubtitle => 'Planifica varios días libres seguidos';

  @override
  String get holidaysEmpty => 'Aún no hay vacaciones planificadas';

  @override
  String get holidaysEmptyHint =>
      'Elige un intervalo de fechas: cada día contará como día libre, también en el futuro.';

  @override
  String get holidayAdd => 'Añadir vacaciones';

  @override
  String get holidayUnnamed => 'Vacaciones';

  @override
  String get holidayNameLabel => 'Nombre (opcional)';

  @override
  String get holidayNameHint => 'p. ej. Vacaciones de verano';

  @override
  String holidayDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días',
      one: '1 día',
    );
    return '$_temp0';
  }

  @override
  String holidayCreated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días libres creados',
      one: '1 día libre creado',
    );
    return '$_temp0';
  }

  @override
  String get holidayDeleted => 'Vacaciones eliminadas';

  @override
  String get holidayDeleteTitle => '¿Eliminar las vacaciones?';

  @override
  String get holidayDeleteMessage =>
      'Todos los días de estas vacaciones dejarán de estar marcados como día libre.';

  @override
  String get holidayRename => 'Cambiar nombre';

  @override
  String get holidaySectionCurrent => 'En curso';

  @override
  String get holidaySectionUpcoming => 'Planificadas';

  @override
  String get holidaySectionPast => 'Pasadas';

  @override
  String get holidayHasGaps => 'algunos días eliminados';

  @override
  String holidayBanner(String name) {
    return '$name: día libre, no cuenta en los informes.';
  }

  @override
  String get holidayLoadError => 'No se pudieron cargar las vacaciones';

  @override
  String get holidaySaveError => 'No se pudieron guardar las vacaciones';

  @override
  String get holidayFromCalendar => 'Desde el calendario';

  @override
  String get holidayCalendarTitle => 'Elegir una entrada del calendario';

  @override
  String get holidayCalendarHint =>
      'Solo se muestran las entradas de día completo. Puedes ajustar las fechas antes de guardar.';

  @override
  String get holidayCalendarEmpty =>
      'No se han encontrado entradas de día completo en tus calendarios.';

  @override
  String get holidayCalendarDenied =>
      'Sin acceso al calendario no se pueden leer las entradas. Puedes concederlo en los ajustes del sistema.';

  @override
  String streakDays(int count) {
    return 'Racha de $count días';
  }

  @override
  String get streakStart => '¡Empieza tu racha hoy!';

  @override
  String streakBestLabel(int count) {
    return 'Récord: $count';
  }

  @override
  String get streakMilestoneTitle => '¡Hito alcanzado!';

  @override
  String streakMilestoneBody(int count) {
    return 'Has completado una racha de $count días. ¡Sigue así!';
  }

  @override
  String get serverConfigButton => 'Configuración del servidor';

  @override
  String get serverConfigTitle => 'Configuración del servidor';

  @override
  String get serverConfigDescription =>
      'Para instalaciones autohospedadas puede apuntar la aplicación a sus propios endpoints de Neon PostgREST y Auth. Déjelo sin cambios para usar el servidor gestionado por defecto.';

  @override
  String get serverConfigDataApiUrl => 'URL de la API PostgREST';

  @override
  String get serverConfigAuthBaseUrl => 'URL base de autenticación';

  @override
  String get serverConfigCustomActive =>
      'Servidor personalizado activo — se usan sus propios endpoints.';

  @override
  String get serverConfigReset => 'Restablecer valores predeterminados';

  @override
  String get feedbackTitle => 'Enviar comentarios';

  @override
  String get feedbackTooltip => 'Enviar comentarios';

  @override
  String get feedbackEarlyAccessNote =>
      'Estás usando una versión de acceso anticipado. ¡Tu opinión nos ayuda a mejorar!';

  @override
  String get feedbackTypeLabel => 'Tipo';

  @override
  String get feedbackTypeBug => 'Error';

  @override
  String get feedbackTypeFeature => 'Sugerencia';

  @override
  String get feedbackTypeGeneral => 'General';

  @override
  String get feedbackRatingLabel => 'Valoración (opcional)';

  @override
  String get feedbackMessageLabel => 'Mensaje';

  @override
  String get feedbackMessageHint =>
      'Describe el error, tu idea o tu experiencia…';

  @override
  String get feedbackMessageTooShort =>
      'Por favor, escribe al menos 10 caracteres.';

  @override
  String get feedbackSubmit => 'Enviar';

  @override
  String get feedbackThankYou => '¡Gracias por tus comentarios!';

  @override
  String get reportsTitle => 'Informes';

  @override
  String get reportsRangeWeek => 'Semana';

  @override
  String get reportsRangeMonth => 'Mes';

  @override
  String get reportsRangeYear => 'Año';

  @override
  String get reportsRangeAllTime => 'Todo';

  @override
  String get reportsSummary => 'Resumen';

  @override
  String get reportsCalorieTrend => 'Tendencia calórica';

  @override
  String get reportsMacroAverage => 'Macros promedio';

  @override
  String get reportsWaterIntake => 'Consumo de agua';

  @override
  String get reportsBodyWeight => 'Peso corporal';

  @override
  String get reportsMostEatenFoods => 'Principales alimentos';

  @override
  String get reportsSortCalories => 'kcal';

  @override
  String get reportsSortCount => 'Frecuencia';

  @override
  String get reportsSortWeight => 'Peso';

  @override
  String get reportsNoData => 'Sin datos para este período.';

  @override
  String get reportsAvgCalories => 'Kcal diarias promedio';

  @override
  String get reportsDaysTracked => 'Días registrados';

  @override
  String get reportsDaysOnTarget => 'Días en objetivo';

  @override
  String get reportsAvgWater => 'Agua diaria promedio';

  @override
  String get reportsGoalLine => 'Objetivo';

  @override
  String get reportsTargetWithBurn => 'Objetivo + quemadas';

  @override
  String get reportsBodyFat => 'Grasa corporal %';

  @override
  String get reportsCaloriesBurned => 'Quemadas';

  @override
  String get reportsConsumed => 'Consumidas';

  @override
  String get reportsBalance => 'Balance';

  @override
  String get reportsUpsellBasic => 'Disponible en Cloud Edition';

  @override
  String get reportsUpsellPro => 'Disponible para usuarios Pro';

  @override
  String get reportsGear => 'Equipamiento';

  @override
  String get reportsGearUnused => 'Sin uso en este periodo';

  @override
  String reportsGearLifetime(Object km) {
    return '$km km en total';
  }

  @override
  String reportsGearWear(Object total, Object used) {
    return '$used de $total km en total';
  }

  @override
  String reportsGearWearOver(Object km, Object total) {
    return 'Presupuesto de desgaste agotado — $km km en total (presupuesto $total km)';
  }

  @override
  String get reportsLoading => 'Cargando informes…';

  @override
  String get reportsExportTooltip => 'Exportar como CSV';

  @override
  String get calendarExportTooltip => 'Exportar como calendario (.ics)';

  @override
  String get calendarExportName => 'Dietry — Nutrición';

  @override
  String get calendarExportEmpty => 'No hay nada registrado en este periodo.';

  @override
  String get reportsExportSuccess => 'Exportación correcta';

  @override
  String reportsExportError(String error) {
    return 'Error al exportar: $error';
  }

  @override
  String get macroOnlyMode => 'Solo macros (sin objetivo calórico)';

  @override
  String get proteinOnlyMode => 'Seguir solo proteína';

  @override
  String caloriesTooMuch(String amount) {
    return '$amount demasiado';
  }

  @override
  String get shareProgressTitle => 'Comparte tu progreso';

  @override
  String get shareTabStreak => '🔥 Racha';

  @override
  String get shareTabDaily => '📊 Objetivos diarios';

  @override
  String get shareButton => 'Compartir en redes sociales';

  @override
  String get sharing => 'Compartiendo...';

  @override
  String get shareHashtags => '#Dietry #SeguimientoNutricional #VidaSaludable';

  @override
  String shareStreakCaption(int days) {
    return '🔥 ¡Estoy en una racha de $days días con Dietry!';
  }

  @override
  String get streakDayText => 'día';

  @override
  String get shareStreakCaptionEnd => ' días';

  @override
  String get shareDailyCaption => '✅ ¡Alcancé mis objetivos nutricionales hoy!';

  @override
  String get shareSuccessful => '✅ ¡Compartido exitosamente!';

  @override
  String get shareFailed => '❌ Error al compartir. Por favor intenta de nuevo.';

  @override
  String get logFood => 'Registrar';

  @override
  String get nutritionInfo => 'Información nutricional';

  @override
  String get per100g => 'por 100g';

  @override
  String get tags => 'Etiquetas';

  @override
  String get addTag => 'Añadir etiqueta';

  @override
  String get tagHint => 'p.ej. vegetariano, vegano, crudo...';

  @override
  String get filterByTag => 'Filtrar por etiqueta';

  @override
  String get manageTags => 'Gestionar etiquetas';

  @override
  String get noTagsCreated => 'Aún no has creado ninguna etiqueta.';

  @override
  String tagUsageCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Usada en $count alimentos',
      one: 'Usada en 1 alimento',
      zero: 'No usada en ningún alimento',
    );
    return '$_temp0';
  }

  @override
  String get deleteTagTitle => '¿Eliminar etiqueta?';

  @override
  String deleteTagConfirm(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '\"$name\" se eliminará permanentemente y se quitará de $count alimentos.',
      one: '\"$name\" se eliminará permanentemente y se quitará de 1 alimento.',
      zero: '\"$name\" se eliminará permanentemente.',
    );
    return '$_temp0 Esta acción no se puede deshacer.';
  }

  @override
  String get tagDeleted => 'Etiqueta eliminada';

  @override
  String get tagDeleteFailed => 'No se pudo eliminar la etiqueta';

  @override
  String get deleteGuestDataTitle => 'Eliminar datos de invitado';

  @override
  String get deleteGuestDataConfirm =>
      'Todos tus datos de invitado (entradas, objetivos, perfil) se eliminarán y no se pueden recuperar. ¿Continuar?';

  @override
  String get deleteGuestDataSuccess =>
      '✅ Todos los datos de invitado eliminados';

  @override
  String get migrationDialogTitle => '¿Transferir datos de invitado?';

  @override
  String get migrationDialogContent =>
      'Tenías entradas en modo invitado. Estas pueden transferirse a tu cuenta.';

  @override
  String get migrationTransfer => 'Transferir';

  @override
  String get migrationDiscard => 'Descartar';

  @override
  String migrationSuccess(int count) {
    return '✅ $count entradas transferidas';
  }

  @override
  String get migrationError =>
      '⚠️ Error en la migración (las entradas se pueden transferir manualmente)';

  @override
  String get upgradeProTitle => 'Dietry Pro';

  @override
  String get upgradeProReportsDescription =>
      'Desbloquea análisis avanzados: balance de actividad, cumplimiento de objetivos, horario de comidas y más.';

  @override
  String get upgradeProProfileDescription =>
      'Accede a análisis avanzados, informes detallados y todas las funciones Pro.';

  @override
  String get sortBy => 'Ordenar';

  @override
  String get sortAlphabetical => 'Alfabético';

  @override
  String get sortNewest => 'Más recientes';

  @override
  String get sortRecentlyUsed => 'Usados recientemente';

  @override
  String get searchMyFoodsHint => 'Buscar mis alimentos…';

  @override
  String noSearchResults(String query) {
    return 'Sin resultados para \"$query\"';
  }

  @override
  String get barcodeScanTitle => 'Escanear código';

  @override
  String get barcodeField => 'Código de barras';

  @override
  String get barcodeHint => 'p.ej. 4006381333931';

  @override
  String get barcodeScanHint => 'Mantén el código dentro del marco';

  @override
  String get barcodeScanConfirm => 'Buscar';

  @override
  String get barcodeNotFound => 'Producto no encontrado';

  @override
  String get barcodeNotFoundHint =>
      'No se encontró ningún producto con este código.';

  @override
  String get barcodeCreateFood => 'Crear alimento';

  @override
  String get barcodeCreatePrompt =>
      '¿Crear un alimento nuevo con este código de barras? Puedes introducir los valores nutricionales o escanearlos de la etiqueta.';

  @override
  String get barcodeFoundOff => 'Encontrado en Open Food Facts';

  @override
  String get barcodeImportOff =>
      '¿Importar datos nutricionales de Open Food Facts?';

  @override
  String get barcodeImport => 'Importar';

  @override
  String get searchFoodHint => 'Buscar alimentos…';

  @override
  String get clearSearch => 'Borrar búsqueda';

  @override
  String get templates => 'Plantillas';

  @override
  String get tabRecent => 'Recientes';

  @override
  String get tabFavorites => 'Favoritos';

  @override
  String get tabShortcuts => 'Atajos';

  @override
  String get noRecentEntries => 'Aún no hay entradas.';

  @override
  String get recentTapHint =>
      'Tocar = registrar al instante · Mantener pulsado = ajustar cantidad';

  @override
  String get noFavorites =>
      'Aún no hay favoritos.\nMarca alimentos en la base de datos con el icono de estrella.';

  @override
  String get noShortcuts =>
      'Aún no hay atajos.\nToca un elemento en «Recientes» o «Favoritos» y elige «Guardar como atajo».';

  @override
  String shortcutSaved(String label) {
    return 'Atajo «$label» guardado';
  }

  @override
  String get shortcut => 'Atajo';

  @override
  String get macroProteinShort => 'P';

  @override
  String get macroFatShort => 'G';

  @override
  String get macroCarbsShort => 'C';

  @override
  String get portion => 'porción';

  @override
  String get portions => 'porciones';

  @override
  String get scanNutritionLabel => 'Escanear etiqueta nutricional';

  @override
  String get suggestionsHint => 'También sueles:';

  @override
  String get shortOnProtein => 'Falta proteína:';

  @override
  String get shortOnCarbs => 'Faltan carbohidratos:';

  @override
  String get shortOnFat => 'Falta grasa:';

  @override
  String get searchActivityHint => 'Buscar actividades…';

  @override
  String get noRecentActivities => 'Aún no hay actividades.';

  @override
  String get noFavoriteActivities =>
      'Aún no hay actividades favoritas.\nMarca actividades en la base de datos con el icono de estrella.';

  @override
  String get noActivityShortcuts =>
      'Aún no hay atajos.\nToca un elemento en «Recientes» o «Favoritos» y elige «Guardar como atajo».';

  @override
  String activityAdded(String name) {
    return '«$name» añadida';
  }

  @override
  String get durationMinutes => 'Duración (min)';

  @override
  String get noKcalEstimate => 'Define tu peso para estimar kcal';

  @override
  String get tutorialSkip => 'Omitir';

  @override
  String get tutorialNext => 'Siguiente';

  @override
  String get tutorialDone => 'Entendido';

  @override
  String get tutorialOverviewTitle => 'Tu resumen diario';

  @override
  String get tutorialOverviewBody =>
      'Consulta tus calorías, macros y agua de un vistazo y cambia entre los días.';

  @override
  String get tutorialFoodTitle => 'Registra tus comidas';

  @override
  String get tutorialFoodBody =>
      'Añade aquí todo lo que comes: busca alimentos, escanea etiquetas o reutiliza comidas anteriores.';

  @override
  String get tutorialActivitiesTitle => 'Registra actividades';

  @override
  String get tutorialActivitiesBody =>
      'Registra ejercicio y movimiento para sumarlos a tu balance energético diario.';

  @override
  String get tutorialReportsTitle => 'Mira tu progreso';

  @override
  String get tutorialReportsBody =>
      'Los gráficos y las tendencias muestran cómo evoluciona tu nutrición con el tiempo.';

  @override
  String get tutorialAddTitle => 'Añadir un registro';

  @override
  String get tutorialAddBody =>
      'Toca el botón + en cualquier momento para registrar una comida rápidamente.';

  @override
  String get replayTutorialTitle => 'Mostrar el tutorial de nuevo';

  @override
  String get replayTutorialSubtitle => 'Repetir el recorrido rápido por la app';

  @override
  String get estimateLabel => '¿Qué tan seguro?';

  @override
  String get estimateNone => 'Exacto';

  @override
  String get estimateLow => 'Bastante seguro';

  @override
  String get estimateMedium => 'Aproximado';

  @override
  String get estimateHigh => 'Estimado';

  @override
  String get describeMealTitle => 'Describe tu comida';

  @override
  String get describeMealIntro =>
      'Describe lo que comiste: te sugeriremos entradas. Se registran como estimación.';

  @override
  String get describeMealHint =>
      'p. ej. arroz con pimiento y guisantes, dos platos';

  @override
  String get describeMealSuggest => 'Sugerir entradas';

  @override
  String get describeMealNoMatch => 'Sin coincidencia';

  @override
  String get describeMealEmpty => 'No se reconoció nada: nombra los alimentos.';

  @override
  String get describeMealAddAll => 'Añadir al registro';

  @override
  String get describeMealCreateFood => 'Crear alimento';

  @override
  String get describeMealVoice => 'Hablar';

  @override
  String get voiceUnavailable =>
      'La entrada de voz no está disponible en este dispositivo.';

  @override
  String get aiMealTitle => 'Reconocimiento de comidas con IA';

  @override
  String get aiMealDescription =>
      'Convierte tu descripción en entradas con un modelo privado en el dispositivo (beta).';

  @override
  String get aiMealEnable => 'Activar (~230 MB)';

  @override
  String get aiMealDownloading => 'Descargando…';

  @override
  String get aiMealReady => 'Listo';

  @override
  String get aiMealRemove => 'Quitar';

  @override
  String get aiModelDownloadFailed => 'Error de descarga. Inténtalo de nuevo.';

  @override
  String estimateProbUnderGoal(int pct) {
    return '≈ $pct% probablemente bajo el objetivo';
  }

  @override
  String get gearTitle => 'Equipamiento';

  @override
  String get gearAdd => 'Añadir equipamiento';

  @override
  String get gearEdit => 'Editar equipamiento';

  @override
  String get gearEmpty =>
      'Aún no hay equipamiento. Añade unas zapatillas o una bicicleta para acumular distancia y tiempo.';

  @override
  String get gearNameLabel => 'Nombre';

  @override
  String get gearNameHint => 'p. ej. Nike Pegasus 41';

  @override
  String get gearCategory => 'Categoría';

  @override
  String get gearCategoryShoes => 'Zapatillas';

  @override
  String get gearCategoryBike => 'Bicicleta';

  @override
  String get gearCategoryOther => 'Otro';

  @override
  String get gearDefaultActivity => 'Asignar automáticamente a';

  @override
  String get gearDefaultActivityHelp =>
      'Los entrenamientos importados de este tipo reciben este equipamiento automáticamente.';

  @override
  String get gearInitialDistance => 'Distancia previa (opcional)';

  @override
  String get gearInitialDistanceHelp =>
      'Kilómetros que ya tenía antes de empezar a registrarlo.';

  @override
  String get gearRetireAt => 'Sustituir a los (opcional)';

  @override
  String get gearRetireAtHelp =>
      'Las zapatillas suelen durar entre 600 y 800 km.';

  @override
  String get gearRetired => 'Retirado';

  @override
  String get gearRetire => 'Retirar';

  @override
  String get gearUnretire => 'Reactivar';

  @override
  String get gearNone => 'Ninguno';

  @override
  String get gearFieldLabel => 'Equipamiento (opcional)';

  @override
  String gearStats(String km, String hours, int count) {
    return '$km km · $hours h · $count actividades';
  }

  @override
  String gearWearBudget(String used, String total) {
    return '$used de $total km';
  }

  @override
  String get gearDeleteTitle => '¿Eliminar el equipamiento?';

  @override
  String get gearDeleteMessage =>
      'Las actividades registradas con él se conservan, pero pierden la atribución.';

  @override
  String get gearOfflineHint =>
      'No se puede modificar el equipamiento sin conexión.';

  @override
  String get describeMealApproximate => 'aproximado';

  @override
  String get describeMealSubstituteHint =>
      'No se encontró este alimento. El modelo sugirió un sustituto parecido — compruébalo.';

  @override
  String get gearAssignPrompt => '¿Qué equipamiento?';

  @override
  String get activityLabel => 'Actividad';

  @override
  String get activityVisibilityLegend => '🌍 público  🕐 pendiente  👤 privado';

  @override
  String get startTime => 'Hora de inicio';

  @override
  String get duration => 'Duración';

  @override
  String get minutes => 'Minutos';

  @override
  String get durationHelp => '¿Cuánto duró la actividad?';

  @override
  String get caloriesOptional => 'Calorías (opcional)';

  @override
  String autoEstimatedWeight(String weight) {
    return 'Estimado automáticamente ($weight kg)';
  }

  @override
  String get estimatedBurnedCalories => 'Calorías quemadas estimadas';

  @override
  String get distanceOptional => 'Distancia (opcional)';

  @override
  String get distanceCovered => 'Distancia recorrida';

  @override
  String get activityNotesHint => 'p. ej. lugar, intensidad, notas...';

  @override
  String totalForAmount(String amount) {
    return 'Total para $amount:';
  }

  @override
  String get manageDatabase => 'Gestionar base de datos';

  @override
  String get searchFood => 'Buscar alimento';

  @override
  String get noResults => 'Sin resultados';

  @override
  String get searchWaking => 'Activando la base de datos …';

  @override
  String get searchUnreachable => 'No se pudo conectar con la base de datos.';

  @override
  String get searchRetry => 'Reintentar';

  @override
  String get options => 'Opciones';

  @override
  String resultsCount(int count) {
    return '$count resultados';
  }

  @override
  String get addToDbTip => 'Consejo: Agregar a la base de datos';

  @override
  String get addToDbTipBody =>
      'Después de completar los datos, ¡puedes guardar este alimento para el futuro!';

  @override
  String get enterName => 'Por favor introduce un nombre';

  @override
  String get enterAmount => 'Por favor introduce una cantidad';

  @override
  String get invalidAmount => 'Cantidad inválida';

  @override
  String get enterNutritionPer100 =>
      'Introduzca todos los valores nutricionales por 100 g / 100 ml';

  @override
  String get nutritionalValues => 'Valores nutricionales';

  @override
  String get optionalSection => 'Opcional';

  @override
  String get saveFoodForFuture => 'Guarda este alimento para uso futuro';

  @override
  String get activityTotal => 'Total';

  @override
  String measuredOn(String date) {
    return 'Medido el: $date';
  }

  @override
  String get quickEstimate => 'Estimar';

  @override
  String get quickEstimateTitle => 'Estimación rápida';

  @override
  String get quickEstimateHint =>
      'Solo un registro — tu base de datos de alimentos no cambia.';

  @override
  String get quickEstimateBasisTotal => 'Total';

  @override
  String get quickEstimateBasisPer100 => 'Por 100';

  @override
  String get quickEstimateWeightOptional => 'Peso (opcional)';

  @override
  String get quickEstimateNeedsValue =>
      'Introduce al menos un valor nutricional';

  @override
  String quickEstimateLogQuery(String query) {
    return 'Estimar \"$query\"';
  }

  @override
  String get entryToFoodUpdate => 'Corregir también el alimento';

  @override
  String entryToFoodUpdateSubtitle(String name) {
    return '\"$name\" adoptará estos valores por 100.';
  }

  @override
  String get entryToFoodCopy => 'Guardar una copia corregida';

  @override
  String entryToFoodCopySubtitle(String name) {
    return '\"$name\" no es tuyo. Esta entrada apuntará a tu copia.';
  }

  @override
  String get entryToFoodCreate => 'Añadir a mis alimentos';

  @override
  String get entryToFoodCreateSubtitle =>
      'Crea un alimento con estos valores por 100 y vincula esta entrada.';

  @override
  String get entryToFoodUpdated => 'Alimento actualizado';

  @override
  String entryToFoodCreated(String name) {
    return '\"$name\" añadido a tus alimentos';
  }

  @override
  String get entryToFoodMicrosNote => 'Los micronutrientes no se transfieren.';

  @override
  String get exerciseCreditTitle => 'Crédito por ejercicio';

  @override
  String get exerciseCreditSubtitle =>
      'Cuánto de las calorías quemadas se suma a tu presupuesto diario.';

  @override
  String get exerciseCreditExplainer =>
      'Las calorías quemadas son una estimación, y una parte ya está incluida en tu objetivo si este se calculó a partir de un nivel de actividad. Además, el cuerpo recupera parte de ese gasto extra en otros momentos del día. Un factor por debajo del 100 % lo tiene en cuenta.';

  @override
  String get exerciseCreditFieldLabel => 'Parte de lo quemado (%)';

  @override
  String get exerciseCreditFieldHelper =>
      '0 = el ejercicio no cuenta, 100 = cuenta cada caloría.';

  @override
  String get exerciseCreditInvalid => 'Introduce un valor entre 0 y 200';

  @override
  String get exerciseCreditFull => 'Todo (100 %)';

  @override
  String exerciseCreditUseDefault(String value) {
    return 'Usar el valor por defecto ($value)';
  }

  @override
  String exerciseCreditFollowDay(String value) {
    return 'Seguir al día ($value)';
  }

  @override
  String get exerciseCreditDayTitle => 'Crédito de este día';

  @override
  String exerciseCreditDayFromProfile(String value) {
    return '$value · tu valor por defecto';
  }

  @override
  String exerciseCreditDayOwn(String value) {
    return '$value · solo este día';
  }

  @override
  String get exerciseCreditActivityTitle => 'Crédito de esta actividad';

  @override
  String exerciseCreditActivityOwn(String value) {
    return '$value · solo esta actividad';
  }

  @override
  String get exerciseCreditSaveFailed =>
      'No se pudo guardar el crédito por ejercicio';

  @override
  String caloriesCreditedOf(String credited, String burned) {
    return '$credited de $burned kcal';
  }

  @override
  String exerciseCreditOfBurned(String burned) {
    return 'de $burned kcal';
  }

  @override
  String get editDone => 'Listo';

  @override
  String get editDiscardedInvalid =>
      'Entrada no válida — se mantiene el valor anterior';

  @override
  String get foodImageNone => 'Sin imagen';

  @override
  String get foodImagePick => 'Elegir imagen';

  @override
  String get foodImageUploaded => 'Imagen subida';

  @override
  String get foodImageDeleted => 'Imagen eliminada';

  @override
  String get foodImageUploadFailed => 'No se pudo subir la imagen';

  @override
  String get foodImageDeleteFailed => 'No se pudo eliminar la imagen';

  @override
  String get foodImageReadFailed => 'No se pudo leer el archivo de imagen';

  @override
  String get foodImagePickFailed => 'No se pudo cargar la imagen';

  @override
  String get foodImagePickUnavailableLinux =>
      'La selección de imágenes no está disponible en Linux. Asegúrate de tener instalado un gestor de archivos predeterminado.';
}
