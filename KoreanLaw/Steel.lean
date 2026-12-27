import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 철강산업 경쟁력 강화 및 탄소중립 전환을 위한 특별법 -/

namespace KoreanLaw.Steel

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«철강산업» : LegalTerm .steel :=
  ⟨"철강산업", "제2조제1호", "“철강산업”이란 철광석으로부터 주철이나 강철을 생산하거나 이를 가공하여 제품을 생산하는 금속 공업 등 산업통상부령으로 정하는 산업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«철강사업자» : LegalTerm .steel :=
  ⟨"철강사업자", "제2조제2호", "“철강사업자”란 철강산업을 영위하는 사업자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«저탄소철강» : LegalTerm .steel :=
  ⟨"저탄소철강", "제2조제3호", "“저탄소철강”이란 온실가스를 감축하는 기술을 적용하여 생산한 철강으로 제17조에 따라 인증받은 철강을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«저탄소철강기술» : LegalTerm .steel :=
  ⟨"저탄소철강기술", "제2조제4호", "“저탄소철강기술”이란 철강산업의 탄소중립 전환과 관련된 기술로서 제10조에 따라 선정된 기술을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«저탄소철강특구» : LegalTerm .steel :=
  ⟨"저탄소철강특구", "제2조제5호", "“저탄소철강특구”란 철강산업의 탄소중립 전환을 위한 혁신생태계를 조성하여 국내외 투자, 저탄소철강기술의 연구개발 및 관련 제품의 제조ㆍ공급 등이 촉진되도록 하기 위하여 제23조에 따라 지정된 지역을 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«협력모델» : LegalTerm .steel :=
  ⟨"협력모델", "제2조제6호", "“협력모델”이란 철강산업 분야에서 수요기업 사이 또는 공급기업 사이의 수평적 협력, 수요ㆍ공급 기업 사이의 수직적 협력 등 참여하는 기업 간에 상호이익을 위하여 구축한 협력체계를 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«재생철자원» : LegalTerm .steel :=
  ⟨"재생철자원", "제2조제7호", "“재생철자원”이란 철강재 생산ㆍ가공 과정, 사용 후 철강제품에서 발생하여 철강 생산에 재이용되는 금속류로서 산업통상부령으로 정하는 금속류를 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«사업재편» : LegalTerm .steel :=
  ⟨"사업재편", "제2조제8호", "“사업재편”이란 「기업 활력 제고를 위한 특별법」 제2조제2호에 따른 사업재편을 말한다."⟩

/-- 제2조제9호. 정의 선언. -/
def «정의».«사업재편계획» : LegalTerm .steel :=
  ⟨"사업재편계획", "제2조제9호", "“사업재편계획”이란 「기업 활력 제고를 위한 특별법」 제2조제3호에 따른 사업재편계획을 말한다."⟩

/-- 제2조제10호. 정의 선언. -/
def «정의».«사업재편 승인기업» : LegalTerm .steel :=
  ⟨"사업재편 승인기업", "제2조제10호", "“사업재편 승인기업”이란 「기업 활력 제고를 위한 특별법」 제10조에 따라 사업재편계획의 승인을 받은 철강사업자를 말한다."⟩

/-- 제9조제1항. 설치 선언. -/
def «설치».«철강산업경쟁력강화특별위원회» : Institution .steel :=
  ⟨"철강산업경쟁력강화특별위원회", "제9조제1항", .required, "철강산업의 경쟁력 강화 및 탄소중립 전환과 관련된 주요 정책 및 계획에 관한 다음 각 호의 사항을 심의ㆍ의결하기 위하여 국무총리 소속으로 철강산업경쟁력강화특별위원회(이하 “위원회”라 한다)를 둔다.\n1. 기본계획 및 실행계획의 수립ㆍ시행, 이행실적 점검 및 평가에 관한 사항\n2. 저탄소철강기술의 선정, 개발 및 관련 설비 도입 지원에 관한 사항\n3. 철강 제조 및 공급 등을 위한 기반시설 조성 및 지원에 관한 사항\n4. 철강산업의 경쟁력 강화 및 탄소중립 전환에 필요한 관계 법령 및 제도의 정비에 관한 사항\n5. 저탄소철강 협력모델의 선정 및 지원 등에 관한 사항\n6. 철강산업의 경쟁력 강화 및 탄소중립 전환과 관련된 고충처리에 관한 사항\n7. 그 밖에 철강산업의 경쟁력 강화 및 탄소중립 전환과 관련하여 위원장이 필요하다고 인정하는 사항"⟩

