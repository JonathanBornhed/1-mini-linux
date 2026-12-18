# Mini Hash

## Password policy

- Password length: 11 digits
- Allowed characters: 0-9
- Number of generated passwords: 10
- Hash algorithm: MD5

## Security

Passwords are generated using Python's secrets module.
MD5 is used for educational purposes only and should not be used for real password storage.

## CrackStation test

10 MD5 hashes generated from random 11-digit numeric passwords were tested using CrackStation.

Result:
- 10 out of 10 hashes returned "Not Found".
- None of the passwords were found in CrackStation's database.

This demonstrates that the passwords were not available in CrackStation's lookup database. It does not mean they are impossible to crack.
