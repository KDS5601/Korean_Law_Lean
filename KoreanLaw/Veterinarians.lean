import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 수의사법 -/

namespace KoreanLaw.Veterinarians

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«수의사» : LegalTerm .veterinarians :=
  ⟨"수의사", "제2조제1호", "\"수의사\"란 수의업무를 담당하는 사람으로서 농림축산식품부장관의 면허를 받은 사람을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«동물» : LegalTerm .veterinarians :=
  ⟨"동물", "제2조제2호", "\"동물\"이란 소, 말, 돼지, 양, 개, 토끼, 고양이, 조류(鳥類), 꿀벌, 수생동물(水生動物), 그 밖에 대통령령으로 정하는 동물을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«동물진료업» : LegalTerm .veterinarians :=
  ⟨"동물진료업", "제2조제3호", "\"동물진료업\"이란 동물을 진료[동물의 사체 검안(檢案)을 포함한다. 이하 같다]하거나 동물의 질병을 예방하는 업(業)을 말한다."⟩

/-- 제2조제3호의2. 정의 선언. -/
def «정의».«동물보건사» : LegalTerm .veterinarians :=
  ⟨"동물보건사", "제2조제3호의2", "\"동물보건사\"란 동물병원 내에서 수의사의 지도 아래 동물의 간호 또는 진료 보조 업무에 종사하는 사람으로서 농림축산식품부장관의 자격인정을 받은 사람을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«동물병원» : LegalTerm .veterinarians :=
  ⟨"동물병원", "제2조제4호", "\"동물병원\"이란 동물진료업을 하는 장소로서 제17조에 따른 신고를 한 진료기관을 말한다."⟩

/-- 제23조제1항. 설치 선언. -/
def «설치».«대한수의사회» : Institution .veterinarians :=
  ⟨"대한수의사회", "제23조제1항", .required, "수의사는 수의업무의 적정한 수행과 수의학술의 연구ㆍ보급 및 수의사의 윤리 확립을 위하여 대통령령으로 정하는 바에 따라 대한수의사회(이하 \"수의사회\"라 한다)를 설립하여야 한다."⟩

/-- 제25조의2제1항. 설치 선언. -/
def «설치».«윤리위원회» : Institution .veterinarians :=
  ⟨"윤리위원회", "제25조의2제1항", .required, "수의사회는 제32조의2에 따른 면허효력 정지처분 요구에 관한 사항 등을 심의ㆍ의결하기 위하여 윤리위원회를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제18조. 동물병원 개설자의 관할 시장·군수에 대한 지체 없는 신고와 단기 휴업 예외. -/
abbrev closure (closed suspended reportedImmediately : Prop) (breakDays : Nat) : Prop :=
  closed ∨ (suspended ∧ breakDays > 30) → reportedImmediately

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제3조의2제1항. 동물의료 육성ㆍ발전 종합계획의 수립 등 중 ‘5년마다’. -/
abbrev cycle3s2p1 (years : Nat) : Prop :=
  years = 5

/-- 제3조의2제2항. 동물의료 육성ㆍ발전 종합계획의 수립 등 중 각 호의 결합(모두). -/
abbrev allItems3s2p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5

/-- 제3조의2제3항. 동물의료 육성ㆍ발전 종합계획의 수립 등 중 ‘매년’의 주기. -/
abbrev annual3s2p3 (years : Nat) : Prop :=
  years = 1

/-- 제5조. 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem5 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제8조제1항. 수의사 국가시험 중 ‘매년’의 주기. -/
abbrev annual8p1 (years : Nat) : Prop :=
  years = 1

/-- 제9조제1항. 응시자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제1항제1호. 응시자격 중 ‘6개월 이내’. -/
abbrev bound9p1i1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제12조의2제2항. 처방대상 동물용 의약품에 대한 처방전의 발급 등 중 ‘3일 이내’. -/
abbrev bound12s2p2 (days : Nat) : Prop :=
  days ≤ 3

/-- 제14조. 신고 중 ‘3년마다’. -/
abbrev cycle14 (years : Nat) : Prop :=
  years = 3

/-- 제16조의2제1항. 동물보건사의 자격 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s2p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제16조의2제1항제1호. 동물보건사의 자격 중 ‘6개월 이내’. -/
abbrev bound16s2p1i1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제16조의2제1항제2호. 동물보건사의 자격 중 ‘1년 이상’. -/
abbrev bound16s2p1i2 (years : Nat) : Prop :=
  years ≥ 1

/-- 제16조의3제1항. 동물보건사의 자격시험 중 ‘매년’의 주기. -/
abbrev annual16s3p1 (years : Nat) : Prop :=
  years = 1

