import ts from 'typescript-eslint'
import hooks from 'eslint-plugin-react-hooks'
export default [
 {ignores:['dist/**','src/api.generated.ts','playwright-report/**','test-results/**']},
 ...ts.configs.recommended,
 {files:['src/**/*.tsx'],plugins:{'react-hooks':hooks},rules:{'react-hooks/rules-of-hooks':'error','react-hooks/exhaustive-deps':'error'}}
]
