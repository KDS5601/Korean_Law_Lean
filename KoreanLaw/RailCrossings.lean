import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 건널목 개량촉진법 -/

namespace KoreanLaw.RailCrossings

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«철도» : LegalTerm .railCrossings :=
  ⟨"철도", "제2조제1호", "“철도”란 「철도산업발전기본법」 제3조제1호에 따른 철도를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«도로» : LegalTerm .railCrossings :=
  ⟨"도로", "제2조제2호", "“도로”란 다음 각 목에 해당하는 도로를 말한다.\n가. 「도로법」 제2조제1항제1호에 따른 도로(「도로법」 제108조에 따른 준용도로를 포함한다)\n나. 「농어촌도로 정비법」 제2조제1항에 따른 농어촌도로(이하 “농어촌도로”라 한다)"⟩

/-- 제2조제3호. 정의 선언. -/
def «정의».«건널목» : LegalTerm .railCrossings :=
  ⟨"건널목", "제2조제3호", "“건널목”이란 철도와 도로가 평면교차되는 곳을 말한다."⟩

/-- 제2조제4호. 정의 선언. -/
def «정의».«철도시설관리자» : LegalTerm .railCrossings :=
  ⟨"철도시설관리자", "제2조제4호", "“철도시설관리자”란 「철도산업발전기본법」 제3조제9호에 따른 철도시설관리자를 말한다."⟩

/-- 제2조제5호. 정의 선언. -/
def «정의».«도로관리청» : LegalTerm .railCrossings :=
  ⟨"도로관리청", "제2조제5호", "“도로관리청”이란 「도로법」 제20조에 따라 도로를 관리하거나 「농어촌도로 정비법」 제5조에 따라 농어촌도로를 정비하는 자를 말한다."⟩

/-- 제2조제6호. 정의 선언. -/
def «정의».«입체교차화» : LegalTerm .railCrossings :=
  ⟨"입체교차화", "제2조제6호", "“입체교차화”란 건널목 구간에 지하도 또는 철도 위를 통과하기 위한 도로를 설치하는 것을 말한다."⟩

/-- 제2조제7호. 정의 선언. -/
def «정의».«구조» : LegalTerm .railCrossings :=
  ⟨"구조", "제2조제7호", "“구조”란 건널목 통로의 노면재료, 건널목 전ㆍ후의 도로 및 철도의 기울기, 곡선, 열차 투시상태 등을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조제1항. 1973년 2월 5일 이전 건널목의 관리 특례와 일반 관리 주체. -/
abbrev crossing (paidCosts installedBeforeCutoff payerResponsible infrastructureManagerManages :
    Prop) : Prop :=
  ((paidCosts ∧ ¬installedBeforeCutoff) → payerResponsible) ∧ (installedBeforeCutoff → infrastructureManagerManages)

end KoreanLaw.RailCrossings
