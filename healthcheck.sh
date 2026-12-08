#!/bin/sh
#
# MIT License
#
# Copyright (C) 2026 The Little Hackers.  All rights reserved.
#
# Permission is hereby granted, free of charge, to any person obtaining
# a copy of this software and associated documentation files (the
# "Software"), to deal in the Software without restriction, including
# without limitation the rights to use, copy, modify, merge, publish,
# distribute, sublicense, and/or sell copies of the Software, and to
# permit persons to whom the Software is furnished to do so, subject to
# the following conditions:
#
# The above copyright notice and this permission notice shall be
# included in all copies or substantial portions of the Software.
#
# THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND,
# EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF
# MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.
# IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY
# CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT,
# TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE
# SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.

# @note: The `nc` command could remain open because it doesn't receive
#     an EOF (end of file) signal to terminate after printing the stats.
#     We close the connection after the stats command is sent.  One way
#     to do this is by using the `-w` option to set a timeout.
#
# @note: The output of `nc` is redirected to `/dev/null` to suppress it
#     since we're only interested in the exit code.
echo stats | nc -w 1 localhost 11211 > /dev/null
EXIT_CODE=$?
echo "Return code: $EXIT_CODE"

if [ $EXIT_CODE -ne 0 ]; then
  exit 1
fi

exit 0
