import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 산업안전보건법 -/

namespace KoreanLaw.OccupationalSafety

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«산업재해» : LegalTerm .occupationalSafety :=
  ⟨"산업재해", "제2조제1호", "“산업재해”란 노무를 제공하는 사람이 업무에 관계되는 건설물ㆍ설비ㆍ원재료ㆍ가스ㆍ증기ㆍ분진 등에 의하거나 작업 또는 그 밖의 업무로 인하여 사망 또는 부상하거나 질병에 걸리는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«중대재해» : LegalTerm .occupationalSafety :=
  ⟨"중대재해", "제2조제2호", "“중대재해”란 산업재해 중 사망 등 재해 정도가 심하거나 다수의 재해자가 발생한 경우로서 고용노동부령으로 정하는 재해를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«근로자» : LegalTerm .occupationalSafety :=
  ⟨"근로자", "제2조제3호", "“근로자”란 「근로기준법」 제2조제1항제1호에 따른 근로자를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«사업주» : LegalTerm .occupationalSafety :=
  ⟨"사업주", "제2조제4호", "“사업주”란 근로자를 사용하여 사업을 하는 자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«근로자대표» : LegalTerm .occupationalSafety :=
  ⟨"근로자대표", "제2조제5호", "“근로자대표”란 근로자의 과반수로 조직된 노동조합이 있는 경우에는 그 노동조합을, 근로자의 과반수로 조직된 노동조합이 없는 경우에는 근로자의 과반수를 대표하는 자를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«도급» : LegalTerm .occupationalSafety :=
  ⟨"도급", "제2조제6호", "“도급”이란 명칭에 관계없이 물건의 제조ㆍ건설ㆍ수리 또는 서비스의 제공, 그 밖의 업무를 타인에게 맡기는 계약을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«도급인» : LegalTerm .occupationalSafety :=
  ⟨"도급인", "제2조제7호", "“도급인”이란 물건의 제조ㆍ건설ㆍ수리 또는 서비스의 제공, 그 밖의 업무를 도급하는 사업주를 말한다. 다만, 건설공사발주자는 제외한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«수급인» : LegalTerm .occupationalSafety :=
  ⟨"수급인", "제2조제8호", "“수급인”이란 도급인으로부터 물건의 제조ㆍ건설ㆍ수리 또는 서비스의 제공, 그 밖의 업무를 도급받은 사업주를 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«관계수급인» : LegalTerm .occupationalSafety :=
  ⟨"관계수급인", "제2조제9호", "“관계수급인”이란 도급이 여러 단계에 걸쳐 체결된 경우에 각 단계별로 도급받은 사업주 전부를 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«건설공사발주자» : LegalTerm .occupationalSafety :=
  ⟨"건설공사발주자", "제2조제10호", "“건설공사발주자”란 건설공사를 도급하는 자로서 건설공사의 시공을 주도하여 총괄ㆍ관리하지 아니하는 자를 말한다. 다만, 도급받은 건설공사를 다시 도급하는 자는 제외한다."⟩

/-- 제2조제11호. 정의 선언. -/
def «정의».«건설공사» : LegalTerm .occupationalSafety :=
  ⟨"건설공사", "제2조제11호", "“건설공사”란 다음 각 목의 어느 하나에 해당하는 공사를 말한다.\n가. 「건설산업기본법」 제2조제4호에 따른 건설공사\n나. 「전기공사업법」 제2조제1호에 따른 전기공사\n다. 「정보통신공사업법」 제2조제2호에 따른 정보통신공사\n라. 「소방시설공사업법」에 따른 소방시설공사\n마. 「국가유산수리 등에 관한 법률」에 따른 국가유산 수리공사"⟩

/-- 제2조제12호. 정의 선언. -/
def «정의».«안전보건진단» : LegalTerm .occupationalSafety :=
  ⟨"안전보건진단", "제2조제12호", "“안전보건진단”이란 산업재해를 예방하기 위하여 잠재적 위험성을 발견하고 그 개선대책을 수립할 목적으로 조사ㆍ평가하는 것을 말한다."⟩

