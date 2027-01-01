import js from '@eslint/js'
import ts from 'typescript-eslint'
import vue from 'eslint-plugin-vue'
import stylistic from '@stylistic/eslint-plugin'

export default ts.config(
    {
        ignores: ['dist/**', 'node_modules/**', 'src-tauri/**', 'supabase/**'],
    },
    js.configs.recommended,
    ...ts.configs.recommended,
    ...vue.configs['flat/recommended'],
    {
        files: ['**/*.{js,ts,vue}'],
        plugins: { '@stylistic': stylistic },
        rules: {
            '@stylistic/quotes': ['error', 'single', { avoidEscape: true }],
            '@stylistic/semi': ['error', 'never'],
            'vue/multi-word-component-names': 'off',
        },
    },
    {
        files: ['**/*.vue'],
        languageOptions: {
            parserOptions: { parser: ts.parser },
        },
    },
    {
        // TypeScript already reports undefined identifiers. no-undef misfires on
        // type-only names and on browser globals such as `console`.
        files: ['**/*.ts', '**/*.vue'],
        rules: { 'no-undef': 'off' },
    },
)
