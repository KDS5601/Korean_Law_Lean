import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 사료의 수집ㆍ편찬 및 한국사의 보급 등에 관한 법률 -/

namespace KoreanLaw.KoreanHistory

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«사료» : LegalTerm .koreanHistory :=
  ⟨"사료", "제2조제1호", "\"사료\"란 역사 연구의 자료가 되는 기록(문서ㆍ도서ㆍ사진ㆍ금석문ㆍ서화ㆍ시청각물ㆍ구술 채록물 및 전자 기록물 등을 포함한다. 이하 같다)을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«사료 조사» : LegalTerm .koreanHistory :=
  ⟨"사료 조사", "제2조제2호", "\"사료 조사\"란 해당 사료의 존재 유무, 물리적 형태, 보존상태, 소장장소, 목록 등을 확인하는 것을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«사료 수집» : LegalTerm .koreanHistory :=
  ⟨"사료 수집", "제2조제3호", "\"사료 수집\"이란 조사를 통하여 확인된 사료를 복제ㆍ구매하거나 대여ㆍ기증ㆍ위탁 받아 소장하는 것을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«편찬» : LegalTerm .koreanHistory :=
  ⟨"편찬", "제2조제4호", "\"편찬\"이란 사료 및 한국사 연구 결과물을 편집하여 출판하는 것과 정보통신망을 이용한 서비스 등의 전자적 형태로 가공하여 제공하는 것을 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«한국사 연수» : LegalTerm .koreanHistory :=
  ⟨"한국사 연수", "제2조제5호", "\"한국사 연수\"란 한국사 학습과 역사인식 능력개발을 위하여 전문가ㆍ교원ㆍ공무원 등을 대상으로 실시하는 연수를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«한국사정보화» : LegalTerm .koreanHistory :=
  ⟨"한국사정보화", "제2조제6호", "\"한국사정보화\"란 사료와 한국사와 관련된 콘텐츠를 전자적 형태로 수집ㆍ가공ㆍ제작ㆍ제공하는 것을 말한다."⟩

/-- 제4조. 설치 선언. -/
def «설치».«국사편찬위원회» : Institution .koreanHistory :=
  ⟨"국사편찬위원회", "제4조", .required, "한국사 연구의 심화와 체계적인 발전을 위하여 교육부장관 소속으로 국사편찬위원회(이하 \"위원회\"라 한다)를 둔다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조제1항. 위원장과 상임위원 포함 위원 수. -/
abbrev composition (members chairs standing : Nat) : Prop :=
  chairs = 1 ∧ standing = 2 ∧ 15 ≤ members ∧ members ≤ 20

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제1항. 구성 중 ‘15인 이상 20인 이내’. -/
abbrev bound6p1 (people : Nat) : Prop :=
  people ≥ 15 ∧ people ≤ 20

/-- 제7조제2항. 위원회의 회의 중 재적위원 과반수 출석과 출석위원 과반수 찬성. -/
abbrev passes7p2 (v : Vote) : Prop :=
  v.valid ∧ majority v.present v.total ∧ majority v.yes v.present

/-- 제9조제1항. 위원의 결격사유 중 각 호의 결합(어느 하나). -/
abbrev anyItem9p1 (item1 item2 item3 item4 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4

end KoreanLaw.KoreanHistory