/-- 제2조제13호. 정의 선언. -/
def «정의».«작업환경측정» : LegalTerm .occupationalSafety :=
  ⟨"작업환경측정", "제2조제13호", "“작업환경측정”이란 작업환경 실태를 파악하기 위하여 해당 근로자 또는 작업장에 대하여 사업주가 유해인자에 대한 측정계획을 수립한 후 시료(試料)를 채취하고 분석ㆍ평가하는 것을 말한다."⟩

/-- 제13조제2항. 설치 선언. -/
def «설치».«표준제정위원회» : Institution .occupationalSafety :=
  ⟨"표준제정위원회", "제13조제2항", .optional, "고용노동부장관은 제1항에 따른 표준을 정할 때 필요하다고 인정하면 해당 분야별로 표준제정위원회를 구성ㆍ운영할 수 있다."⟩

/-- 제24조제1항. 설치 선언. -/
def «설치».«산업안전보건위원회» : Institution .occupationalSafety :=
  ⟨"산업안전보건위원회", "제24조제1항", .required, "사업주는 사업장의 안전 및 보건에 관한 중요 사항을 심의ㆍ의결하기 위하여 사업장에 근로자위원과 사용자위원이 같은 수로 구성되는 산업안전보건위원회를 구성ㆍ운영하여야 한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제44조제2항. 공정안전보고서 작성 시 산업안전보건위원회 설치 여부에 따른 심의·의견청취. -/
abbrev safetyReview (hasCommittee : Bool) (reviewed heardWorkers : Prop) : Prop :=
  if hasCommittee then reviewed else heardWorkers

/-- 제52조제1항. 산업재해의 급박한 위험이 있는 근로자의 작업중지 및 대피 허용. -/
abbrev evacuation (imminentRisk mayStop mayEvacuate : Prop) : Prop :=
  imminentRisk → mayStop ∧ mayEvacuate

/-- 제52조제4항. 급박한 위험을 믿을 합리적 이유로 작업중지 및 대피한 근로자에 대한 불리한 처우 금지. -/
abbrev noRetaliation (reasonableBelief stopped evacuated dismissed adverse : Prop) : Prop :=
  reasonableBelief ∧ stopped ∧ evacuated → ¬dismissed ∧ ¬adverse

/-- 제24조제1항. 산업안전보건위원회의 근로자위원과 사용자위원 동수 구성. -/
abbrev parity (workers employers : Nat) : Prop :=
  workers = employers

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 사업주 등의 의무 중 각 호의 결합(어느 하나). -/
abbrev anyItem5p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제8조제5항. 협조 요청 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation8p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조제3항. 산업재해 발생건수 등의 공표 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation10p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조의2제1항. 안전보건 현황 공시 중 ‘매년’의 주기. -/
abbrev annual10s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제12조. 산업재해 예방의 재원 중 각 호의 결합(어느 하나). -/
abbrev anyItem12 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제14조제1항. 이사회 보고 및 승인 등 중 ‘매년’의 주기. -/
abbrev annual14p1 (years : Nat) : Prop :=
  years = 1

/-- 제20조. 안전관리자 등의 지도ㆍ조언 중 각 호의 결합(어느 하나). -/
abbrev anyItem20 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제21조제4항. 안전관리전문기관 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p4 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제21조제4항. 안전관리전문기관 등 중 ‘6개월 이내’. -/
abbrev bound21p4 (months : Nat) : Prop :=
  months ≤ 6

/-- 제21조제5항. 안전관리전문기관 등 중 ‘2년 이내’. -/
abbrev bound21p5 (years : Nat) : Prop :=
  years ≤ 2

