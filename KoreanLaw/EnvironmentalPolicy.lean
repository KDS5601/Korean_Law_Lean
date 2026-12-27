import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 환경정책기본법 -/

namespace KoreanLaw.EnvironmentalPolicy

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제3조제1호. 정의 선언. -/
def «정의».«환경» : LegalTerm .environmentalPolicy :=
  ⟨"환경", "제3조제1호", "“환경”이란 자연환경과 생활환경을 말한다."⟩

/-- 제3조제2호. 정의 선언. -/
def «정의».«자연환경» : LegalTerm .environmentalPolicy :=
  ⟨"자연환경", "제3조제2호", "“자연환경”이란 지하ㆍ지표(해양을 포함한다) 및 지상의 모든 생물과 이들을 둘러싸고 있는 비생물적인 것을 포함한 자연의 상태(생태계 및 자연경관을 포함한다)를 말한다."⟩

/-- 제3조제3호. 정의 선언. -/
def «정의».«생활환경» : LegalTerm .environmentalPolicy :=
  ⟨"생활환경", "제3조제3호", "“생활환경”이란 대기, 물, 토양, 폐기물, 소음ㆍ진동, 악취, 일조(日照), 인공조명, 화학물질 등 사람의 일상생활과 관계되는 환경을 말한다."⟩

/-- 제3조제4호. 정의 선언. -/
def «정의».«환경오염» : LegalTerm .environmentalPolicy :=
  ⟨"환경오염", "제3조제4호", "“환경오염”이란 사업활동 및 그 밖의 사람의 활동에 의하여 발생하는 대기오염, 수질오염, 토양오염, 해양오염, 방사능오염, 소음ㆍ진동, 악취, 일조 방해, 인공조명에 의한 빛공해 등으로서 사람의 건강이나 환경에 피해를 주는 상태를 말한다."⟩

/-- 제3조제5호. 정의 선언. -/
def «정의».«환경훼손» : LegalTerm .environmentalPolicy :=
  ⟨"환경훼손", "제3조제5호", "“환경훼손”이란 야생동식물의 남획(濫獲) 및 그 서식지의 파괴, 생태계질서의 교란, 자연경관의 훼손, 표토(表土)의 유실 등으로 자연환경의 본래적 기능에 중대한 손상을 주는 상태를 말한다."⟩

/-- 제3조제6호. 정의 선언. -/
def «정의».«환경보전» : LegalTerm .environmentalPolicy :=
  ⟨"환경보전", "제3조제6호", "“환경보전”이란 환경오염 및 환경훼손으로부터 환경을 보호하고 오염되거나 훼손된 환경을 개선함과 동시에 쾌적한 환경 상태를 유지ㆍ조성하기 위한 행위를 말한다."⟩

/-- 제3조제7호. 정의 선언. -/
def «정의».«환경용량» : LegalTerm .environmentalPolicy :=
  ⟨"환경용량", "제3조제7호", "“환경용량”이란 일정한 지역에서 환경오염 또는 환경훼손에 대하여 환경이 스스로 수용, 정화 및 복원하여 환경의 질을 유지할 수 있는 한계를 말한다."⟩

/-- 제3조제8호. 정의 선언. -/
def «정의».«환경기준» : LegalTerm .environmentalPolicy :=
  ⟨"환경기준", "제3조제8호", "“환경기준”이란 국민의 건강을 보호하고 쾌적한 환경을 조성하기 위하여 국가가 달성하고 유지하는 것이 바람직한 환경상의 조건 또는 질적인 수준을 말한다."⟩

