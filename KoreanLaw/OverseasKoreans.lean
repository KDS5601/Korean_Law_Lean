import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 재외동포기본법 -/

namespace KoreanLaw.OverseasKoreans

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«재외동포» : LegalTerm .overseasKoreans :=
  ⟨"재외동포", "제2조제1호", "“재외동포”란 다음 각 목의 어느 하나에 해당하는 사람을 말한다.\n가. 대한민국 국민으로서 외국에 장기체류하거나 외국의 영주권을 취득한 사람\n나. 출생에 의하여 대한민국의 국적을 보유하였던 사람(대한민국 정부 수립 전에 국외로 이주한 사람을 포함한다) 또는 그 직계비속으로서 대한민국 국적을 가지지 아니한 사람"⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«재외동포정책» : LegalTerm .overseasKoreans :=
  ⟨"재외동포정책", "제2조제2호", "“재외동포정책”이란 다음 각 목의 어느 하나에 해당하는 정책을 말한다.\n가. 재외동포의 대한민국에서의 법적ㆍ사회적ㆍ경제적 권익 향상에 관한 정책\n나. 재외동포의 거주국에서의 정착 및 지위 향상에 관한 지원 정책\n다. 재외동포의 민족 정체성 제고에 관한 정책\n라. 재외동포와 대한민국 국민과의 교육ㆍ문화ㆍ경제ㆍ사회 등 교류활동 및 유대강화를 위한 지원 정책\n마. 대한민국과 재외동포사회의 공동발전을 위한 재외동포의 역량 활용을 위한 정책\n바. 재외동포 거주국 및 대한민국의 재외동포 관련 단체의 지원에 관한 정책\n사. 재외동포 관련 조사ㆍ연구에 관한 정책\n아. 재외동포를 대상으로 하는 교육ㆍ문화ㆍ홍보에 관한 정책\n자. 재외동포의 글로벌 한인 네트워크의 구축에 관한 정책\n차. 그 밖에 대통령령으로 정하는 재외동포 관련 주요 정책"⟩

/-- 제10조제1항. 설치 선언. -/
def «설치».«재외동포정책위원회» : Institution .overseasKoreans :=
  ⟨"재외동포정책위원회", "제10조제1항", .required, "재외동포정책의 종합적ㆍ체계적 추진을 위한 주요 사항을 심의ㆍ조정하기 위하여 외교부장관 소속으로 재외동포정책위원회(이하 “위원회”라 한다)를 둔다."⟩

/-- 제10조제5항. 설치 선언. -/
def «설치».«재외동포정책실무위원회» : Institution .overseasKoreans :=
  ⟨"재외동포정책실무위원회", "제10조제5항", .required, "위원회에 상정할 안건을 준비하고 위원회의 위임을 받은 사무를 처리하기 위하여 위원회에 재외동포정책실무위원회(이하 “실무위원회”라 한다)를 두며, 실무위원회의 위원장은 재외동포청장이 된다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제1항. 재외동포정책의 기본방향. -/
abbrev development (state effortForStableCommunityDevelopment : Prop) : Prop :=
  state → effortForStableCommunityDevelopment

/-- 제4조제1항. 국가의 책무. -/
abbrev policy (state rightsAndTiesPolicyAdopted implemented : Prop) : Prop :=
  state → rightsAndTiesPolicyAdopted ∧ implemented

/-- 제7조제1항. 기본계획의 수립 중 수치 기준 ‘5년마다’. -/
abbrev bound7p1 (years : Nat) : Prop := years = 5

/-- 제7조제2항. 기본계획의 수립 중 각 호의 결합(모두). -/
abbrev items7p2 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제8조제3항. 시행계획 등의 수립 및 평가 중 주기 ‘매년’. -/
def intervalYears8p3 : Nat := 1

/-- 제10조제3항. 재외동포정책위원회 중 수치 기준 ‘25명 이내’. -/
abbrev bound10p3 (people : Nat) : Prop := people ≤ 25

/-- 제16조. 국회 보고 중 주기 ‘매년’. -/
def intervalYears16 : Nat := 1

end KoreanLaw.OverseasKoreans
