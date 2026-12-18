#!/usr/bin/env python3

import hashlib

correct_hash = "724fbb027396e86ab68c116ad40fb9b6ebba09fb"

for number in range(1000000):
    pin = f"{number:06d}"

    md5_hash = hashlib.md5(pin.encode()).digest()
    result = hashlib.sha1(md5_hash).hexdigest()

    if result == correct_hash:
        print(f"PIN hittad: {pin}")
        break
else:
    print("Ingen PIN hittades.")
