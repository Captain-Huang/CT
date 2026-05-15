enum TrainingKind {
  cognitive('认知训练', 'cognitive'),
  communication('沟通训练', 'communication');

  const TrainingKind(this.label, this.value);

  final String label;
  final String value;

  static TrainingKind fromValue(String value) {
    return TrainingKind.values.firstWhere(
      (kind) => kind.value == value,
      orElse: () => TrainingKind.cognitive,
    );
  }
}

class TrainingMode {
  const TrainingMode({
    required this.id,
    required this.label,
    required this.minutes,
    required this.description,
    required this.fieldLimit,
  });

  final String id;
  final String label;
  final int minutes;
  final String description;
  final int? fieldLimit;
}

class TrainingTemplate {
  const TrainingTemplate({
    required this.id,
    required this.kind,
    required this.title,
    required this.task,
    required this.output,
    required this.abilityPoint,
    required this.completionCriteria,
    required this.fields,
    this.scenes = const [],
  });

  final String id;
  final TrainingKind kind;
  final String title;
  final String task;
  final String output;
  final String abilityPoint;
  final List<String> completionCriteria;
  final List<String> fields;
  final List<String> scenes;
}

const trainingModes = [
  TrainingMode(
    id: 'low',
    label: '低能量模式',
    minutes: 10,
    description: '只保留关键问题，适合很忙或状态差的时候。',
    fieldLimit: 4,
  ),
  TrainingMode(
    id: 'standard',
    label: '标准模式',
    minutes: 30,
    description: '完成一次完整但轻量的工作日训练。',
    fieldLimit: 7,
  ),
  TrainingMode(
    id: 'deep',
    label: '深练模式',
    minutes: 60,
    description: '覆盖完整模板，适合周末或深度训练。',
    fieldLimit: null,
  ),
];

const selfReviewQuestions = [
  '这次输出是否具体？',
  '是否暴露了一个真实问题？',
  '是否有下一步修正动作？',
  '是否只是写了感受？',
];

const cognitiveErrorTypes = [
  '问题定义模糊',
  '缺少证据',
  '过早下结论',
  '目标不清',
  '拆解不够',
  '行动过大',
  '忽略风险',
  '注意力分散',
  '复盘太空泛',
];

const communicationErrorTypes = [
  '表达模糊',
  '结论不清',
  '情绪先行',
  '没有确认对方理解',
  '没有倾听对方顾虑',
  '提问太宽泛',
  '需求表达不明确',
  '没有推动下一步',
  '语气过硬',
  '语气过软',
];

const cognitiveAbilityPoints = [
  '问题拆解',
  '判断质量',
  '决策复盘',
  '注意力管理',
  '行动设计',
];

const communicationAbilityPoints = [
  '表达清晰',
  '提问质量',
  '倾听准确',
  '需求表达',
  '冲突处理',
  '推动共识',
];

