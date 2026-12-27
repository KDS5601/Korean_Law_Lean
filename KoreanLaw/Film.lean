import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 영상진흥기본법 -/

namespace KoreanLaw.Film

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«영상물» : LegalTerm .film :=
  ⟨"영상물", "제2조제1호", "\"영상물\"이란 연속적인 영상이 필름ㆍ테이프ㆍ디스크, 그 밖의 유형물(有形物)에 고정되어 그 영상을 기계나 전자장치로 재생하여 보고 들을 수 있거나 송수신할 수 있는 물체(컴퓨터프로그램에 의한 것은 제외한다)를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«영상산업» : LegalTerm .film :=
  ⟨"영상산업", "제2조제2호", "\"영상산업\"이란 영상물의 제작ㆍ활용ㆍ유통ㆍ보급ㆍ수출ㆍ수입 등에 관련된 산업과 그 기술을 말한다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제3조. 다른 법률과의 관계. -/
abbrev applicability (filmPromotionMatter specialRule thisActApplies : Prop) : Prop :=
  filmPromotionMatter ∧ ¬ specialRule → thisActApplies

/-- 제4조. 창작의 자유 보장 등. -/
abbrev creativeFreedom (state freedomGuaranteed autonomyRespected : Prop) : Prop :=
  state → freedomGuaranteed ∧ autonomyRespected

end KoreanLaw.Film
