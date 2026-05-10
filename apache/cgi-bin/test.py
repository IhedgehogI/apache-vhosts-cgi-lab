#!/usr/bin/env python3

from art import text2art

print("Content-Type: text/html")
print()
print("<html><body><h1>TEST</h1><pre>")
print(text2art("TEST", font="block", chr_ignore=True))
print("</pre></body></html>")
