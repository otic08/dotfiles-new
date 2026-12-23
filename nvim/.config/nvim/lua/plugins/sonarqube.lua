-- SonarLint language server (sonarlint-ls.jar) is compiled for Java 21+.
-- Prefer a JDK 21 install; fall back to whatever `java` is on PATH.
local function sonar_java()
  local jdk21 = '/usr/lib/jvm/java-21-openjdk-amd64/bin/java'
  if vim.fn.executable(jdk21) == 1 then return jdk21 end
  return vim.fn.exepath('java')
end

-- Lists are replaced (not merged) by vim.tbl_deep_extend, so the full
-- command must be given, not just the java binary.
local ext = vim.fn.stdpath('data') .. '/sonarqube/extension'
local analyzers = {
  'sonargo', 'sonarhtml', 'sonariac', 'sonarjava', 'sonarjavasymbolicexecution',
  'sonarjs', 'sonarphp', 'sonarpython', 'sonartext', 'sonarxml',
}
local cmd = { sonar_java(), '-jar', ext .. '/server/sonarlint-ls.jar', '-stdio', '-analyzers' }
for _, a in ipairs(analyzers) do
  table.insert(cmd, ext .. '/analyzers/' .. a .. '.jar')
end

require('sonarqube').setup({
  lsp = { cmd = cmd },
  java = { await_jdtls = false },
})
