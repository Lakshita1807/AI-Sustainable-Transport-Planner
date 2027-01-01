import unittest

from streamlit.testing.v1 import AppTest

from app import compare


class PlannerTests(unittest.TestCase):
    def test_ranking_and_limits(self):
        result = compare(12.0, 1, 150, 60, "Balanced")
        self.assertEqual(len(result), 7)
        self.assertTrue(result.iloc[0]["Within limits"])
        self.assertTrue(result["Score"].between(0, 100).all())

    def test_rejects_invalid_inputs(self):
        for args in [(float("nan"), 1, 150, 60, "Balanced"),
                     (12, 0, 150, 60, "Balanced"),
                     (12, 1, 0, 60, "Balanced"),
                     (12, 1, 150, 60, "unknown")]:
            with self.subTest(args=args):
                with self.assertRaises(ValueError):
                    compare(*args)

    def test_streamlit_entry_point(self):
        test = AppTest.from_file("app.py").run()
        self.assertEqual(len(test.exception), 0)
        self.assertEqual(len(test.number_input), 4)
        test.number_input[0].set_value(50).run()
        self.assertEqual(len(test.exception), 0)


if __name__ == "__main__":
    unittest.main()
