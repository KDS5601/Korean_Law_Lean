import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 공익신고자 보호법 -/

namespace KoreanLaw.PublicReporting

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«공익침해행위» : LegalTerm .publicReporting :=
  ⟨"공익침해행위", "제2조제1호", "“공익침해행위”란 국민의 건강과 안전, 환경, 소비자의 이익, 공정한 경쟁 및 이에 준하는 공공의 이익을 침해하는 행위로서 다음 각 목의 어느 하나에 해당하는 행위를 말한다.\n가. 별표에 규정된 법률의 벌칙에 해당하는 행위\n나. 별표에 규정된 법률에 따라 인허가의 취소처분, 정지처분 등 대통령령으로 정하는 행정처분의 대상이 되는 행위"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«공익신고» : LegalTerm .publicReporting :=
  ⟨"공익신고", "제2조제2호", "“공익신고”란 제6조 각 호의 어느 하나에 해당하는 자에게 공익침해행위가 발생하였거나 발생할 우려가 있다는 사실을 신고ㆍ진정ㆍ제보ㆍ고소ㆍ고발하거나 공익침해행위에 대한 수사의 단서를 제공하는 것을 말한다. 다만, 다음 각 목의 어느 하나에 해당하는 경우는 공익신고로 보지 아니한다.\n가. 공익신고 내용이 거짓이라는 사실을 알았거나 알 수 있었음에도 불구하고 공익신고를 한 경우\n나. 공익신고와 관련하여 금품이나 근로관계상의 특혜를 요구하거나 그 밖에 부정한 목적으로 공익신고를 한 경우"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«공익신고등» : LegalTerm .publicReporting :=
  ⟨"공익신고등", "제2조제3호", "“공익신고등”이란 공익신고와 공익신고에 대한 조사ㆍ수사ㆍ소송 및 공익신고자 보호조치에 관련된 조사ㆍ소송 등에서 진술ㆍ증언하거나 자료를 제공하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«공익신고자» : LegalTerm .publicReporting :=
  ⟨"공익신고자", "제2조제4호", "“공익신고자”란 공익신고를 한 사람을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«공익신고자등» : LegalTerm .publicReporting :=
  ⟨"공익신고자등", "제2조제5호", "“공익신고자등”이란 공익신고자와 공익신고에 대한 조사ㆍ수사ㆍ소송 및 공익신고자 보호조치에 관련된 조사ㆍ소송 등에서 진술ㆍ증언하거나 자료를 제공한 사람을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«불이익조치» : LegalTerm .publicReporting :=
  ⟨"불이익조치", "제2조제6호", "“불이익조치”란 다음 각 목의 어느 하나에 해당하는 조치를 말한다.\n가. 파면, 해임, 해고, 그 밖에 신분상실에 해당하는 신분상의 불이익조치\n나. 징계, 정직, 감봉, 강등, 승진 제한, 그 밖에 부당한 인사조치\n다. 전보, 전근, 직무 미부여, 직무 재배치, 그 밖에 본인의 의사에 반하는 인사조치\n라. 성과평가 또는 동료평가 등에서의 차별과 그에 따른 임금 또는 상여금 등의 차별 지급\n마. 교육 또는 훈련 등 자기계발 기회의 취소, 예산 또는 인력 등 가용자원의 제한 또는 제거, 보안정보 또는 비밀정보 사용의 정지 또는 취급 자격의 취소, 그 밖에 근무조건 등에 부정적 영향을 미치는 차별 또는 조치\n바. 주의 대상자 명단 작성 또는 그 명단의 공개, 집단 따돌림, 폭행 또는 폭언, 그 밖에 정신적ㆍ신체적 손상을 가져오는 행위\n사. 직무에 대한 부당한 감사(監査) 또는 조사나 그 결과의 공개\n아. 인허가 등의 취소, 그 밖에 행정적 불이익을 주는 행위\n자. 물품계약 또는 용역계약의 해지(解止), 그 밖에 경제적 불이익을 주는 조치"⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«내부 공익신고자» : LegalTerm .publicReporting :=
  ⟨"내부 공익신고자", "제2조제7호", "“내부 공익신고자”란 다음 각 목의 어느 하나에 해당하는 공익신고자를 말한다.\n가. 피신고자인 공공기관(「부패방지 및 국민권익위원회의 설치와 운영에 관한 법률」 제2조제1호에 따른 공공기관을 말한다. 이하 같다), 기업, 법인, 단체 등에 소속되어 근무하거나 근무하였던 자\n나. 피신고자인 공공기관, 기업, 법인, 단체 등과 공사ㆍ용역계약 또는 그 밖의 계약에 따라 업무를 수행하거나 수행하였던 자\n다. 그 밖에 대통령령으로 정하는 자"⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제15조제1항. 공익신고등을 이유로 공익신고자등에게 불이익조치 금지. -/
