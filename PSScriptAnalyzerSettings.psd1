@{
    # Severity levels to include
    Severity = @('Error', 'Warning')
    
    # Rules to exclude (customize as needed)
    ExcludeRules = @(
        # These are commonly excluded rules - adjust based on your needs
        'PSAvoidUsingWriteHost'  # Sometimes needed for user output
    )
    
    # Rules to include
    IncludeRules = @(
        'PSAvoidUsingCmdletAliases',
        'PSAvoidUsingPlainTextForPassword',
        'PSAvoidUsingConvertToSecureStringWithPlainText',
        'PSAvoidUsingWMICmdlet',
        'PSAvoidUsingEmptyCatchBlock',
        'PSAvoidGlobalVars',
        'PSAvoidInvokingEmptyMembers',
        'PSUseDeclaredVarsMoreThanAssignments',
        'PSUseCmdletCorrectly',
        'PSUseShouldProcessForStateChangingFunctions',
        'PSAvoidUsingPositionalParameters',
        'PSReservedCmdletChar',
        'PSReservedParams',
        'PSMissingModuleManifestField',
        'PSUseBOMForUnicodeEncodedFile',
        'PSUseOutputTypeCorrectly',
        'PSProvideCommentHelp'
    )
}
