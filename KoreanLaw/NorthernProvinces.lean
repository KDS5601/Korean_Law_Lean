import KoreanLaw.Declaration
import KoreanLaw.Core

/-! 이북5도 등에 관한 특별조치법 -/

namespace KoreanLaw.NorthernProvinces

-- 법정 용어와 설치기관 선언 시작 (scripts/translate_rules.py)

/-- 제2조제1호. 정의 선언. -/
def «정의».«이북5도» : LegalTerm .northernProvinces :=
  ⟨"이북5도", "제2조제1호", "“이북5도”란 1945년 8월 15일 현재 행정구역 상의 도(道)로서 아직 수복되지 아니한 황해도, 평안남도, 평안북도, 함경남도, 함경북도를 말한다."⟩

/-- 제2조제2호. 정의 선언. -/
def «정의».«미수복 시ㆍ군» : LegalTerm .northernProvinces :=
  ⟨"미수복 시ㆍ군", "제2조제2호", "“미수복 시ㆍ군”이란 1945년 8월 15일 현재 행정구역 상 경기도와 강원특별자치도의 시(市)와 군(郡)으로서 아직 수복되지 아니한 시와 군을 말한다."⟩

/-- 제7조. 설치 선언. -/
def «설치».«이북5도위원회» : Institution .northernProvinces :=
  ⟨"이북5도위원회", "제7조", .optional, "이북5도등 사무의 전부 또는 일부를 공동으로 처리하기 위하여 필요하면 대통령령으로 정하는 바에 따라 이북5도위원회를 설치할 수 있다."⟩

-- 법정 용어와 설치기관 선언 끝

/-- 제6조. 이북5도등 행정기구 위임. -/
abbrev organization (northernProvincesAdministration setByPresidentialDecree : Prop) : Prop :=
  northernProvincesAdministration → setByPresidentialDecree

end KoreanLaw.NorthernProvinces