/-- 제9조제4항. 설치 선언. -/
def «설치».«철강산업조정위원회» : Institution .steel :=
  ⟨"철강산업조정위원회", "제9조제4항", .required, "위원회에서 심의ㆍ의결하는 사항을 미리 검토ㆍ조정하고 대통령령으로 정하는 바에 따라 위원회로부터 위임된 사항을 다루기 위하여 위원회에 철강산업조정위원회(이하 “조정위원회”라 한다)를 두며, 조정위원회의 위원장은 산업통상부차관이 된다."⟩

/-- 제9조제5항. 설치 선언. -/
def «설치».«특별위원회» : Institution .steel :=
  ⟨"특별위원회", "제9조제5항", .optional, "위원회는 필요한 경우 위원회의 위원 또는 외부 전문가로 구성되는 분야별 전문위원회 또는 철강산업의 경쟁력 강화 및 탄소중립 전환과 관련한 현안을 논의하기 위한 특별위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제5조제1항. 철강산업 경쟁력 강화 및 탄소중립 전환 기본계획. -/
abbrev plan (adopted implemented : Prop) (years : Nat) : Prop :=
  years = 5 ∧ adopted ∧ implemented

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제5조제2항. 철강산업 경쟁력 강화 및 탄소중립 전환에 관한 기본계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 item14 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13 ∧ item14

/-- 제5조제5항. 철강산업 경쟁력 강화 및 탄소중립 전환에 관한 기본계획의 수립 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제1항. 철강산업 경쟁력 강화 및 탄소중립 전환에 관한 실행계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual6p1 (years : Nat) : Prop :=
  years = 1

/-- 제6조제2항. 철강산업 경쟁력 강화 및 탄소중립 전환에 관한 실행계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual6p2 (years : Nat) : Prop :=
  years = 1

/-- 제7조제1항. 철강산업의 현황조사 및 발전전망 예측 중 ‘매년’의 주기. -/
abbrev annual7p1 (years : Nat) : Prop :=
  years = 1

/-- 제9조제2항. 철강산업경쟁력강화특별위원회 중 ‘20명 이내’. -/
abbrev bound9p2 (people : Nat) : Prop :=
  people ≤ 20

/-- 제9조제6항. 철강산업경쟁력강화특별위원회 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation9p6 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제10조제4항. 저탄소철강기술의 선정 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation10p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제18조제1항. 인증의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제18조제1항제3호. 인증의 취소 등 중 ‘1년 이내’. -/
abbrev bound18p1i3 (years : Nat) : Prop :=
  years ≤ 1

/-- 제18조제1항제3호. 인증의 취소 등 중 ‘1년 이상’. -/
abbrev bound18p1i3n2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제20조제1항. 인증기관의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem20p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제20조제1항제6호. 인증기관의 지정 취소 등 중 ‘1년 이상’. -/
abbrev bound20p1i6 (years : Nat) : Prop :=
  years ≥ 1

/-- 제24조. 철강특구의 지정 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem24 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제25조. 철강특구에 대한 지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem25 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제32조제3항. 철강산업 전문인력 양성기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제32조제3항제4호. 철강산업 전문인력 양성기관의 지정 등 중 ‘1년 이상’. -/
abbrev bound32p3i4 (years : Nat) : Prop :=
  years ≥ 1

/-- 제37조제1항. 기업결합 신고에 관한 특례 중 ‘30일 이내’. -/
abbrev bound37p1 (days : Nat) : Prop :=
  days ≤ 30

/-- 제38조제1항. 공동행위에 관한 특례 중 각 호의 결합(어느 하나). -/
abbrev anyItem38p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제38조제2항. 공동행위에 관한 특례 중 각 호의 결합(모두). -/
abbrev allItems38p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제45조. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem45 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제45조. 벌칙 중 ‘2년 이하’. -/
abbrev bound45 (years : Nat) : Prop :=
  years ≤ 2

/-- 제45조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount45 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제46조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount46p1 (won : Nat) : Prop :=
  won ≤ 10000000

end KoreanLaw.Steel
