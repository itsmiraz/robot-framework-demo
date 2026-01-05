import os
import sys
from dotenv import load_dotenv
import subprocess

load_dotenv()

test = "tests/login_test.robot"
if len(sys.argv) > 1 and sys.argv[1] == "advanced":
    test = "tests/advanced_login_test.robot"

subprocess.run(
    ["robot", "--pythonpath", ".", test],
    env=os.environ
)
