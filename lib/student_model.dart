//student details
//a class-storage box
class StudentInformation {
  String fullName;
  String email;
  String regNumber;
  bool isregisteredSuccessfully = false;
  //constructor with same name as class name
  StudentInformation(this.fullName, this.email, this.regNumber);
  // method to check input and return boolean value
  bool validateCredentials() {
    //trim.to clean any accidental spaces
    if (fullName.trim().isEmpty || regNumber.trim().isEmpty) {
      return false;
    }
    //email validation
    if (!email.contains("@") || !email.endsWith(".ke")) {
      return false;
    }
    return true;
  }

  //processing and save
  //calls method-validatecredentials-check if it pass
  bool saveLocalStorage() {
    if (validateCredentials()) {
      isregisteredSuccessfully = true;
      return true;
    } else {
      return false;
    }
  }
}


