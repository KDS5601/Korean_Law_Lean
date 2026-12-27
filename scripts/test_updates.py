"""Offline regression tests for choosing effective editions and rebuilding partial rules."""
from contextlib import redirect_stdout
from io import StringIO
import json
from pathlib import Path
import sys
import tempfile
import unittest
from unittest.mock import patch

from bs4 import BeautifulSoup

import check_current as current
import import_laws as laws
import translate_rules as rules


class EditionTest(unittest.TestCase):
    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.root = Path(tmp.name)
        self.catalog = self.root / "editions.json"
        self.src = self.root / "Source"
        self.src.mkdir()
        self.listing = self.root / "lsCurrent.html"
        self.listing.write_text("""
            <input id="frm_efCheck" value="N"><p id="totCnt"><span>1</span></p>
            <table class="listTable"><tr><td class="tit">
            <a onclick="lawInfoPop('123','20240101','1','20250201','Y')">예시법</a>
            </td></tr></table>""", encoding="utf-8")
        (self.root / "constitution.html").write_text("""
            <input id="lsNm" value="대한민국헌법"><input id="lsiSeq" value="61603">
            <input id="frm_efYd" value="19880225">""", encoding="utf-8")

    def test_reject_scheduled_or_incomplete_results(self):
        self.assertEqual(current.current_editions(self.root)["예시법"], (123, "20250201"))
        html = self.listing.read_text(encoding="utf-8")
        for bad in [html.replace("'Y'", "'N'"), html.replace("value=\"N\"", "value=\"Y\""),
                    html.replace("<span>1</span>", "<span>0</span>")]:
            self.listing.write_text(bad, encoding="utf-8")
            with self.assertRaises(ValueError):
                current.current_editions(self.root)

    def test_new_effective_date_and_lower_sequence(self):
        source = '''  ⟨⟨2, 3⟩, false, "", "제2조의3(나이)", #[
    ⟨.paragraph 1, "① 신청자는 10세 이상 14세 미만이어야 한다."⟩]⟩'''
        manual = "namespace KoreanLaw.Sample\n\ndef manual : Nat := 7\n\n"
        for seq, date in [(123, "20250101"), (456, "20250101"), (456, "20250201")]:
            row = ["Sample", "예시법", seq, date, 2, 3, 0, 1, "archive"]
            self.catalog.write_text(json.dumps({"예시": [row]}), encoding="utf-8")
            target = self.root / "Sample.lean"
            target.write_text(manual + rules.MARK + "\n-- 기존 추출문\n", encoding="utf-8")
            new = ["Sample", "예시법", 123, "20250201", 2, 3, 0, 1, "html"]
            with (patch.object(current.laws, "CATALOG", self.catalog),
                  patch.object(current.laws, "ROOT", self.src),
                  patch.object(current, "replacement", return_value=(new, source)) as convert,
                  patch.object(sys, "argv", ["check_current.py", "--html-dir", str(self.root), "--update"]),
                  redirect_stdout(StringIO())):
                current.main()
                current.main()
                convert.assert_called_once()
            result = target.read_text(encoding="utf-8")
            self.assertTrue(result.startswith(manual))
            self.assertIn("제2조의3제1항.", result)
            self.assertIn("age ≥ 10 ∧ age < 14", result)
            self.assertNotIn("기존 추출문", result)
            self.assertEqual(json.loads(self.catalog.read_text(encoding="utf-8"))["예시"], [new])

    def test_no_partial_writes_on_error(self):
        rows = [[module, title, 1, "20240101", 1, 1, 0, 1, "archive"]
                for module, title in [("First", "예시법"), ("Second", "다른법")]]
        original = json.dumps({"예시": rows})
        self.catalog.write_text(original, encoding="utf-8")
        (self.root / "First.lean").write_text("namespace First\nend First\n", encoding="utf-8")
        updated = {"예시법": (2, "20250101"), "다른법": (3, "20250101")}
        with (patch.object(current.laws, "CATALOG", self.catalog),
              patch.object(current.laws, "ROOT", self.src),
              patch.object(current, "current_editions", return_value=updated),
              patch.object(current, "replacement", side_effect=[(rows[0], "new"), ValueError()]),
              patch.object(sys, "argv", ["check_current.py", "--update"]),
              redirect_stdout(StringIO()), self.assertRaises(ValueError)):
            current.main()
        self.assertEqual(self.catalog.read_text(encoding="utf-8"), original)
        self.assertFalse((self.src / "First.lean").exists())


class ArticleTest(unittest.TestCase):
    def test_detail_numbers_preserve_original_parentheses(self):
        body = BeautifulSoup("""
            <p class="pty1_p4"><label>제2조</label> 다음과 같다.</p>
            <p class="pty1_de4_1">1) 첫째</p>
            <p class="pty1_de4_1">(12) 둘째</p>""", "lxml")
        article = laws.split_article(body, laws.lines(body))
        self.assertIn('⟨.detail 1, "1) 첫째"⟩', article)
        self.assertIn('⟨.detail 12, "(12) 둘째"⟩', article)


class RuleTest(unittest.TestCase):
    def test_deleted_entries_and_alternatives(self):
        source = '''  ⟨⟨1, 0⟩, true, "", "제1조", #[
    ⟨.body, "삭제 <2023. 1. 1.>"⟩]⟩,
  ⟨⟨2, 0⟩, false, "", "제2조(선택)", #[
    ⟨.body, "다음 각 호의 어느 하나에 해당하는 경우"⟩,
    ⟨.item ⟨1, 0⟩, "1. 신청"⟩,
    ⟨.item ⟨1, 2⟩, "1의2. 동의"⟩,
    ⟨.item ⟨2, 0⟩, "2. 삭제"⟩]⟩
  addenda := #[
    "부칙 5년 이내"
  ]'''
        blocks = list(rules.blocks(source))
        self.assertEqual(len(blocks), 1)
        self.assertIn("item1 ∨ item1s2", blocks[0])
        self.assertNotIn("item2", blocks[0])

    def test_definition_names_on_partial_rules(self):
        source = '''  ⟨⟨2, 0⟩, false, "", "제2조(정의)", #[
    ⟨.body, "이 법에서 사용하는 용어의 뜻은 다음과 같다."⟩,
    ⟨.item ⟨1, 0⟩, "1. “아동”이란 18세 미만인 사람을 말한다."⟩,
    ⟨.item ⟨1, 2⟩, "1의2. “청년”이란 19세 이상 34세 이하인 사람을 말한다."⟩]⟩'''
        child, youth = rules.blocks(source)
        self.assertIn("제2조제1호. ‘아동’의 정의 중 ‘18세 미만’", child)
        self.assertIn("제2조제1호의2. ‘청년’의 정의 중 ‘19세 이상 34세 이하’", youth)
        self.assertEqual(rules.condition_label("정의", '6. "가족" 또는 "유족"이란 사람'),
                         "‘가족’ 또는 ‘유족’의 정의")
        self.assertEqual(rules.condition_label("조정의 신청", '“신청자”는 20세'), "조정의 신청")

    def test_units(self):
        text = "3천만원 이하, 4분의 1 이상, 5년마다, 1억 2천만원 이하, 1년 6개월 이하"
        self.assertEqual([item[-1] for item in rules.local_rules("", text)],
                         ["won ≤ 30000000", "0 < base ∧ 4 * part ≥ 1 * base", "years = 5"])


if __name__ == "__main__":
    unittest.main()
