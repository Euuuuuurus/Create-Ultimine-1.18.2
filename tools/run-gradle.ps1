# Helper to run Gradle with the correct JDK 17 and a workspace-local GRADLE_USER_HOME
# (the DSH sandbox only allows writes inside the workspace).
#
# JDK 17: uses the system-wide Microsoft OpenJDK 17 install. The former
# workspace-local copy (tools\jdk17, 17.0.8) was removed on 2026-12-20.
#
# Remaining sandbox workarounds (see README "本机（DSH 沙箱）环境 workaround"):
#  - GRADLE_USER_HOME inside the workspace (.gradle-home).
#  - -Dnet.minecraftforge.gradle.check.certs=false: the sandbox's Windows Schannel TLS
#    stack cannot validate maven.minecraftforge.net, so ForgeGradle aborts while applying
#    the plugin. Only needed here; on a normal machine remove this flag (and the whole
#    JAVA_TOOL_OPTIONS line).
#
# The former --patch-module=jdk.zipfs workaround was removed: the patch directory
# (tools/zipfs-patch) no longer exists. If a ReadOnlyFileSystemException ever reappears,
# rebuild the patch with tools/PatchZipfs.java and re-add the flag.
param(
    [Parameter(ValueFromRemainingArguments = $true)]
    [string[]]$Args
)
$ErrorActionPreference = 'Stop'
$env:JAVA_HOME = 'C:\Program Files\Microsoft\jdk-17.0.20.101-hotspot'
$env:Path = "$env:JAVA_HOME\bin;$env:Path"
$env:GRADLE_USER_HOME = 'D:\agent\createUltimine\.gradle-home'
$env:JAVA_TOOL_OPTIONS = '-Dnet.minecraftforge.gradle.check.certs=false'
& (Join-Path $PSScriptRoot '..\gradlew.bat') @Args
exit $LASTEXITCODE