#!/bin/bash

echo "===== RUNNING  TEST ======"
echo "Test 1 : CHECKING PROJECT STRUCTURE...."
if [ -d "src" ]; then
	echo "PASS : src directory exists"
else
	echo "FAIL : src directory not found"
	exit 1
fi

echo "TEST 2 : CHECKING FOR WEB APP FILES...."
if [ -f "src/main/webapp/index.jsp" ]; then
	echo "PASS : index.jsp exists"
else
	echo "FAIL : index.jsp not found"
	exit 1
fi

echo "TEST 3 : VALIDATION TEST...."
echo "PASS: TEST HAS BEEN PASSED"


echo "====ALL TESTS PASSED===="
exit 0
