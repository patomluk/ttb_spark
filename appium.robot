*** Settings ***
Library    AppiumLibrary
Library    DateTime
Library    String

*** Variables ***
${APPIUM_SERVER}     http://127.0.0.1:4723
${PLATFORM_NAME}     Android
${AUTOMATION_NAME}   UiAutomator2
${DEVICE_NAME}       emulator-5554
${APP_PACKAGE}       com.avjindersinghsekhon.minimaltodo
${APP_ACTIVITY}      com.example.avjindersinghsekhon.toodle.MainActivity

*** Test Cases ***
Verify User Can Add A New Todo Item
    [Documentation]    Test adding a new task to the Minimal-Todo app
    Open Application        ${APPIUM_SERVER}
        ...                 platformName=${PLATFORM_NAME}
        ...                 appium:automationName=${AUTOMATION_NAME}
        ...                 appium:deviceName=${DEVICE_NAME}
        ...                 appium:appPackage=${APP_PACKAGE}
        ...                 appium:appActivity=${APP_ACTIVITY}

    Wait Until Element Is Visible    id=com.avjindersinghsekhon.minimaltodo:id/addToDoItemFAB
    Click Element                    id=com.avjindersinghsekhon.minimaltodo:id/addToDoItemFAB
    
    Wait Until Element Is Visible    id=com.avjindersinghsekhon.minimaltodo:id/userToDoEditText
    Input Text                       id=com.avjindersinghsekhon.minimaltodo:id/userToDoEditText    Test
    
    Click Element                    id=com.avjindersinghsekhon.minimaltodo:id/makeToDoFloatingActionButton
    
    Wait Until Element Is Visible    xpath=//android.widget.TextView[@text='Test']
    Element Should Be Visible        xpath=//android.widget.TextView[@text='Test']
    
    Close Application

Verify User Can Add A New Todo Item with Remind Me
    [Documentation]    Test adding a new task to the Minimal-Todo app with Remind Me
    Open Application        ${APPIUM_SERVER}
        ...                 platformName=${PLATFORM_NAME}
        ...                 appium:automationName=${AUTOMATION_NAME}
        ...                 appium:deviceName=${DEVICE_NAME}
        ...                 appium:appPackage=${APP_PACKAGE}
        ...                 appium:appActivity=${APP_ACTIVITY}

    Wait Until Element Is Visible    id=com.avjindersinghsekhon.minimaltodo:id/addToDoItemFAB
    Click Element                    id=com.avjindersinghsekhon.minimaltodo:id/addToDoItemFAB
    
    Wait Until Element Is Visible    id=com.avjindersinghsekhon.minimaltodo:id/userToDoEditText
    Input Text                       id=com.avjindersinghsekhon.minimaltodo:id/userToDoEditText    Test Remind Me Today
    
    Wait Until Element Is Visible    id=com.avjindersinghsekhon.minimaltodo:id/toDoHasDateSwitchCompat
    Click Element                    id=com.avjindersinghsekhon.minimaltodo:id/toDoHasDateSwitchCompat

    Wait Until Element Is Visible    id=com.avjindersinghsekhon.minimaltodo:id/newToDoDateTimeReminderTextView
    ${remind_date}     Get Text        id=com.avjindersinghsekhon.minimaltodo:id/newToDoDateTimeReminderTextView
    ${remind_date}=    Replace String    ${remind_date}    Reminder set for${SPACE}    ${EMPTY}
    
    ${remind_date}=    Convert Date    ${remind_date}    
    ...                             date_format=%d %b, %Y, %I:%M %p    
    ...                             result_format=%b %d, %Y${SPACE} %I:%M %p
    ${remind_date}=       Replace String Using Regexp    ${remind_date}    ([A-Za-z]{3})\\s0    \\1${SPACE}
    Click Element                    id=com.avjindersinghsekhon.minimaltodo:id/makeToDoFloatingActionButton
    
    Wait Until Element Is Visible    xpath=//android.widget.TextView[@text='Test Remind Me Today']
    Element Should Be Visible        xpath=//android.widget.TextView[@text='Test Remind Me Today']
    
    Wait Until Element Is Visible    xpath=//android.widget.TextView[contains(@text, "${remind_date}")]
    Element Should Be Visible        xpath=//android.widget.TextView[contains(@text, "${remind_date}")]
    Close Application

Verify User Can Delete A Todo Item
    [Documentation]    Test Delete a task to the Minimal-Todo app
    Open Application        ${APPIUM_SERVER}
        ...                 platformName=${PLATFORM_NAME}
        ...                 appium:automationName=${AUTOMATION_NAME}
        ...                 appium:deviceName=${DEVICE_NAME}
        ...                 appium:appPackage=${APP_PACKAGE}
        ...                 appium:appActivity=${APP_ACTIVITY}

    Wait Until Element Is Visible    id=com.avjindersinghsekhon.minimaltodo:id/addToDoItemFAB
    Click Element                    id=com.avjindersinghsekhon.minimaltodo:id/addToDoItemFAB
    
    Wait Until Element Is Visible    id=com.avjindersinghsekhon.minimaltodo:id/userToDoEditText
    Input Text                       id=com.avjindersinghsekhon.minimaltodo:id/userToDoEditText    Test
    
    Click Element                    id=com.avjindersinghsekhon.minimaltodo:id/makeToDoFloatingActionButton
    
    Wait Until Element Is Visible    xpath=//android.widget.TextView[@text='Test']
    Element Should Be Visible        xpath=//android.widget.TextView[@text='Test']
    
    Wait Until Element Is Visible    xpath=//android.widget.RelativeLayout
    ${location}=    Get Element Location    xpath=//android.widget.RelativeLayout
    ${size}=        Get Element Size        xpath=//android.widget.RelativeLayout
    ${start_x}=    Evaluate    int(${location}[x] + (${size}[width] * 0.9))
    
    ${end_x}=      Evaluate    int(${location}[x] + (${size}[width] * 0.1))
    
    ${y_center}=   Evaluate    int(${location}[y] + (${size}[height] * 0.5))
    
    Swipe    start_x=${start_x}    start_y=${y_center}    end_x=${end_x}    end_y=${y_center}    duration=1000

    Wait Until Page Does Not Contain Element    xpath=//android.widget.TextView[@text='Test']    timeout=10s 
    Page Should Not Contain Element        xpath=//android.widget.TextView[@text='Test']

    Close Application
