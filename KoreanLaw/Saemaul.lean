import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 새마을운동조직 육성법 -/

namespace KoreanLaw.Saemaul

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조. 정의 선언. -/
def «정의».«새마을운동조직» : LegalTerm .saemaul :=
  ⟨"새마을운동조직", "제2조", "이 법에서 “새마을운동조직”이란 새마을운동중앙회와 그 산하조직인 새마을지도자중앙협의회, 새마을부녀회중앙연합회, 직장ㆍ공장새마을운동중앙협의회, 새마을문고중앙회, 그 밖에 새마을운동 관련 조직 및 그 계통 조직으로서 주무부장관의 인가를 받아 설립된 법인을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제10조. 주무부장관에게 사업실적 첨부 결산보고서 제출. 다음 연도 월 기준. -/
abbrev accounts (settlementReport performanceAttached toMinister : Prop) (month : Nat) : Prop :=
  settlementReport ∧ performanceAttached ∧ toMinister ∧ month ≤ 3

-- 이 아래는 scripts/translate_rules.py로 조문에서 추출한 부분 조건입니다.

/-- 제6조제2항. 새마을운동 요원의 파견 요청 등 중 특별한 사유가 없는 경우의 요청 이행. -/
abbrev cooperation6p2 (requested excused complied : Prop) : Prop :=
  requested ∧ ¬excused → complied

/-- 제8조의2제1항. 새마을의 날 중 ‘매년’의 주기. -/
abbrev annual8s2p1 (years : Nat) : Prop :=
  years = 1

end KoreanLaw.Saemaul
