import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 국제형사사법 공조법 -/

namespace KoreanLaw.CriminalAssistance

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«공조» : LegalTerm .criminalAssistance :=
  ⟨"공조", "제2조제1호", "\"공조\"란 대한민국과 외국 간에 형사사건의 수사 또는 재판에 필요한 협조를 제공하거나 제공받는 것을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«공조조약» : LegalTerm .criminalAssistance :=
  ⟨"공조조약", "제2조제2호", "\"공조조약\"이란 대한민국과 외국 간에 체결된 공조에 관한 조약ㆍ협정 등을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«요청국» : LegalTerm .criminalAssistance :=
  ⟨"요청국", "제2조제3호", "\"요청국\"이란 대한민국에 공조를 요청한 국가를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«공조범죄» : LegalTerm .criminalAssistance :=
  ⟨"공조범죄", "제2조제4호", "\"공조범죄\"란 공조의 대상이 되어 있는 범죄를 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조. 공조의 제한 중 각 호의 결합(어느 하나). -/
abbrev anyItem6 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제8조제1항. 물건의 인도 중 각 호의 결합(어느 하나). -/
abbrev anyItem8p1 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

/-- 제15조제1항. 법무부장관의 조치 중 각 호의 결합(어느 하나). -/
abbrev anyItem15p1 (item1 item2 : Prop) : Prop :=
  item1 ∨ item2

end KoreanLaw.CriminalAssistance
