import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 문학진흥법 -/

namespace KoreanLaw.Literature

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«문학» : LegalTerm .literature :=
  ⟨"문학", "제2조제1호", "“문학”이란 사상이나 감정 등을 언어로 표현한 예술작품으로서 시, 시조, 소설, 희곡, 수필, 아동문학, 평론 등을 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«문학인» : LegalTerm .literature :=
  ⟨"문학인", "제2조제2호", "“문학인”이란 문학 창작과 관련된 활동을 하는 사람을 말한다."⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«문학단체» : LegalTerm .literature :=
  ⟨"문학단체", "제2조제3호", "“문학단체”란 문학인들이 문학 활동을 하기 위하여 조직ㆍ운영하는 단체를 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«문학관 자료» : LegalTerm .literature :=
  ⟨"문학관 자료", "제2조제4호", "“문학관 자료”란 문학 및 문학인 관련 자료로서 대통령령으로 정하는 기준에 부합하는 자료를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«문학관» : LegalTerm .literature :=
  ⟨"문학관", "제2조제5호", "“문학관”이란 문학관 자료를 수집ㆍ관리ㆍ보존ㆍ조사ㆍ연구ㆍ전시ㆍ홍보ㆍ교육하는 시설로서 제21조제1항에 따른 문학관 자료, 인력 및 시설 등 등록 요건을 갖춘 시설을 말한다."⟩

/-- 제7조제1항. 설치 선언. -/
def «설치».«문학진흥정책위원회» : Institution .literature :=
  ⟨"문학진흥정책위원회", "제7조제1항", .optional, "문학 진흥에 관한 주요 사항을 자문하기 위하여 문화체육관광부장관 소속으로 문학진흥정책위원회(이하 “정책위원회”라 한다)를 둘 수 있다."⟩

/-- 제18조제1항. 설치 선언. -/
def «설치».«국립한국문학관» : Institution .literature :=
  ⟨"국립한국문학관", "제18조제1항", .required, "문화체육관광부장관은 국가를 대표하는 문학관으로 국립한국문학관을 설립한다."⟩

/-- 제19조제1항. 설치 선언. -/
def «설치».«공립문학관» : Institution .literature :=
  ⟨"공립문학관", "제19조제1항", .optional, "지방자치단체는 지역사회의 문학 진흥을 위하여 대통령령으로 정하는 절차와 기준에 따라 공립문학관을 설립할 수 있다."⟩

/-- 제20조제1항. 설치 선언. -/
def «설치».«사립문학관» : Institution .literature :=
  ⟨"사립문학관", "제20조제1항", .optional, "법인ㆍ단체 또는 개인은 사립문학관을 설립할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제24조제2항. 제1항 신고를 받은 날부터 수리 여부 통지 기한. -/
abbrev notification (received notified : Prop) (days : Nat) : Prop :=
  received → notified ∧ days ≤ 14

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제4조. 다른 법률과의 관계 중 다른 법률의 특별 규정이 없는 경우. -/
abbrev application4 (withinScope specialRule applies : Prop) : Prop :=
  withinScope ∧ ¬specialRule → applies

/-- 제5조제1항. 문학진흥기본계획의 수립ㆍ시행 등 중 ‘5년마다’. -/
abbrev cycle5p1 (years : Nat) : Prop :=
  years = 5

/-- 제5조제2항. 문학진흥기본계획의 수립ㆍ시행 등 중 각 호의 결합(모두). -/
abbrev allItems5p2 (item1 item2 item3 item4 item5 item6 item7 item8 item9 item10 : Prop) : Prop :=
  item1 ∧ item2 ∧ item3 ∧ item4 ∧ item5 ∧ item6 ∧ item7 ∧ item8 ∧ item9 ∧ item10

/-- 제5조제3항. 문학진흥기본계획의 수립ㆍ시행 등 중 ‘매년’의 주기. -/
abbrev annual5p3 (years : Nat) : Prop :=
  years = 1

/-- 제5조제5항. 문학진흥기본계획의 수립ㆍ시행 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation5p5 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제6조제2항. 실태조사 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제7조제3항. 문학진흥정책위원회 중 ‘15명 이내’. -/
abbrev bound7p3 (people : Nat) : Prop :=
  people ≤ 15

/-- 제23조제1항. 다른 법률에 따른 허가ㆍ인가등의 의제 중 각 호의 결합(어느 하나). -/
abbrev anyItem23p1 (item1 item2 item3 item4 item5 item6 item7 item8 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5 ∨ item6 ∨ item7 ∨ item8

/-- 제24조제2항. 폐관 신고 중 ‘14일 이내’. -/
abbrev bound24p2 (days : Nat) : Prop :=
  days ≤ 14

/-- 제26조제3항. 시정 요구와 정관 중 ‘6개월 이내’. -/
abbrev bound26p3 (months : Nat) : Prop :=
  months ≤ 6

/-- 제27조제1항. 등록취소 중 각 호의 결합(어느 하나). -/
abbrev anyItem27p1 (item1 item2 item3 item4 item5 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3 ∨ item4 ∨ item5

/-- 제27조제1항. 등록취소 중 ‘6개월 이내’. -/
abbrev bound27p1 (months : Nat) : Prop :=
  months ≤ 6

/-- 제27조제2항. 등록취소 중 ‘7일 이내’. -/
abbrev bound27p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제27조제3항. 등록취소 중 ‘2년 이내’. -/
abbrev bound27p3 (years : Nat) : Prop :=
  years ≤ 2

/-- 제28조제1항. 보고 중 ‘매년’의 주기. -/
abbrev annual28p1 (years : Nat) : Prop :=
  years = 1

/-- 제28조제2항. 보고 중 ‘7일 이내’. -/
abbrev bound28p2 (days : Nat) : Prop :=
  days ≤ 7

/-- 제29조. 청문 중 각 호의 결합(어느 하나). -/
abbrev anyItem29 (item1 item2 item3 : Prop) : Prop :=
  item1 ∨ item2 ∨ item3

end KoreanLaw.Literature