abbrev retaliation (protectedPerson dueToReport adverse : Prop) : Prop :=
  protectedPerson ∧ dueToReport → ¬adverse

/-- 제26조제3항. 공익신고 보상금 신청. 법률관계 확정을 안 날과 확정일부터의 두 기간을 함께 적용한다. -/
abbrev rewardClaim (withinThreeFromKnowledge withinFiveFromFinal justCause : Prop) : Prop :=
  justCause ∨ (withinThreeFromKnowledge ∧ withinFiveFromFinal)

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조. 공익신고 중 각 호의 결합(어느 하나). -/
abbrev anyItem6 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제8조의3제3항. 내부 공익신고자에 대한 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem8s3p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제10조제2항. 조사기관등의 공익신고 처리 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제10조제2항제3호. 조사기관등의 공익신고 처리 중 ‘2회 이상’. -/
abbrev bound10p2i3 (times : Nat) : Prop :=
  times ≥ 2

/-- 제10조의2제2항. 공익신고 통합정보시스템 구축ㆍ운영 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation10s2p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제12조제3항. 공익신고자등의 비밀보장 의무 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation12p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제14조제7항. 책임의 감면 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation14p7 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제17조제2항. 보호조치 신청 중 ‘1년 이내’. -/
abbrev bound17p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제17조제2항. 보호조치 신청 중 ‘1년 이내’. -/
abbrev bound17p2n2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제18조제1항. 보호조치 신청의 각하 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제19조제2항. 보호조치 신청에 대한 조사 중 각 호의 결합(어느 하나). -/
abbrev anyItem19p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제20조제1항. 보호조치결정 등 중 ‘30일 이내’. -/
abbrev bound20p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제20조제2항. 보호조치결정 등 중 ‘30일 이내’. -/
abbrev bound20p2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제21조제1항. 보호조치결정 등의 확정 중 ‘30일 이내’. -/
abbrev bound21p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제21조의2제1항. 이행강제금 중 ‘3천만원 이하’(원 단위). -/
abbrev amount21s2p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제21조의2제3항. 이행강제금 중 ‘매년’의 주기. -/
abbrev annual21s2p3 (years : Nat) : Prop :=
  years = 1

/-- 제23조제2호. 불이익조치 추정 중 ‘2년 이내’. -/
abbrev bound23i2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제25조제2항. 협조 등의 요청 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation25p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제25조의2제1항. 정치 운동 등 신고의 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem25s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제26조제1항. 보상금 중 각 호의 결합(어느 하나). -/
abbrev anyItem26p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제26조제3항. 보상금 중 ‘3년 이내’. -/
abbrev bound26p3 (years : Nat) : Prop :=
  years ≤ 3

/-- 제26조제3항. 보상금 중 ‘5년 이내’. -/
abbrev bound26p3n2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제26조제4항. 보상금 중 ‘90일 이내’. -/
abbrev bound26p4 (days : Nat) : Prop :=
  days ≤ 90

/-- 제26조제5항. 보상금 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation26p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제26조의2. 보상금의 산정기준 중 ‘100분의 50 미만’. -/
abbrev ratio26s2 (part base : Nat) : Prop :=
  0 < base ∧ 100 * part < 50 * base

/-- 제26조의3제1항. 포상금 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem26s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제27조제1항. 구조금 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제29조제1항. 보상금등의 환수 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem29p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제29조제2항. 보상금등의 환수 등 중 ‘3개월 이내’. -/
abbrev bound29p2 (months : Nat) : Prop :=
  months ≤ 3

/-- 제29조의2제1항. 손해배상책임 중 ‘3배 이하’. -/
abbrev bound29s2p1 (multiple : Nat) : Prop :=
  multiple ≤ 3

/-- 제30조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조제1항. 벌칙 중 ‘5년 이하’. -/
abbrev bound30p1 (years : Nat) : Prop :=
  years ≤ 5

/-- 제30조제1항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount30p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제30조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제30조제2항. 벌칙 중 ‘3년 이하’. -/
abbrev bound30p2 (years : Nat) : Prop :=
  years ≤ 3

/-- 제30조제2항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount30p2 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제30조제3항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제30조제3항. 벌칙 중 ‘2년 이하’. -/
abbrev bound30p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제30조제3항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount30p3 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제30조의2. 양벌규정 중 위반 방지를 위한 상당한 주의ㆍ감독의 예외. -/
abbrev dueCare30s2 (diligentCare diligentSupervision : Prop) : Prop :=
  diligentCare ∧ diligentSupervision

/-- 제31조제1항. 과태료 중 ‘3천만원 이하’(원 단위). -/
abbrev amount31p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제31조제2항. 과태료 중 ‘2천만원 이하’(원 단위). -/
abbrev amount31p2 (won : Nat) : Prop :=
  won ≤ 20000000

end KoreanLaw.PublicReporting
