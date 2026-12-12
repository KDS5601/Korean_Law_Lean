import KoreanLaw.Core

/-! 공공데이터의 제공 및 이용 활성화에 관한 법률 -/

namespace KoreanLaw.PublicData

/-- 제3조제2항. 공공데이터에 관한 평등의 원칙. -/
abbrev equality (equalAccess equalUse : Prop) : Prop := equalAccess ∧ equalUse

/-- 제3조제3항. 공개된 공공데이터의 이용저해 금지. -/
abbrev openAccess (publishedOnline statutoryException obstructed : Prop) : Prop :=
  publishedOnline ∧ ¬ statutoryException → ¬ obstructed

/-- 제3조제4항. 영리적 이용 제한의 예외. -/
abbrev commercialUse (restricted specialLaw article28Ground : Prop) : Prop :=
  restricted → specialLaw ∨ article28Ground

/-- 제5조제2항. 공공데이터전략위원회 구성. -/
abbrev strategyCommittee (members chairs : Nat) : Prop :=
  chairs = 2 ∧ 2 ≤ members ∧ members ≤ 37

/-- 제5조제5항. 공공데이터전략위원회의 임기 연수. -/
def termYears5p5 : Nat := 2

/-- 제7조제2항. 공공데이터의 제공 및 이용 활성화에 관한 기본계획의 주기 중 ‘3년마다’. -/
def intervalYears7p2 : Nat := 3

/-- 제7조제3항. 공공데이터의 제공 및 이용 활성화에 관한 기본계획 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems7p3
    (item1 : Prop) -- 공공데이터 제공 및 이용 활성화의 기본목표와 추진방향
    (item2 : Prop) -- 공공데이터의 제공형태 및 제공방안에 관한 사항
    (item3 : Prop) -- 공공데이터의 등록 및 이용 현황
    (item4 : Prop) -- 제공 및 이용 가능한 공공데이터의 확대
    (item5 : Prop) -- 공공데이터의 민간 활용 촉진에 관한 사항
    (item6 : Prop) -- 공공데이터의 품질관리에 관한 사항
    (item7 : Prop) -- 공공데이터의 제공기술 개발 촉진에 관한 사항
    (item8 : Prop) -- 공공데이터 관련 제도 및 법령의 개선에 관한 사항
    (item9 : Prop) -- 공공데이터의 관리ㆍ제공 및 이용에 필요한 교육ㆍ훈련에 관한 사항
    (item10 : Prop) -- 공공데이터 제공 및 이용에 필요한 투자 및 재원조달 계획
    (item11 : Prop) -- 그 밖에 공공데이터의 관리, 제공 및 이용에 관한 사항
    : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10 ∧ item11

/-- 제8조제3항. 공공데이터의 제공 및 이용 활성화에 관한 시행계획 중 열거된 호의 요건을 모두 갖추는 조건. -/
abbrev allItems8p3
    (item1 : Prop) -- 직전 연도의 공공데이터 제공 및 이용 성과평가
    (item2 : Prop) -- 제7조제3항의 기본계획에 포함된 사항의 해당 연도 시행계획
    (item3 : Prop) -- 해당 연도 공공데이터 관련 예산운용계획
    (item4 : Prop) -- 그 밖에 공공데이터 정책의 운용을 위하여 필요한 사항
    : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4

/-- 제15조의3제3항. 중복ㆍ유사 서비스의 개발ㆍ제공에 관한 실태조사 등의 수치 요건 ‘90일 이내’. -/
abbrev bound15a3p3 (days : Nat) : Prop := days ≤ 90

/-- 제17조제1항. 제공대상 공공데이터의 범위 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem17p1
    (item1 : Prop) -- 「공공기관의 정보공개에 관한 법률」 제9조에 따른 비공개대상정보
    (item2 : Prop) -- 「저작권법」 및 그 밖의 다른 법령에서 보호하고 있는 제3자의 권리가 포함된 것으로 해당 법령에 따른 정당한 이용허락을 받지 아니한 정보
    : Prop :=
  item1 ∨ item2

/-- 제20조제1항. 공공데이터 목록의 제외 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem20p1
    (item1 : Prop) -- 공공데이터를 생성ㆍ관리하는 정보시스템 또는 업무가 폐지된 경우
    (item2 : Prop) -- 법률 제정ㆍ개정, 업무 변경 등의 사유로 제17조제1항 각 호의 정보를 포함하게 된 경우
    (item3 : Prop) -- 그 밖에 공공기관의 장이 목록에서 제외하는 것이 필요하다고 판단하는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제27조제3항. 공표 제공대상 외의 공공데이터 제공신청 등의 수치 요건 ‘10일 이내’. -/
abbrev bound27p3 (days : Nat) : Prop := days ≤ 10

/-- 제27조제4항. 공표 제공대상 외의 공공데이터 제공신청 등의 수치 요건 ‘10일 이내’. -/
abbrev bound27p4 (days : Nat) : Prop := days ≤ 10

/-- 제28조제1항. 공공데이터의 제공중단 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem28p1
    (item1 : Prop) -- 이용자가 제19조에 따라 공표된 공공데이터의 이용요건을 위반하여 공공기관 본래의 업무수행에 상당한 지장을 초래할 우려가 있는 경우
    (item2 : Prop) -- 공공데이터의 이용이 제3자의 권리를 현저하게 침해하는 경우
    (item3 : Prop) -- 공공데이터를 범죄 등의 불법행위에 악용하는 경우
    (item4 : Prop) -- 그 밖에 공공데이터의 관리 및 이용에 적합하지 아니한 경우로서 제29조에 따른 공공데이터분쟁조정위원회가 정하는 경우
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제29조제2항. 분쟁조정위원회 구성. -/
abbrev mediationCommittee (members chairs standing : Nat) : Prop :=
  chairs = 1 ∧ standing = 1 ∧ 1 ≤ members ∧ members ≤ 25

/-- 제29조제4항. 공공데이터분쟁조정위원회의 설치 및 구성의 임기 연수. -/
def termYears29p4 : Nat := 2

/-- 제29조제6항. 조정부의 인원. -/
abbrev mediationPanel (members : Nat) : Prop := 5 ≤ members ∧ members ≤ 7

/-- 제30조제1항. 위원의 제척ㆍ기피ㆍ회피 중 열거된 호 중 하나 이상에 해당하는 조건. -/
abbrev anyItem30p1
    (item1 : Prop) -- 위원 또는 그 배우자나 배우자였던 자가 그 사건의 당사자가 되거나 그 사건에 관하여 공동의 권리자 또는 의무자의 관계에 있는 경우
    (item2 : Prop) -- 위원이 그 사건의 당사자와 친족이거나 친족이었던 경우
    (item3 : Prop) -- 위원이 그 사건에 관하여 증언, 감정, 법률자문을 한 경우
    (item4 : Prop) -- 위원이 그 사건에 관하여 당사자의 대리인으로서 관여하거나 관여하였던 경우
    : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

/-- 제31조제1항. 분쟁조정의 신청 및 처리기간의 수치 요건 ‘60일 이내’. -/
abbrev bound31p1 (days : Nat) : Prop := days ≤ 60

/-- 제31조제3항. 분쟁조정의 신청 및 처리기간의 수치 요건 ‘30일 이내’. -/
abbrev bound31p3 (days : Nat) : Prop := days ≤ 30

/-- 제32조제6항. 분쟁의 조정의 수치 요건 ‘15일 이내’. -/
abbrev bound32p6 (days : Nat) : Prop := days ≤ 15

end KoreanLaw.PublicData