/-- 제58조제1항. 설치 선언. -/
def «설치».«중앙환경정책위원회» : Institution .environmentalPolicy :=
  ⟨"중앙환경정책위원회", "제58조제1항", .optional, "기후에너지환경부장관은 다음 각 호의 사항에 대한 심의ㆍ자문을 수행하는 중앙환경정책위원회를 둘 수 있다.\n1. 제14조에 따른 국가환경종합계획의 수립ㆍ변경에 관한 사항\n1의2. 제16조의2에 따른 국가환경종합계획의 정비에 관한 사항\n2. 환경기준ㆍ오염물질배출허용기준 및 방류수수질기준 등에 관한 사항\n3. 제38조에 따른 특별대책지역의 지정 및 특별종합대책의 수립에 관한 사항\n4. 「가축분뇨의 관리 및 이용에 관한 법률」 제5조에 따른 가축분뇨관리기본계획 등 가축분뇨의 처리ㆍ자원화를 위한 기본시책에 관한 사항\n5. 「녹색제품 구매촉진에 관한 법률」 제4조에 따른 녹색제품구매촉진기본계획 등 녹색제품 구매촉진을 위한 기본시책에 관한 사항\n6. 「잔류성오염물질 관리법」 제5조에 따른 잔류성오염물질관리기본계획 등 잔류성오염물질 관리를 위한 기본시책에 관한 사항\n7. 「환경분야 시험ㆍ검사 등에 관한 법률」 제3조에 따른 환경시험ㆍ검사발전기본계획 등 환경시험ㆍ검사 및 환경기술 분야의 기본시책에 관한 사항\n8. 「전기ㆍ전자제품 및 자동차의 자원순환에 관한 법률」 제9조제1항, 제10조제1항 및 제2항, 제12조제3항, 제16조제1항 및 제25조제1항에 따른 유해물질 함유기준 설정, 재질ㆍ구조의 개선, 재활용비율 등에 관한 사항\n8의2. 「환경오염시설의 통합관리에 관한 법률」 제24조제1항에 따른 최적가용기법 및 같은 조 제2항에 따른 최적가용기법 기준서에 관한 사항\n8의3. 「녹색융합클러스터의 조성 및 육성에 관한 법률」 제6조 및 제9조에 따른 녹색융합클러스터 기본계획 및 조성계획에 관한 사항\n9. 그 밖에 환경정책ㆍ자연환경ㆍ기후대기ㆍ물ㆍ상하수도ㆍ자연순환ㆍ지구환경 등 부문별 환경보전 기본계획이나 대책의 수립ㆍ변경에 관한 사항과 위원장 또는 분과위원장이 중앙환경정책위원회의 심의 또는 자문을 요청하는 사항"⟩

/-- 제58조제2항. 설치 선언. -/
def «설치».«시ㆍ도환경정책위원회» : Institution .environmentalPolicy :=
  ⟨"시ㆍ도환경정책위원회", "제58조제2항", .required, "지역의 환경정책에 관한 심의ㆍ자문을 위하여 시ㆍ도지사 소속으로 시ㆍ도환경정책위원회를 두며, 시장ㆍ군수ㆍ구청장 소속으로 시ㆍ군ㆍ구환경정책위원회를 둘 수 있다."⟩

/-- 제58조제2항. 설치 선언. -/
def «설치».«시ㆍ군ㆍ구환경정책위원회» : Institution .environmentalPolicy :=
  ⟨"시ㆍ군ㆍ구환경정책위원회", "제58조제2항", .optional, "지역의 환경정책에 관한 심의ㆍ자문을 위하여 시ㆍ도지사 소속으로 시ㆍ도환경정책위원회를 두며, 시장ㆍ군수ㆍ구청장 소속으로 시ㆍ군ㆍ구환경정책위원회를 둘 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제4호. 사람의 활동으로 인한 오염 등이 건강이나 환경에 피해를 주는 상태. -/
abbrev pollution (humanCausedPollution healthHarm environmentHarm : Prop) : Prop :=
  humanCausedPollution ∧ (healthHarm ∨ environmentHarm)

/-- 제5조. 사업자의 자체 예방과 시책 참여ㆍ협력. -/
abbrev businessDuties (prevention participation cooperation : Prop) : Prop :=
  prevention ∧ participation ∧ cooperation

/-- 제6조의2. 환경정책에 관한 다른 법령 등을 제정ㆍ개정할 때의 기준. -/
abbrev legislation (enacting amending fitsPurpose fitsPrinciples : Prop) : Prop :=
  enacting ∨ amending → fitsPurpose ∧ fitsPrinciples

/-- 제7조. 오염ㆍ훼손 원인자의 방지 및 회복ㆍ복원 책임. -/
abbrev polluterDuties (causedPollution causedDamage prevention restoration : Prop) : Prop :=
  causedPollution ∨ causedDamage → prevention ∧ restoration

/-- 제7조의2. 국가ㆍ지자체 이외의 현저한 수익자에게 부과할 수 있는 사업비의 범위. -/
abbrev beneficiaryCharge (nonGovernment substantialBenefit : Prop)
    (benefit cost charge : Nat) : Prop :=
  nonGovernment ∧ substantialBenefit ∧ charge ≤ benefit ∧ charge ≤ cost

/-- 제11조제2항. 매년 국회에 제출하는 보고서의 필수 항목. -/
abbrev report (pollutionAndDamage trends progress otherKeyMatters : Prop) : Prop :=
  pollutionAndDamage ∧ trends ∧ progress ∧ otherKeyMatters

