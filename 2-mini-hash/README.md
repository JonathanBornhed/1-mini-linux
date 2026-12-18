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

## Hashcat test

The 10 MD5 hashes were tested using Hashcat with an 11-digit numeric mask attack.

Result:
- 1 out of 10 passwords was cracked.
- The recovered password was 88074115569.
- Hashcat ran for 24 seconds.
- The attack was stopped at 1.51% progress.

This shows that Hashcat can recover passwords through brute-force attacks even when they are not found in CrackStation's database.
