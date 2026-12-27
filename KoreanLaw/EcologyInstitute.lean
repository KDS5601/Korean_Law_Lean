import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국립생태원의 설립 및 운영에 관한 법률 -/

namespace KoreanLaw.EcologyInstitute

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제5조의2제1항. 설치 선언. -/
def «설치».«멸종위기종복원센터» : Institution .ecologyInstitute :=
  ⟨"멸종위기종복원센터", "제5조의2제1항", .required, "멸종위기 야생생물의 보전을 위한 업무를 체계적으로 추진하기 위하여 국립생태원에 멸종위기종복원센터(이하 “복원센터”라 한다)를 설치한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제30조. 국립생태원 이외의 자가 국립생태원 또는 유사 명칭을 사용하는 금지행위. -/
abbrev reservedName (entitledEntity usesExact usesSimilar : Prop) : Prop :=
  ¬entitledEntity ∧ (usesExact ∨ usesSimilar)

/-- 제32조. 형법 제129조부터 제132조까지 적용 시 공무원 의제. 대상은 다음과 같다.
국립생태원의 임직원(제28조에 따라 국립생태원에 파견된 자를 포함한다). -/
abbrev briberyStatus (listedPerson treatedAsOfficial : Prop) (criminalArticle : Nat) : Prop :=
  listedPerson ∧ 129 ≤ criminalArticle ∧ criminalArticle ≤ 132 → treatedAsOfficial

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조제1항. 정관 중 각 호의 결합(모두). -/
abbrev allItems4p1 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 item11 item12 item13 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11 ∧ item12 ∧ item13

/-- 제6조제1항. 임원 중 ‘15명 이내’. -/
abbrev bound6p1 (people : Nat) : Prop :=
  people ≤ 15

/-- 제7조제4항. 임원의 직무 중 ‘매년’의 주기. -/
abbrev annual7p4 (years : Nat) : Prop :=
  years = 1

/-- 제9조제1항. 임원의 결격사유 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제9조제4항. 임원의 결격사유 등 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p4 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제11조제4항. 이사회 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes11p4 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제23조. 결산서의 제출 중 ‘2개월 이내’. -/
abbrev bound23 (months : Nat) : Prop :=
  months ≤ 2

/-- 제33조. 벌칙 중 ‘2년 이하’. -/
abbrev bound33 (years : Nat) : Prop :=
  years ≤ 2

/-- 제33조. 벌칙 중 ‘2천만원 이하’(원 단위). -/
abbrev amount33 (won : Nat) : Prop :=
  won ≤ 20000000

/-- 제34조제1항. 과태료 중 각 호의 결합(어느 하나). -/
abbrev anyItem34p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

/-- 제34조제1항. 과태료 중 ‘500만원 이하’(원 단위). -/
abbrev amount34p1 (won : Nat) : Prop :=
  won ≤ 5000000

end KoreanLaw.EcologyInstitute