/-- 제11조제3항. 관계 중앙행정기관의 장의 자료 제출 의무. -/
abbrev supplyData (requested specialReason supplied : Prop) : Prop :=
  requested ∧ ¬ specialReason → supplied

/-- 제12조의2제1항. 환경기준과 그 설정 근거를 함께 공표한다. -/
abbrev standardsPublished (standards basis : Prop) : Prop := standards ∧ basis

/-- 제12조의3제1항. 환경기준 평가 주기의 상한. -/
abbrev evaluationInterval (years : Nat) : Prop := years ≤ 5

/-- 제14조제1항. 국가환경종합계획 수립 주기. -/
def planIntervalYears : Nat := 20

/-- 제14조제2항ㆍ제3항. 수립과 경미하지 않은 변경에 필요한 절차. -/
abbrev planProcedure (adoption amendment minor draft publicInput cabinetReview : Prop) : Prop :=
  adoption ∨ (amendment ∧ ¬ minor) → draft ∧ publicInput ∧ cabinetReview

/-- 제16조의2제1항. 5년마다 타당성을 재검토하고 필요한 경우 정비한다. -/
abbrev review (intervalYears : Nat) (reviewed needsRevision revised : Prop) : Prop :=
  intervalYears = 5 ∧ reviewed ∧ (needsRevision → revised)

/-- 제18조의2제1항. 시ㆍ도 계획에 대한 장관의 승인. 경미한 변경은 제외한다. -/
abbrev provincialApproval (adoption amendment minor ministerApproved : Prop) : Prop :=
  adoption ∨ (amendment ∧ ¬ minor) → ministerApproved

/-- 제19조의2제1항. 시ㆍ군ㆍ구 계획에 대한 시ㆍ도지사의 승인. -/
abbrev municipalApproval (adoption amendment minor governorApproved : Prop) : Prop :=
  adoption ∨ (amendment ∧ ¬ minor) → governorApproved

/-- 제27조의2제4항. 국제환경협력센터의 지정 취소 또는 업무정지 사유. -/
abbrev sanctionGrounds (fraud violation lostCriteria comparableByDecree : Prop) : Prop :=
  fraud ∨ violation ∨ lostCriteria ∨ comparableByDecree

/-- 제27조의2제4항. 부정 지정 시 취소는 필수이며 업무정지 기간은 6개월 이내이다. -/
abbrev centerSanction (fraud revoked suspended : Prop) (months : Nat) : Prop :=
  (fraud → revoked) ∧ (suspended → months ≤ 6)

/-- 제30조제3항. 행정처분 사실 공표에서 영업상 비밀에 대한 단서를 반영한다. -/
abbrev disclosure (sanctionForViolation tradeSecret seriousRiskRecognized : Prop) : Prop :=
  sanctionForViolation ∧ ¬ (tradeSecret ∧ seriousRiskRecognized)

/-- 제44조제1항. 환경오염ㆍ훼손으로 피해가 생긴 경우 원인자의 배상 의무. -/
abbrev strictLiability (pollutionLoss damageLoss responsible compensated : Prop) : Prop :=
  (pollutionLoss ∨ damageLoss) ∧ responsible → compensated

/-- 제44조제2항. 피해의 원인자를 특정할 수 없을 때 연대배상 요건. -/
abbrev jointLiability (causes : Nat) (loss unidentified : Prop) : Prop :=
  loss ∧ 2 ≤ causes ∧ unidentified

/-- 제49조제1항. 세출재원 부족 시 장기차입의 한도. -/
abbrev longTermLoan (shortfall : Prop) (approved borrowed : Nat) : Prop :=
  shortfall ∧ borrowed ≤ approved

/-- 제51조. 결산상 잉여금을 이입할 세입 연도. -/
def surplusYear (year : Nat) : Nat := year + 1

/-- 제58조제3항. 중앙환경정책위원회의 분과위원장 수와 총원 상한. -/
abbrev committeeLimits (subchairs members : Nat) : Prop :=
  subchairs ≤ 10 ∧ subchairs ≤ members ∧ members ≤ 200

/-- 제61조. 위탁 업무 종사자의 공무원 의제가 적용되는 형법 조 번호. -/
abbrev deemedOfficial (entrusted : Prop) (article : Nat) : Prop :=
  entrusted ∧ 129 ≤ article ∧ article ≤ 132

end KoreanLaw.EnvironmentalPolicy
