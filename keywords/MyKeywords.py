from robot.api.deco import keyword
from robot.libraries.BuiltIn import BuiltIn


class MyKeywords:
    @keyword("Login With Credentials")
    def login_with_credentials(self, username, password):
        selib = BuiltIn().get_library_instance("SeleniumLibrary")
        selib.input_text("name:email", username)
        selib.input_text("name:password", password)
        selib.click_button("xpath://input[@value='Login']")