/-- 제30조제1항. 근로자에 대한 안전보건교육의 면제 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조제1항. 안전조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조제3항. 안전조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제39조제1항. 보건조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제42조제1항. 유해위험방지계획서의 작성ㆍ제출 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem42p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제49조제1항. 안전보건개선계획의 수립ㆍ시행 명령 중 각 호의 결합(어느 하나). -/
abbrev anyItem49p1 (item1 item2 item3 item3s2 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4

/-- 제55조제1항. 중대재해 발생 시 고용노동부장관의 작업중지 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem55p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제56조제1항. 중대재해등의 원인조사 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem56p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제58조제1항. 유해한 작업의 도급금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem58p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제58조제2항. 유해한 작업의 도급금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem58p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제70조제1항. 건설공사 기간의 연장 중 각 호의 결합(어느 하나). -/
abbrev anyItem70p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제77조제1항. 특수형태근로종사자에 대한 안전조치 및 보건조치 등 중 각 호의 결합(모두). -/
abbrev allItems77p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3

/-- 제80조제2항. 유해하거나 위험한 기계ㆍ기구에 대한 방호조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem80p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제84조제2항. 안전인증 중 각 호의 결합(어느 하나). -/
abbrev anyItem84p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제84조제4항. 안전인증 중 ‘3년 이하’. -/
abbrev bound84p4 (years : Nat) : Prop :=
  years ≤ 3

/-- 제85조제4항. 안전인증의 표시 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem85p4 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제86조제1항. 안전인증의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem86p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제86조제1항. 안전인증의 취소 등 중 ‘6개월 이내’. -/
abbrev bound86p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제86조제3항. 안전인증의 취소 등 중 ‘1년 이내’. -/
abbrev bound86p3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제87조제1항. 안전인증대상기계등의 제조 등의 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem87p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제90조제4항. 자율안전확인의 표시 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem90p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제91조제1항. 자율안전확인표시의 사용 금지 등 중 ‘6개월 이내’. -/
abbrev bound91p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제92조제1항. 자율안전확인대상기계등의 제조 등의 금지 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem92p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제95조. 안전검사대상기계등의 사용 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem95 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제98조제1항. 자율검사프로그램에 따른 안전검사 중 각 호의 결합(어느 하나). -/
abbrev anyItem98p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제99조제1항. 자율검사프로그램 인정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem99p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제102조제1항. 유해ㆍ위험기계등 제조사업 등의 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem102p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제102조제3항. 유해ㆍ위험기계등 제조사업 등의 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem102p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제102조제4항. 유해ㆍ위험기계등 제조사업 등의 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem102p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제102조제5항. 유해ㆍ위험기계등 제조사업 등의 지원 중 ‘2년 이내’. -/
abbrev bound102p5 (years : Nat) : Prop :=
  years ≤ 2

/-- 제103조제2항. 유해ㆍ위험기계등의 안전 관련 정보의 종합관리 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation103p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제112조제8항. 물질안전보건자료의 일부 비공개 승인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem112p8 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제112조제10항. 물질안전보건자료의 일부 비공개 승인 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem112p10 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제112조의2제1항. 물질안전보건자료 일부 비공개 승인 등에 대한 이의신청 특례 중 ‘30일 이내’. -/
abbrev bound112s2p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제117조제1항. 유해ㆍ위험물질의 제조 등 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem117p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제117조제2항. 유해ㆍ위험물질의 제조 등 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem117p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제118조제5항. 유해ㆍ위험물질의 제조 등 허가 중 각 호의 결합(어느 하나). -/
abbrev anyItem118p5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제118조제5항. 유해ㆍ위험물질의 제조 등 허가 중 ‘6개월 이내’. -/
abbrev bound118p5 (months : Nat) : Prop :=
  months ≤ 6

/-- 제130조제1항. 특수건강진단 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem130p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제141조제5항. 역학조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation141p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제145조제3항. 지도사의 등록 중 각 호의 결합(어느 하나). -/
abbrev anyItem145p3 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제145조제4항. 지도사의 등록 중 ‘5년마다’. -/
abbrev cycle145p4 (years : Nat) : Prop :=
  years = 5

/-- 제154조. 등록의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem154 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제154조. 등록의 취소 등 중 ‘2년 이내’. -/
abbrev bound154 (years : Nat) : Prop :=
  years ≤ 2

/-- 제157조제2항. 감독기관에 대한 신고 중 ‘3일 이상’. -/
abbrev bound157p2 (days : Nat) : Prop :=
  days ≥ 3

/-- 제158조제2항. 산업재해 예방활동의 보조ㆍ지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem158p2 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제158조제3항. 산업재해 예방활동의 보조ㆍ지원 중 ‘5배 이하’. -/
abbrev bound158p3 (multiple : Nat) : Prop :=
  multiple ≤ 5

/-- 제158조제4항. 산업재해 예방활동의 보조ㆍ지원 중 ‘5년 이내’. -/
abbrev bound158p4 (years : Nat) : Prop :=
  years ≤ 5

/-- 제159조제1항. 영업정지의 요청 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem159p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제160조제1항. 업무정지 처분을 대신하여 부과하는 과징금 처분 중 ‘10억원 이하’(원 단위). -/
abbrev amount160p1 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제161조제1항. 도급금지 등 의무위반에 따른 과징금 부과 중 각 호의 결합(어느 하나). -/
abbrev anyItem161p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제161조제1항. 도급금지 등 의무위반에 따른 과징금 부과 중 ‘10억원 이하’(원 단위). -/
abbrev amount161p1 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제162조. 비밀 유지 중 각 호의 결합(어느 하나). -/
abbrev anyItem162 (item1 item2 item3 item3s2 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item3s2 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13

/-- 제163조제1항. 청문 및 처분기준 중 각 호의 결합(어느 하나). -/
abbrev anyItem163p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제166조제1항. 수수료 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem166p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14

/-- 제167조제1항. 벌칙 중 ‘7년 이하’. -/
abbrev bound167p1 (years : Nat) : Prop :=
  years ≤ 7

/-- 제167조제1항. 벌칙 중 ‘1억원 이하’(원 단위). -/
abbrev amount167p1 (won : Nat) : Prop :=
  won ≤ 100000000

/-- 제167조제2항. 벌칙 중 ‘5년 이내’. -/
abbrev bound167p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제168조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem168 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제168조. 벌칙 중 ‘5년 이하’. -/
abbrev bound168 (years : Nat) : Prop :=
  years ≤ 5

/-- 제168조. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount168 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제169조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem169 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제169조. 벌칙 중 ‘3년 이하’. -/
abbrev bound169 (years : Nat) : Prop :=
  years ≤ 3

/-- 제169조. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount169 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제170조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem170 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제170조. 벌칙 중 ‘1년 이하’. -/
abbrev bound170 (years : Nat) : Prop :=
  years ≤ 1

/-- 제170조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount170 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제170조의2제1호. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount170s2i1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제170조의2제2호. 벌칙 중 ‘1년 이하’. -/
abbrev bound170s2i2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제170조의2제2호. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount170s2i2 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제171조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem171 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제171조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount171 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제172조. 벌칙 중 ‘500만원 이하’(원 단위). -/
abbrev amount172 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제173조. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare173 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제173조제1호. 양벌규정 중 ‘10억원 이하’(원 단위). -/
abbrev amount173i1 (won : Nat) : Prop :=
  won ≤ 1000000000

/-- 제174조제3항. 형벌과 수강명령 등의 병과 중 ‘6개월 이내’. -/
abbrev bound174p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제175조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem175p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제175조제1항. 과태료 중 ‘5천만원 이하’(원 단위). -/
abbrev amount175p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제175조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem175p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제175조제2항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount175p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제175조제3항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem175p3 (item1 item2 item2s2 item2s3 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item3 ∨ item4

/-- 제175조제4항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem175p4 (item1 item1s2 item2 item3 item4 item5 item6 item6s2 item7 item8 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7 ∨ item8

/-- 제175조제4항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount175p4 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제175조제5항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem175p5 (item1 item2 item3 item4 item4s2 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 item15 item16 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item7 ∨ item8 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16

/-- 제175조제5항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount175p5 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제175조제6항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem175p6 (item1 item2 item3 item4 item5 item6 item6s2 item7 item9 item10 item11 item12 item13 item14 item15 item16 item17 item18 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item6s2 ∨ item7 ∨ item9 ∨ item10 ∨ item11 ∨ item12 ∨ item13 ∨ item14 ∨ item15 ∨ item16 ∨ item17 ∨ item18

/-- 제175조제6항. 과태료 중 ‘300만원 이하’(원 단위). -/
abbrev amount175p6 (won : Nat) : Prop :=
  won ≤ 3000000

end KoreanLaw.OccupationalSafety
