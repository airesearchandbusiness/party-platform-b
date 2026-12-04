import shutil
import subprocess
import tempfile
import unittest
from pathlib import Path

RUNNER = Path(__file__).resolve().parents[1] / 'clients/native/windows/runner'

# Each case: currently registered command, this copy's command, expected
# decision (1 = write this copy's command, 0 = leave the registration alone).
DRIVER = r'''
#include <cstdio>
#include "url_scheme_policy.h"

int main() {
  const std::wstring self = L"\"D:\\portable\\Party.exe\" \"%1\"";
  struct Case { const wchar_t* existing; int expected; } cases[] = {
    {L"", 1},
    {L"\"D:\\portable\\Party.exe\" \"%1\"", 0},
    {L"\"d:\\PORTABLE\\party.exe\" \"%1\"", 0},
    {L"\"C:\\Users\\a\\AppData\\Local\\Party\\current\\Party.exe\" \"%1\"", 1},
    {L"\"C:\\old build\\PARTY.EXE\" \"%1\"", 1},
    {L"\"C:\\Program Files\\Other\\other.exe\" \"%1\"", 0},
    {L"\"C:\\Games\\myparty.exe\" \"%1\"", 0},
  };
  int failures = 0;
  for (const Case& c : cases) {
    const int actual = ShouldRegisterUrlScheme(c.existing, self, L"Party.exe") ? 1 : 0;
    if (actual != c.expected) {
      std::wprintf(L"%ls: expected %d, got %d\n", c.existing, c.expected, actual);
      ++failures;
    }
  }
  return failures;
}
'''


@unittest.skipUnless(shutil.which('g++'), 'needs g++')
class WindowsUrlSchemeTest(unittest.TestCase):
    def test_takes_over_registrations_of_other_party_copies_only(self):
        with tempfile.TemporaryDirectory() as folder:
            source = Path(folder) / 'driver.cpp'
            binary = Path(folder) / 'driver'
            source.write_text(DRIVER)
            subprocess.run(
                ['g++', '-std=c++17', '-I', str(RUNNER), str(source), '-o', str(binary)],
                check=True,
            )
            result = subprocess.run([str(binary)], capture_output=True, text=True)
            self.assertEqual(result.returncode, 0, result.stdout)


if __name__ == '__main__':
    unittest.main()
