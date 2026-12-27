import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 무역거래기반 조성에 관한 법률 -/

namespace KoreanLaw.TradeInfrastructure

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«무역거래기반» : LegalTerm .tradeInfrastructure :=
  ⟨"무역거래기반", "제2조제1호", "“무역거래기반”이란 전자무역체제, 무역정보, 무역전문인력 등 무역거래활동을 지원ㆍ촉진하는 시설ㆍ여건ㆍ정보ㆍ인력 등을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«무역거래기반조성» : LegalTerm .tradeInfrastructure :=
  ⟨"무역거래기반조성", "제2조제2호", "“무역거래기반조성”이란 무역거래기반을 구축ㆍ정비ㆍ보강하여 무역활동을 촉진하고 국제무역에서 발생되는 거래비용을 줄여 무역활동의 생산성을 높이도록 하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«무역거래기반시설» : LegalTerm .tradeInfrastructure :=
  ⟨"무역거래기반시설", "제2조제5호", "“무역거래기반시설”이란 무역거래기반조성에 필요한 시설과 그 부대(附帶) 시설로서 대통령령으로 정하는 것을 말한다."⟩

/-- 제12조의2제1항. 설치 선언. -/
def «설치».«중소기업수출지원센터» : Institution .tradeInfrastructure :=
  ⟨"중소기업수출지원센터", "제12조의2제1항", .optional, "중소벤처기업부장관은 외국인 구매자의 발굴, 무역보험, 수출입금융, 기술ㆍ품질 및 디자인 개발지원 등 중소기업의 무역활동을 종합적으로 지원하기 위하여 중소기업수출지원센터를 설치ㆍ운영할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제15조제3항. 허가등·검사등 의제 희망자의 건축허가 신청 또는 신고와 사용승인 신청 때 관련 서류 동시 제출. -/
abbrev deemedApproval (wantsDeeming constructionApplicationOrReport useApplication documentsAttached
    : Prop) : Prop :=
  wantsDeeming ∧ constructionApplicationOrReport ∧ useApplication → documentsAttached

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제15조제4항. 다른 법률과의 관계 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p4 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제4항. 다른 법률과의 관계 중 ‘15일 이내’. -/
abbrev bound15p4 (days : Nat) : Prop :=
  days ≤ 15

end KoreanLaw.TradeInfrastructure
