#!/bin/bash
APK_PATH = "/vagrant/apks/app-debug.apk
echo "Locating apk at: $APK_PATH"
if [ -f "$APK_PATH"]; then
    echo "APK found successfully"

    echo "Starting mobile test execution"

#Run pytest and output the results in junit.xml format for jenkins
sh 'python3 -m pytest tests/ --junit.xml=reports/junit_reports.xml' --alluredir=allure-results

echo "tests completed" 