<script setup lang="ts">
import { ref } from 'vue'
// import { logIn, signUp } from './libs/db_handler'

const email = ref('')
const password = ref('')
const loading = ref(false)

async function signUpUser() {
    loading.value = true
    try {
        // signUp(email.value, password.value)
        console.log('Test signup', email.value, password.value)
    }
    catch (e) {
        console.log('Error from login', e)
    }
    loading.value = false
}

async function logInUser() {
    loading.value = true
    try {
        // logIn(email.value, password.value)
        console.log('Test login', email.value, password.value)
    }
    catch (e) {
        console.log('Error from login', e)
    }
    loading.value = false
}

</script>

<template>
  <main class="container">
    <h1>Welcome to ExpenseCalendar</h1>

    <div class="user-form">
      <input
        id="email"
        v-model="email"
        asdf
        type="email"
        placeholder="Enter your email..."
      >
      <input
        id="password"
        v-model="password"
        type="password"
        placeholder="Enter your password..."
      >
      <button @click="signUpUser()">
        Sign up
      </button>
      <button @click="logInUser()">
        Log in
      </button>
    </div>
  </main>
</template>

<style>
:root {
    font-family: Inter, Avenir, Helvetica, Arial, sans-serif;
    font-size: 16px;
    line-height: 24px;
    font-weight: 400;

    color: #0f0f0f;
    background-color: #f6f6f6;

    font-synthesis: none;
    text-rendering: optimizeLegibility;
    -webkit-font-smoothing: antialiased;
    -moz-osx-font-smoothing: grayscale;
    -webkit-text-size-adjust: 100%;
}

.container {
    margin: 0;
    padding-top: 10vh;
    display: flex;
    flex-direction: column;
    justify-content: center;
    text-align: center;
}

.user-form {
    display: flex;
    flex-direction: column;
    justify-content: center;
    text-align: center;
}

.row {
    display: flex;
    justify-content: center;
}

h1 {
    text-align: center;
}

input,
button {
    border-radius: 8px;
    border: 1px solid transparent;
    padding: 0.6em 1.2em;
    font-size: 1em;
    font-weight: 500;
    font-family: inherit;
    color: #0f0f0f;
    background-color: #ffffff;
    transition: border-color 0.25s;
    box-shadow: 0 2px 2px rgba(0, 0, 0, 0.2);
}

button {
    cursor: pointer;
}

button:hover {
    border-color: #396cd8;
}

button:active {
    border-color: #396cd8;
    background-color: #e8e8e8;
}

input,
button {
    outline: none;
}

@media (prefers-color-scheme: dark) {
    :root {
        color: #f6f6f6;
        background-color: #2f2f2f;
    }

    a:hover {
        color: #24c8db;
    }

    input,
    button {
        color: #ffffff;
        background-color: #0f0f0f98;
    }

    button:active {
        background-color: #0f0f0f69;
    }
}
</style>
