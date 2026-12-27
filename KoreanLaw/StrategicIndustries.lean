import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국가첨단전략산업 경쟁력 강화 및 보호에 관한 특별조치법 -/

namespace KoreanLaw.StrategicIndustries

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«국가첨단전략기술» : LegalTerm .strategicIndustries :=
  ⟨"국가첨단전략기술", "제2조제1호", "“국가첨단전략기술”(이하 “전략기술”이라 한다)이란 공급망 안정화 등 국가ㆍ경제 안보에 미치는 영향 및 수출ㆍ고용 등 국민경제적 효과가 크고 연관산업에 미치는 파급효과가 현저한 기술로서 제11조에 따라 지정된 기술을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«국가첨단전략산업» : LegalTerm .strategicIndustries :=
  ⟨"국가첨단전략산업", "제2조제2호", "“국가첨단전략산업”(이하 “전략산업”이라 한다)이란 전략기술을 연구ㆍ개발 또는 사업화하거나 이에 필요한 제품 및 서비스를 제공하는 산업으로서 산업통상부장관이 고시하는 산업을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«국가첨단전략산업 특화단지» : LegalTerm .strategicIndustries :=
  ⟨"국가첨단전략산업 특화단지", "제2조제3호", "“국가첨단전략산업 특화단지”란 전략산업 및 전략기술(이하 “전략산업등”이라 한다) 관련 교육시설ㆍ연구시설 및 산업시설이 혁신생태계를 이루어 투자 및 기술개발이 촉진되도록 하기 위하여 제16조에 따라 지정된 지역을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«연대협력모델» : LegalTerm .strategicIndustries :=
  ⟨"연대협력모델", "제2조제4호", "“연대협력모델”이란 전략산업등과 관련된 둘 이상의 기업, 기관 또는 단체가 시장 활성화와 산업경쟁력 강화를 위하여 구축한 협력체계를 말한다."⟩

/-- 제9조제1항. 설치 선언. -/
def «설치».«국가첨단전략산업위원회» : Institution .strategicIndustries :=
  ⟨"국가첨단전략산업위원회", "제9조제1항", .required, "전략산업등의 육성 및 보호와 관련된 주요 정책 및 계획에 관한 다음 각 호의 사항을 심의ㆍ의결하기 위하여 국무총리 소속으로 국가첨단전략산업위원회(이하 “위원회”라 한다)를 둔다.\n1. 기본계획 및 실행계획의 수립ㆍ시행, 이행실적 점검 및 평가에 관한 사항\n2. 전략산업등의 육성ㆍ보호에 필요한 관계 법령의 개선 권고에 관한 사항\n3. 전략기술의 지정ㆍ변경 및 해제에 관한 사항\n4. 전략산업 특화단지의 조성ㆍ지정ㆍ해제 및 지원에 관한 사항\n5. 관계 중앙행정기관 및 지방자치단체의 전략산업등의 육성ㆍ보호 관련 특례에 관한 사항\n6. 전략산업등의 육성ㆍ보호 관련 고충처리에 관한 사항\n7. 전략산업 관련 기업, 기관 또는 단체 간 연대협력모델 선정 및 지원에 관한 사항\n8. 전략기술 관련 품목의 긴급수급안정화를 위한 조정에 관한 사항\n9. 전략기술 관련 전문인력 등의 지정에 관한 사항\n10. 전략기술을 보유한 자(이하 “전략기술보유자”라 한다)에 대한 지원에 관한 사항\n11. 그 밖에 전략산업등의 육성 및 보호와 관련하여 위원장이 필요하다고 인정하는 사항"⟩

/-- 제9조제4항. 설치 선언. -/
def «설치».«첨단전략산업조정위원회» : Institution .strategicIndustries :=
  ⟨"첨단전략산업조정위원회", "제9조제4항", .required, "위원회에서 심의ㆍ의결하는 사항을 미리 검토ㆍ조정하고 대통령령으로 정하는 바에 따라 위원회로부터 위임된 사항을 다루기 위하여 위원회에 첨단전략산업조정위원회(이하 “조정위원회”라 한다)를 두며, 조정위원회의 위원장은 산업통상부장관이 지명하는 산업통상부차관이 된다."⟩

/-- 제9조제5항. 설치 선언. -/
def «설치».«소위원회» : Institution .strategicIndustries :=
  ⟨"소위원회", "제9조제5항", .required, "조정위원회의 심의를 효율적으로 운영하기 위하여 대통령령으로 정하는 바에 따라 소위원회를 둔다."⟩

/-- 제20조제4항. 설치 선언. -/
def «설치».«지원협의체» : Institution .strategicIndustries :=
  ⟨"지원협의체", "제20조제4항", .optional, "특화단지 운영을 지원하기 위하여 관련 중앙행정기관, 지방자치단체, 공공기관 및 기업 등이 참여하는 지원협의체를 구성할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제19조제4항. 처리계획 제출 후 처리기간 연장을 요청할 수 있는 사유·횟수·기간. -/
abbrev extensionRequest (unavoidable : Prop) (priorRequests days : Nat) : Prop :=
  unavoidable ∧ priorRequests = 0 ∧ 0 < days ∧ days ≤ 15

/-- 제19조제5항. 처리계획 회신 또는 처리결과 통보 누락 시 제2항 요청일부터 60일 경과일에 처리 완료 간주. -/
abbrev deemedCompletion (planInTime resultInTime : Prop) (elapsedDays : Nat) : Prop :=
  ¬planInTime ∨ ¬resultInTime → elapsedDays = 60

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 전략산업등 육성ㆍ보호 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7