/-- 제16조의4제2항. 양성기관의 평가인증 중 각 호의 결합(어느 하나). -/
abbrev anyItem16s4p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제17조제2항. 개설 중 각 호의 결합(어느 하나). -/
abbrev anyItem17p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제17조의5제2항. 검사ㆍ측정기관의 지정 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem17s5p2 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제17조의5제2항. 검사ㆍ측정기관의 지정 등 중 ‘6개월 이내’. -/
abbrev bound17s5p2 (months : Nat) : Prop :=
  months ≤ 6

/-- 제18조. 휴업ㆍ폐업의 신고 중 ‘30일 이내’. -/
abbrev bound18 (days : Nat) : Prop :=
  days ≤ 30

/-- 제20조의4제2항. 진료비용 등에 관한 현황의 조사ㆍ분석 등 중 정당한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation20s4p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제21조제3항. 공수의 중 각 호의 결합(어느 하나). -/
abbrev anyItem21p3 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제22조의5. 동물진료법인의 설립 허가 취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem22s5 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제32조제1항. 면허의 취소 및 면허효력의 정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제32조제1항제2호. 면허의 취소 및 면허효력의 정지 중 ‘3회 이상’. -/
abbrev bound32p1i2 (times : Nat) : Prop :=
  times ≥ 3

/-- 제32조제2항. 면허의 취소 및 면허효력의 정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p2 (item1 item2 item3 item4 item5 item6 item7 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7

/-- 제32조제2항. 면허의 취소 및 면허효력의 정지 중 ‘1년 이내’. -/
abbrev bound32p2 (years : Nat) : Prop :=
  years ≤ 1

/-- 제32조제3항. 면허의 취소 및 면허효력의 정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem32p3 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제33조. 동물진료업의 정지 중 각 호의 결합(어느 하나). -/
abbrev anyItem33 (item1 item2 item3 item4 item5 item6 item7 item7s2 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item7s2 ∨ item8

/-- 제33조. 동물진료업의 정지 중 ‘1년 이내’. -/
abbrev bound33 (years : Nat) : Prop :=
  years ≤ 1

/-- 제33조제1호. 동물진료업의 정지 중 ‘3개월 이내’. -/
abbrev bound33i1 (months : Nat) : Prop :=
  months ≤ 3

/-- 제33조의2제1항. 과징금 처분 중 ‘5천만원 이하’(원 단위). -/
abbrev amount33s2p1 (won : Nat) : Prop :=
  won ≤ 50000000

/-- 제36조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem36 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제38조. 수수료 중 각 호의 결합(어느 하나). -/
abbrev anyItem38 (item1 item2 item2s2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item2s2 ∨ item3 ∨ item4

/-- 제38조의2제2항. 벌칙 적용에서 공무원 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem38s2p2 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제39조제1항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제39조제1항. 벌칙 중 ‘2년 이하’. -/
abbrev bound39p1 (years : Nat) : Prop :=
  years ≤ 2

/-- 제39조제1항. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount39p1 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제39조제2항. 벌칙 중 각 호의 결합(어느 하나). -/
abbrev anyItem39p2 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제39조제2항. 벌칙 중 ‘300만원 이하’(원 단위). -/
abbrev amount39p2 (won : Nat) : Prop :=
  won ≤ 3000000

/-- 제41조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제41조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount41p1 (won : Nat) : Prop :=
  won ≤ 5000000

/-- 제41조제2항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem41p2 (item1 item1s2 item1s3 item1s4 item1s5 item1s6 item1s7 item1s8 item2 item2s2 item2s3 item3 item4 item4s2 item5 item6 item6s2 item6s3 item6s4 item6s5 item7 item7s2 item8 item9 : Prop) : Prop :=
  item1 ∨ item1s2 ∨ item1s3 ∨ item1s4 ∨ item1s5 ∨ item1s6 ∨ item1s7 ∨ item1s8 ∨ item2 ∨ item2s2 ∨ item2s3 ∨ item3 ∨ item4 ∨ item4s2 ∨ item5 ∨ item6 ∨ item6s2 ∨ item6s3 ∨ item6s4 ∨ item6s5 ∨ item7 ∨ item7s2 ∨ item8 ∨ item9

/-- 제41조제2항. 과태료 중 ‘100만원 이하’(원 단위). -/
abbrev amount41p2 (won : Nat) : Prop :=
  won ≤ 1000000

/-- 제41조제2항제1호의7. 과태료 중 ‘3일 이내’. -/
abbrev bound41p2i1s7 (days : Nat) : Prop :=
  days ≤ 3

end KoreanLaw.Veterinarians
