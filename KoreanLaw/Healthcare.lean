import KoreanLaw.Core

/-! 보건의료기본법 -/

namespace KoreanLaw.Healthcare

/-- 제10조제1항. 국가의 보호를 받을 권리. -/
abbrev healthRight (citizen personalHealthProtection familyHealthProtection : Prop) : Prop :=
  citizen → personalHealthProtection ∧ familyHealthProtection

/-- 제11조제1항. 보건의료시책의 공개청구권. -/
abbrev informationRight (citizen mayRequestPolicyDisclosure : Prop) : Prop :=
  citizen → mayRequestPolicyDisclosure

/-- 제12조. 설명을 들은 뒤 동의 여부를 결정할 권리. -/
abbrev selfDetermination (sufficientExplanation subsequentChoice : Prop) : Prop :=
  sufficientExplanation ∧ subsequentChoice

/-- 제13조. 보건의료 관련 비밀 보장. -/
abbrev confidentiality (bodilyPrivacy healthPrivacy personalPrivacy : Prop) : Prop :=
  bodilyPrivacy ∧ healthPrivacy ∧ personalPrivacy

/-- 제14조제1항. 국민의 건강 보호·증진과 비용 부담. -/
abbrev responsibility (healthEfforts bearsCostsUnderLaw : Prop) : Prop :=
  healthEfforts ∧ bearsCostsUnderLaw

/-- 제15조제1항. 보건의료발전계획 수립. -/
abbrev developmentPlan (consultation deliberation : Prop) (intervalYears : Nat) : Prop :=
  consultation ∧ deliberation ∧ intervalYears = 5

/-- 제21조제1항. 위원회의 구성의 수치 요건 ‘25명 이내’. -/
abbrev bound21p1 (persons : Nat) : Prop := persons ≤ 25

/-- 제23조의2제4항. 수급추계위원회의 수치 요건 ‘15명 이내’. -/
abbrev bound23a2p4 (persons : Nat) : Prop := persons ≤ 15

/-- 제23조의2제6항. 수급추계위원회 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem23a2p6
    (item1 : Prop) -- 보건의료 공급자를 대표하는 단체로서 제1항 각 호에 따른 보건의료인력 직종별 단체 및 「의료법」 제52조에 따른 의료기관단체가 추천하는 전문가
    (item2 : Prop) -- 보건의료 수요자를 대표하는 단체로서 노동자단체, 소비자ㆍ환자 관련 시민단체 등이 추천하는 전문가
    (item3 : Prop) -- 보건의료 관련 학회, 연구기관 등이 추천하는 전문가
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제23조의2제6항. 수급추계위원회의 수치 요건 ‘7일 이상’. -/
abbrev bound23a2p6 (days : Nat) : Prop := days ≥ 7

/-- 제23조의3제1항. 의료인력수급추계센터 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem23a3p1
    (item1 : Prop) -- 「정부출연연구기관 등의 설립ㆍ운영 및 육성에 관한 법률」에 따라 설립된 정부출연연구기관
    (item2 : Prop) -- 「공공기관의 운영에 관한 법률」에 따른 공공기관
    : Prop :=
  item1 ∨ item2

/-- 제26조의2제3항. 보건의료인력 업무조정위원회의 수치 요건 ‘3명 이내’. -/
abbrev bound26a2p3n1 (persons : Nat) : Prop := persons ≤ 3

/-- 제26조의2제3항. 보건의료인력 업무조정위원회의 수치 요건 ‘50명 이상’. -/
abbrev bound26a2p3n2 (persons : Nat) : Prop := persons ≥ 50

/-- 제26조의2제3항. 보건의료인력 업무조정위원회의 수치 요건 ‘100명 이하’. -/
abbrev bound26a2p3n3 (persons : Nat) : Prop := persons ≤ 100

/-- 제26조의2제6항. 보건의료인력 업무조정위원회의 수치 요건 ‘25명 이내’. -/
abbrev bound26a2p6 (persons : Nat) : Prop := persons ≤ 25

/-- 제37조의3제1항. 기후변화에 따른 국민건강영향평가 등의 주기 중 ‘5년마다’. -/
def intervalYears37a3p1 : Nat := 5

/-- 제37조의4제1항. 전담기관의 지정 등 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem37a4p1
    (item1 : Prop) -- 국공립 연구기관
    (item2 : Prop) -- 「고등교육법」 제2조에 따른 학교(부설 연구기관을 포함한다)
    (item3 : Prop) -- 「정부출연연구기관 등의 설립ㆍ운영 및 육성에 관한 법률」 제2조에 따른 정부출연연구기관
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제55조제1항. 보건의료 실태조사의 주기 중 ‘5년마다’. -/
def intervalYears55p1 : Nat := 5

end KoreanLaw.Healthcare
