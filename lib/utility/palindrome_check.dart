class PalindromeCheck {

  //Palindrome check for the name of the class
  //isPalindrome static function
  static bool isPalindrome(String input) {
    final normalized = input.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');
    return normalized == normalized.split('').reversed.join('');
  }
}