/-- 제6조제1항. 전략산업등 육성ㆍ보호 실행계획의 수립 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조제2항. 전략산업등 육성ㆍ보호 실행계획의 수립 중 ‘매년’의 주기. -/
abbrev annual6p2 (years : Nat) : Prop :=
  years = 1

/-- 제7조제1항. 전략산업등 현황조사 및 발전전망 예측 중 ‘매년’의 주기. -/
abbrev annual7p1 (years : Nat) : Prop :=
  years = 1

/-- 제9조제2항. 국가첨단전략산업위원회 중 ‘20명 이내’. -/
abbrev bound9p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제10조제1항. 긴급수급안정화를 위한 조정 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제10조제1항. 긴급수급안정화를 위한 조정 중 ‘6개월 이내’. -/
abbrev bound10p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제10조제3항. 긴급수급안정화를 위한 조정 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation10p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조제5항. 긴급수급안정화를 위한 조정 중 각 호의 결합(어느 하나). -/
abbrev anyItem10p5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제11조제4항. 전략기술의 지정ㆍ변경 및 해제 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation11p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제13조제3항. 전략기술보유자의 해외 인수ㆍ합병 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation13p3 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제14조제5항. 전략기술의 보호조치 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p5 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조. 전략기술 유출 및 침해행위 금지 중 각 호의 결합(어느 하나). -/
abbrev anyItem15 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제16조제3항. 전략산업 특화단지의 지정 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제1항. 특화단지의 지정 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제18조제2항. 특화단지육성시책 중 각 호의 결합(모두). -/
abbrev allItems18p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제19조제3항. 다른 법률에 따른 인ㆍ허가등의 신속처리 특례 중 ‘15일 이내’. -/
abbrev bound19p3 (days : Nat) : Prop :=
  days ≤ 15

/-- 제19조제3항. 다른 법률에 따른 인ㆍ허가등의 신속처리 특례 중 ‘30일 이내’. -/
abbrev bound19p3n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제19조제4항. 다른 법률에 따른 인ㆍ허가등의 신속처리 특례 중 ‘15일 이내’. -/
abbrev bound19p4 (days : Nat) : Prop :=
  days ≤ 15

/-- 제19조제4항. 다른 법률에 따른 인ㆍ허가등의 신속처리 특례 중 ‘15일 이내’. -/
abbrev bound19p4n2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제21조제3항. 특화단지 입주기관 지원 중 ‘20년 이내’. -/
abbrev bound21p3 (years : Nat) : Prop :=
  years ≤ 20

/-- 제21조제5항. 특화단지 입주기관 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p5 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제23조. 민원의 신속처리에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem23 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제25조제3항. 국가첨단전략기술개발사업의 추진 중 각 호의 결합(어느 하나). -/
abbrev anyItem25p3 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제28조. 다른 특별회계 등을 통한 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem28 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제29조제2항. 규제개선의 신청 등 중 ‘15일 이내’. -/
abbrev bound29p2 (days : Nat) : Prop :=
  days ≤ 15

/-- 제29조제3항. 규제개선의 신청 등 중 ‘45일 이내’. -/
abbrev bound29p3 (days : Nat) : Prop :=
  days ≤ 45

/-- 제29조제3항. 규제개선의 신청 등 중 ‘30일 이내’. -/
abbrev bound29p3n2 (days : Nat) : Prop :=
  days ≤ 30

/-- 제30조제2항. 규제개선 관리 및 감독 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem30p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제36조제2항. 계약에 의한 직업교육훈련과정 등의 설치 지원 중 ‘매년’의 주기. -/
abbrev annual36p2 (years : Nat) : Prop :=
  years = 1

/-- 제37조의3제2항. 교육공무원 등의 휴직 허용 중 ‘6개월 이상’. -/
abbrev bound37s3p2 (months : Nat) : Prop :=
  months ≥ 6

/-- 제38조제1항. 전략산업종합교육센터의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제38조제2항. 전략산업종합교육센터의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제50조제1항. 벌칙 중 ‘5년 이상’. -/
abbrev bound50p1 (years : Nat) : Prop :=
  years ≥ 5

/-- 제50조제1항. 벌칙 중 ‘20억원 이하’(원 단위). -/
abbrev amount50p1 (won : Nat) : Prop :=
  won ≤ 2000000000

/-- 제50조제2항. 벌칙 중 ‘20년 이하’. -/
abbrev bound50p2 (years : Nat) : Prop :=
  years ≤ 20

/-- 제50조제2항. 벌칙 중 ‘20억원 이하’(원 단위). -/
abbrev amount50p2 (won : Nat) : Prop :=
  won ≤ 2000000000

/-- 제50조제3항. 벌칙 중 ‘15년 이하’. -/
abbrev bound50p3 (years : Nat) : Prop :=
  years ≤ 15

/-- 제50조제3항. 벌칙 중 ‘15억원 이하’(원 단위). -/
abbrev amount50p3 (won : Nat) : Prop :=
  won ≤ 1500000000

/-- 제50조제4항. 벌칙 중 ‘5년 이하’. -/
abbrev bound50p4 (years : Nat) : Prop :=
  years ≤ 5

/-- 제50조제4항. 벌칙 중 ‘5억원 이하’(원 단위). -/
abbrev amount50p4 (won : Nat) : Prop :=
  won ≤ 500000000

/-- 제50조제5항. 벌칙 중 ‘1년 이하’. -/
abbrev bound50p5 (years : Nat) : Prop :=
  years ≤ 1

/-- 제50조제5항. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount50p5 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제51조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount51p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.StrategicIndustries
