+++
date = '2026-12-18T20:31:39+01:00'
draft = false
title = 'Node.js 26.15.1 Release'
author = "[John Fox Maule](https://github.com/john-fox-maule)"
categories = ["Security"]
tags = ["Node.js"]
+++

## Node.js release 26.15.1

On December 17th Node.js released v26.15.1, including critical security fixes.

OpenJS Foundation rates [CVE-2026-143945](https://www.cve.org/CVERecord?id=CVE-2026-143945) with a score of 9.8

A use-after-free in the JSON parser of V8, the JavaScript engine bundled with Node.js, lets malformed input corrupt process memory. When JSON.parse() rejects certain deeply nested, malformed documents, the iterative parser in JsonParser::ParseJsonValue() returns early from several syntax error paths without unwinding its continuation stack, so the per-level HandleScopes are closed out of order and a handle block that is still in use is released and later reused. The call throws a SyntaxError as expected, and catching it does not help, but the process keeps running with corrupted memory. A remote, unauthenticated attacker who can send JSON to an application, for example through a request body parsed with JSON.parse() or a framework JSON body parser, can crash the process and, as demonstrated to the project, execute arbitrary code. This vulnerability affects Node.js 26.x.

For further info see the [release notes — Node.js 26.15.1 (LTS)](https://nodejs.org/en/blog/release/v26.15.1) 