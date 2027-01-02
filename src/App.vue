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

<style scoped>
.container {
    height: 100vh;
    padding-top: 5vh;
    display: flex;
    flex-direction: column;
    text-align: center;
    color: var(--color-fg);
    align-items: center;
    background-color: var(--color-bg);
}

.user-form {
    display: flex;
    width: 50%;
    flex-direction: column;
    gap: 10px;
    text-align: center;
    align-items: center;
}

button {
    background-color: var(--color-bg);
    color: var(--color-fg);
    border-radius: var(--radius);
    border: 1px solid var(--color-surface-raised);
    max-width: 350px;
    min-width: 150px;
    min-height: 25px;
}

button:hover {
    cursor: pointer;
}

</style>