const trainingTemplates = [
  TrainingTemplate(
    id: 'cognitive_problem_breakdown',
    kind: TrainingKind.cognitive,
    title: '问题拆解',
    task: '拆解一个模糊或过大的真实问题',
    output: '一个问题拆解 + 一个最小下一步行动',
    abilityPoint: '问题拆解',
    completionCriteria: [
      '写清楚要解决的问题',
      '区分已知和未知',
      '拆出若干组成部分',
      '给出可验证的最小下一步',
    ],
    scenes: ['思路混乱', '任务太大', '不知道从哪里开始'],
    fields: [
      '我要解决的问题是什么？',
      '这个问题为什么重要？',
      '我现在知道什么？',
      '我还不知道什么？',
      '这个问题可以拆成哪几个部分？',
      '最小下一步行动是什么？',
      '我如何验证这一步有效？',
    ],
  ),
  TrainingTemplate(
    id: 'cognitive_decision_check',
    kind: TrainingKind.cognitive,
    title: '决策检查',
    task: '对一个即将做出的决定进行检查',
    output: '一份决策检查清单',
    abilityPoint: '决策复盘',
    completionCriteria: [
      '明确决策目标',
      '列出主要选项',
      '比较收益、风险和证据',
      '写出复盘时间',
    ],
    scenes: ['职业选择', '项目取舍', '是否投入某件事', '是否答应某个请求'],
    fields: [
      '我要做的决策是什么？',
      '我的目标是什么？',
      '有哪些选项？',
      '每个选项的收益是什么？',
      '每个选项的风险是什么？',
      '我依据的证据是什么？',
      '我可能忽略了什么？',
      '如果失败，最可能因为什么？',
      '我现在选择什么？',
      '什么时候复盘这个决策？',
    ],
  ),
  TrainingTemplate(
    id: 'cognitive_judgment_review',
    kind: TrainingKind.cognitive,
    title: '错误判断复盘',
    task: '复盘一次判断失误',
    output: '一个错误判断复盘 + 下次观察信号',
    abilityPoint: '判断质量',
    completionCriteria: [
      '还原当时判断',
      '写清楚结果偏差',
      '指出缺失信息或高估低估',
      '沉淀下次要看的信号',
    ],
    scenes: ['误判他人', '误判任务难度', '低估时间成本', '高估自己执行力'],
    fields: [
      '我当时的判断是什么？',
      '结果发生了什么？',
      '我哪里判断错了？',
      '当时缺少什么信息？',
      '我是否高估/低估了什么？',
      '下次遇到类似情况，我要看什么信号？',
    ],
  ),
  TrainingTemplate(
    id: 'cognitive_attention_review',
    kind: TrainingKind.cognitive,
    title: '注意力复盘',
    task: '复盘今天注意力的真实流向',
    output: '一份注意力复盘 + 明天减少的一类干扰',
    abilityPoint: '注意力管理',
    completionCriteria: [
      '指出今天最重要任务',
      '对比实际注意力流向',
      '区分外部和主动干扰',
      '选择明天要减少的一类干扰',
    ],
    scenes: ['拖延', '刷手机', '频繁切换任务', '一天很忙但没成果'],
    fields: [
      '今天最重要的任务是什么？',
      '我实际把注意力花在哪里？',
      '哪些事情打断了我？',
      '哪些打断是外部的？',
      '哪些打断是我主动制造的？',
      '明天我要减少哪一种干扰？',
    ],
  ),
  TrainingTemplate(
    id: 'communication_dialogue_review',
    kind: TrainingKind.communication,
    title: '真实对话复盘',
    task: '复盘一次今天发生的真实对话',
    output: '一份对话复盘 + 一版更好的表达',
    abilityPoint: '倾听准确',
    completionCriteria: [
      '写清楚沟通目标',
      '写出原本表达',
      '写出对方反应',
      '改写一版更清晰的表达',
    ],
    fields: [
      '这次对话发生在什么场景？',
      '我原本想达成什么？',
      '我实际说了什么？',
      '对方怎么反应？',
      '哪里表达不清？',
      '我有没有忽略对方的需求或顾虑？',
      '如果重来，我会怎么说？',
    ],
  ),
  TrainingTemplate(
    id: 'communication_rewrite',
    kind: TrainingKind.communication,
    title: '表达改写',
    task: '把一句模糊或容易引发误解的话改写清楚',
    output: '三版表达：更清楚、更温和、更坚定',
    abilityPoint: '表达清晰',
    completionCriteria: [
      '写出原始表达',
      '指出表达问题',
      '写出真正意图',
      '生成三版可使用表达',
    ],
    fields: [
      '原始表达',
      '这句话的问题是什么？',
      '我真正想表达的意思是什么？',
      '更清楚的表达',
      '更温和的表达',
      '更坚定的表达',
      '适合使用的场景',
    ],
  ),
  TrainingTemplate(
    id: 'communication_questioning',
    kind: TrainingKind.communication,
    title: '提问训练',
    task: '把一个宽泛问题改成更容易回答的问题',
    output: '一个更具体的问题 + 一个追问',
    abilityPoint: '提问质量',
    completionCriteria: [
      '写出想弄清楚的目标',
      '识别当前问题是否宽泛',
      '改写更具体的问题',
      '补充一个追问',
    ],
    fields: [
      '我想弄清楚什么？',
      '我现在的问题是什么？',
      '这个问题是否太宽泛？',
      '更具体的问题是什么？',
      '这个问题能帮助对方更好回答吗？',
      '我还可以追问什么？',
    ],
  ),
  TrainingTemplate(
    id: 'communication_difficult_talk',
    kind: TrainingKind.communication,
    title: '困难对话准备',
    task: '准备一次可能有阻力的真实沟通',
    output: '一份困难对话准备稿 + 下一步共识',
    abilityPoint: '冲突处理',
    completionCriteria: [
      '明确沟通对象和目标',
      '预判对方顾虑',
      '避开触发防御的话',
      '写出事实、需求和下一步',
    ],
    fields: [
      '我要和谁沟通？',
      '我想达成什么？',
      '对方可能担心什么？',
      '哪些话可能引发防御？',
      '我可以如何先确认事实？',
      '我可以如何表达需求？',
      '我希望达成的下一步是什么？',
    ],
  ),
];

const thirtyDayPlan = [
  '第 1 周：建立输出习惯。认知练问题拆解，沟通练表达改写，每天记录一个错误。',
  '第 2 周：建立反馈习惯。认知练决策检查，沟通练真实对话复盘，每天根据反馈改写一次。',
  '第 3 周：识别重复模式。认知练错误判断复盘，沟通练困难对话准备，每周统计重复错误。',
  '第 4 周：综合训练。把训练用于真实生活问题，最后生成 30 天总结。',
];

TrainingTemplate templateById(String id) {
  return trainingTemplates.firstWhere(
    (template) => template.id == id,
    orElse: () => trainingTemplates.first,
  );
}

TrainingMode modeById(String id) {
  return trainingModes.firstWhere(
    (mode) => mode.id == id,
    orElse: () => trainingModes[1],
  );
}

List<String> fieldsForMode(TrainingTemplate template, TrainingMode mode) {
  final limit = mode.fieldLimit;
  if (limit == null || limit >= template.fields.length) {
    return template.fields;
  }
  return template.fields.take(limit).toList();
}

List<String> errorTypesForKind(TrainingKind kind) {
  return kind == TrainingKind.cognitive
      ? cognitiveErrorTypes
      : communicationErrorTypes;
}

TrainingTemplate recommendedTemplateFor(DateTime date) {
  final index = date.difference(DateTime(date.year, 1, 1)).inDays %
      trainingTemplates.length;
  return trainingTemplates[index];
}

String abilityForErrorType(String errorType) {
  const map = {
    '问题定义模糊': '问题拆解',
    '缺少证据': '判断质量',
    '过早下结论': '判断质量',
    '目标不清': '行动设计',
    '拆解不够': '问题拆解',
    '行动过大': '行动设计',
    '忽略风险': '决策复盘',
    '注意力分散': '注意力管理',
    '复盘太空泛': '决策复盘',
    '表达模糊': '表达清晰',
    '结论不清': '表达清晰',
    '情绪先行': '冲突处理',
    '没有确认对方理解': '倾听准确',
    '没有倾听对方顾虑': '倾听准确',
    '提问太宽泛': '提问质量',
    '需求表达不明确': '需求表达',
    '没有推动下一步': '推动共识',
    '语气过硬': '冲突处理',
    '语气过软': '需求表达',
  };
  return map[errorType] ?? '行动设计';
}
