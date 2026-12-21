# Mini Hash

## Password policy

- Password length: 11 digits
- Allowed characters: 0-9
- Number of generated passwords: 10
- Hash algorithm: MD5

## Security

Passwords are generated using Python's `secrets` module.

MD5 is used for educational purposes only and should not be used for real password storage.

## CrackStation test

10 MD5 hashes generated from random 11-digit numeric passwords were tested using CrackStation.

Result:
- 10 out of 10 hashes returned "Not Found".
- None of the passwords were found in CrackStation's database.

This does not mean the passwords are impossible to crack.

## Hashcat test

The 10 MD5 hashes were tested using Hashcat with an 11-digit numeric mask attack.

Result:
- 10 out of 10 passwords were cracked.
- Recovery rate: 100%.
- Hashcat runtime: approximately 1 hour and 15 minutes.
- Attack type: Brute-force mask attack.
- Hash mode: MD5 (mode 0).

This demonstrates that all 10 randomly generated 11-digit numeric passwords could be recovered using Hashcat, even though none of the hashes were found in CrackStation's database.

## Password length experiment – CrackStation

Sequential numeric passwords starting with 123456789... were tested at different lengths.

Results:
- 6–10 digits: All tested passwords were found.
- 11 digits: Not tested as a sequential pattern. The separate test with 10 randomly generated 11-digit passwords returned "Not Found" for all.
- 12–22 digits: All tested passwords were found.
- 23–52 digits: Results varied. Some were found and some were not.
- 53–62 digits: None were found.
- 63–64 digits: Both were found.
- 65–77 digits: None were found.

## Reflection

The experiment shows that CrackStation can find some long numeric passwords while failing to find others.

There is no exact maximum password length where CrackStation stops working. The result depends on whether the corresponding hash exists in its database.

Longer and more random passwords are generally harder to crack through brute-force attacks.

## Bonus 1 – SSM PIN2

The challenge used two hashing algorithms in sequence:
- First MD5
- Then SHA-1

A Python script was created to test all 1,000,000 possible six-digit PIN codes.

Result:
- PIN found: 685407
- PIN verified successfully on the challenge website.
- Flag: `cratectf{hashi_bashi_pumpkin_juice}`

The script is available in `solve-pin2.py`.

## Bonus 2 – Yescrypt with John the Ripper

The Linux shadow file was analyzed to identify the yescrypt hash format.

The hash was extracted using unshadow and tested with John the Ripper.

Attack method:
- Hash algorithm: yescrypt
- Dictionary: rockyou.txt
- Tool: John the Ripper
- Attack type: Dictionary attack

Result:
- Username: kali
- Password: kali
- 1 out of 1 password hashes cracked.

A Bash script called `crack-yescrypt.sh` was created to automate the process.

The script accepts a shadow file, checks the required tools and wordlist, runs John the Ripper, and displays the results using `john --show`.

---

## PWNED! 🔓

Recovered: 10/10

![Pwned](pwned.png)
