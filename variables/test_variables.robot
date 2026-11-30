*** Variables ***
${URL}                  https://www.saucedemo.com/
${BROWSER}              chrome
${VALID_USER}           standard_user
${LOCKED_USER}          locked_out_user
${PASSWORD}             secret_sauce
${LOCKED_ERROR_MSG}     Epic sadface: Sorry, this user has been locked out.
${INPUT_USERNAME}       css:[data-test="username"]
${INPUT_PASSWORD}       css:[data-test="password"]
${BTN_LOGIN}            css:[data-test="login-button"]
${ERROR_BANNER}         css:[data-test="error"]
${INVENTORY_LIST}       css:.inventory_list

${HEADLESS}              ${False}
