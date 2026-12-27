import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 장애예술인 문화예술 활동 지원에 관한 법률 -/

namespace KoreanLaw.DisabledArtists

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«장애예술인» : LegalTerm .disabledArtists :=
  ⟨"장애예술인", "제3조제1호", "“장애예술인”이란 다음 각 목의 어느 하나에 해당하는 사람 중 「문화예술진흥법」 제2조제1항제1호에 따른 문화예술 활동을 업(業)으로 하는 사람으로서 대통령령으로 정하는 사람을 말한다.\n가.「장애인복지법」 제32조에 따라 장애인등록증을 발급받은 사람\n나.「국가유공자 등 예우 및 지원에 관한 법률」 제6조의4에 따른 상이등급 중 어느 하나에 해당한다는 판정을 받은 사람"⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«문화시설» : LegalTerm .disabledArtists :=
  ⟨"문화시설", "제3조제2호", "“문화시설”이란 「문화예술진흥법」 제2조제1항제3호에서 정하는 시설을 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«장애예술인문화예술활동 지원위원회» : Institution .disabledArtists :=
  ⟨"장애예술인문화예술활동 지원위원회", "제7조제1항", .required, "기본계획 수립 및 장애예술인의 문화예술 활동 지원에 관한 주요 사항을 심의하기 위하여 문화체육관광부장관 소속으로 장애예술인문화예술활동 지원위원회(이하 “위원회”라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제1항. 장애예술인 지원 기본계획의 주기와 제7조 위원회 심의. -/
abbrev plan (years : Nat) (committeeReview adopted implemented : Prop) : Prop :=
  years = 5 ∧ committeeReview ∧ adopted ∧ implemented

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 기본계획의 수립 중 ‘5년마다’. -/
abbrev cycle6p1 (years : Nat) : Prop :=
  years = 5

/-- 제6조제2항. 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev allItems6p2 (item1 item2 item2s2 item3 item4 item5 item6 item7 item8 item9 : Prop) : Prop :=
  item1 ∧ item2 ∧ item2s2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9

/-- 제6조제3항. 기본계획의 수립 중 ‘매년’의 주기. -/
abbrev annual6p3 (years : Nat) : Prop :=
  years = 1

/-- 제6조제4항. 기본계획의 수립 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation6p4 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제2항. 장애예술인문화예술활동 지원위원회의 설치 중 ‘10명 이상 15명 이하’. -/
abbrev bound7p2 (people : Nat) : Prop :=
  people ≥ 10 ∧ people ≤ 15

/-- 제8조제1항. 실태조사 중 ‘3년마다’. -/
abbrev cycle8p1 (years : Nat) : Prop :=
  years = 3

/-- 제8조제2항. 실태조사 중 특별한 사정이 없는 경우의 요청 이행. -/
abbrev cooperation8p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제14조제3항. 전담기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem14p3 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.DisabledArtists
