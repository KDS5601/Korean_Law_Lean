import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 임업 및 산촌 진흥촉진에 관한 법률 -/

namespace KoreanLaw.ForestryPromotion

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«임업» : LegalTerm .forestryPromotion :=
  ⟨"임업", "제2조제1호", "“임업”이란 영림업(「산림문화ㆍ휴양에 관한 법률」과 「수목원ㆍ정원의 조성 및 진흥에 관한 법률」에 따른 자연휴양림, 수목원 및 정원의 조성 또는 관리ㆍ운영을 포함한다), 임산물생산업, 임산물유통ㆍ가공업, 야생조수사육업과 이에 딸린 업으로서 농림축산식품부령으로 정하는 업을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«임업인» : LegalTerm .forestryPromotion :=
  ⟨"임업인", "제2조제2호", "“임업인”이란 임업에 종사하는 자로서 대통령령으로 정하는 자를 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«임산물» : LegalTerm .forestryPromotion :=
  ⟨"임산물", "제2조제3호", "“임산물”이란 「산림자원의 조성 및 관리에 관한 법률」 제2조제7호의 임산물을 말한다."⟩

/-- 제2조제3호의2. 정의 선언. -/
def «정의».«특별관리임산물» : LegalTerm .forestryPromotion :=
  ⟨"특별관리임산물", "제2조제3호의2", "“특별관리임산물”이란 소비자의 보호 및 품질향상을 위하여 특별한 관리가 필요한 임산물로서 산양삼과 그 밖에 대통령령으로 정하는 임산물(건조된 것을 포함한다)을 말한다."⟩

/-- 제2조제3호의3. 정의 선언. -/
def «정의».«산양삼» : LegalTerm .forestryPromotion :=
  ⟨"산양삼", "제2조제3호의3", "“산양삼”이란 「산지관리법」 제2조제1호의 산지에서 재배하고, 이 법 제18조의4에 따른 품질검사에 합격한 오갈피나무과(科) 인삼속(人蔘屬) 식물을 말한다."⟩

/-- 제2조제3호의4. 정의 선언. -/
def «정의».«임업기계장비» : LegalTerm .forestryPromotion :=
  ⟨"임업기계장비", "제2조제3호의4", "“임업기계장비”란 임업분야에 사용되는 기계, 장비 및 도구로서 농림축산식품부령으로 정하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«임업후계자» : LegalTerm .forestryPromotion :=
  ⟨"임업후계자", "제2조제4호", "“임업후계자”란 임업의 계승ㆍ발전을 위하여 임업을 영위할 의사와 능력이 있는 사람으로서 농림축산식품부령으로 정하는 요건을 갖춘 사람을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«독림가» : LegalTerm .forestryPromotion :=
  ⟨"독림가", "제2조제5호", "“독림가(篤林家)”란 산림을 모범적으로 경영하고 있는 자로서 대통령령으로 정하는 요건을 갖춘 자를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«산촌» : LegalTerm .forestryPromotion :=
  ⟨"산촌", "제2조제6호", "“산촌”이란 「산림기본법」 제3조제2호에 따른 지역을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«산촌진흥지역» : LegalTerm .forestryPromotion :=
  ⟨"산촌진흥지역", "제2조제7호", "“산촌진흥지역”이란 「산림기본법」 제28조제1항에 따라 지정된 지역을 말한다."⟩

/-- 제2조제8호. 정의 선언. -/
def «정의».«산촌진흥특화사업» : LegalTerm .forestryPromotion :=
  ⟨"산촌진흥특화사업", "제2조제8호", "“산촌진흥특화사업”이란 산촌지역에 특화된 산림과 산림자원을 활용하여 산촌을 자연친화적으로 개발함으로써 산촌에 거주하는 주민의 소득을 안정적으로 확보하고 삶의 질을 개선하기 위한 사업을 말한다."⟩

/-- 제29조의2제1항. 설치 선언. -/
def «설치».«한국임업진흥원» : Institution .forestryPromotion :=
  ⟨"한국임업진흥원", "제29조의2제1항", .required, "산림청장은 임업인의 산림경영정보 및 임산물 생산 유통ㆍ정보 지원 등을 통한 산림소득 증대 및 산업화 촉진을 위하여 한국임업진흥원을 설립한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제24조제1항. 산림청장 산촌 기초조사 주기와 범위. -/
abbrev survey (nationwide mountainVillagesCovered : Prop) (years : Nat) : Prop :=
  years = 10 ∧ nationwide ∧ mountainVillagesCovered

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조의2제1항. 임업인의 날 중 ‘매년’의 주기. -/
abbrev annual3s2p1 (years : Nat) : Prop :=
  years = 1

/-- 제9조의3제1항. 전문교육기관 지정의 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9s3p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제9조의3제1항제3호. 전문교육기관 지정의 취소 등 중 ‘2년 이내’. -/
abbrev bound9s3p1i3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제9조의3제1항제3호. 전문교육기관 지정의 취소 등 중 ‘2년 이상’. -/
abbrev bound9s3p1i3n2 (years : Nat) : Prop :=
  years ≥ 2

/-- 제9조의3제2항. 전문교육기관 지정의 취소 등 중 ‘1년 이내’. -/
abbrev bound9s3p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제9조의3제2항. 전문교육기관 지정의 취소 등 중 ‘2년 이내’. -/
abbrev bound9s3p2n2 (years : Nat) : Prop :=
  years ≤ 2

/-- 제16조제1항. 산림의 이용ㆍ지원 중 각 호의 결합(어느 하나). -/
abbrev anyItem16p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제17조제3항. 임업후계자 등의 육성 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제18조의2제2항. 특별관리임산물의 생산 중 ‘10일 이내’. -/
abbrev bound18s2p2 (days : Nat) : Prop :=
  days ≤ 10

/-- 제18조의2제4항. 특별관리임산물의 생산 중 ‘2일 이내’. -/
abbrev bound18s2p4 (days : Nat) : Prop :=
  days ≤ 2

/-- 제18조의9제2항. 통계조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation18s9p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제18조의14. 품질인증의 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s14 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제18조의16제1항. 품질인증기관의 지정 취소 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem18s16p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제18조의16제1항. 품질인증기관의 지정 취소 등 중 ‘6개월 이내’. -/
abbrev bound18s16p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제18조의16제1항제6호. 품질인증기관의 지정 취소 등 중 ‘1년 이상’. -/
abbrev bound18s16p1i6 (years : Nat) : Prop :=
  years ≥ 1

/-- 제20조. 임업진흥권역의 지정변경 또는 해제 중 각 호의 결합(어느 하나). -/
abbrev anyItem20 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제21조의2제3항. 특수용도목재생산구역의 지정ㆍ해제 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem21s2p3 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제23조제6항. 산촌진흥기본계획의 수립 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation23p6 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제27조의3제4항. 산촌활성화지원센터의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem27s3p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제27조의3제4항제3호. 산촌활성화지원센터의 지정 등 중 ‘1년 이상’. -/
abbrev bound27s3p4i3 (years : Nat) : Prop :=
  years ≥ 1

/-- 제30조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem30 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제30조의2. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem30s2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제31조의2. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem31s2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제32조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제32조제1항. 벌칙 중 ‘3년 이하’. -/
abbrev bound32p1 (years : Nat) : Prop :=
  years ≤ 3

/-- 제32조제1항. 벌칙 중 ‘3천만원 이하’(원 단위). -/
abbrev amount32p1 (won : Nat) : Prop :=
  won ≤ 30000000

/-- 제32조제2항. 벌칙 중 ‘5년 이하’. -/
abbrev bound32p2 (years : Nat) : Prop :=
  years ≤ 5

/-- 제32조제2항. 벌칙 중 ‘5천만원 이하’(원 단위). -/
abbrev amount32p2 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제33조. 벌칙 중 ‘1년 이하’. -/
abbrev bound33 (years : Nat) : Prop :=
  years ≤ 1

/-- 제33조. 벌칙 중 ‘1천만원 이하’(원 단위). -/
abbrev amount33 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제34조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 item3 item4 item5 item6 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6

/-- 제34조제1항. 과태료 중 ‘1천만원 이하’(원 단위). -/
abbrev amount34p1 (won : Nat) : Prop :=
  won ≤ 10000000

/-- 제34조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제34조제2항. 과태료 중 ‘5백만원 이하’(원 단위). -/
abbrev amount34p2 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.ForestryPromotion
