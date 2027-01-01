import { createClient } from '@supabase/supabase-js'

const supabaseUrl = import.meta.env.VITE_SUPABASE_URL
const supabasePublishableKey = import.meta.env.VITE_SUPABASE_PUBLISHABLE_KEY

let supabase: any = null

async function signUpWithEmail(email: string, password: string) {
    try {
        const { data, error } = await supabase.auth.signUp({
            email: email,
            password: password,
        })
        if (error)
            console.log('Error from supabase when signing up a new user', error)

        return data

    } catch (e) {
        console.log('Error when signing up a new user', e)
    }
}

async function signInWithEmail(email: string, password: string) {
    try {
        const { data, error } = await supabase.auth.signInWithPassword({
            email: email,
            password: password,
        })
        if (error)
            console.log('Error from supabase when signing in with a user account', error)

        return data

    } catch (e) {
        console.log('Error when signing in with a user account', e)
    }
}

const getSupabaseClient = () => {
    if (!supabase)
        supabase = createClient(supabaseUrl, supabasePublishableKey)

    return supabase
}

export { getSupabaseClient, signUpWithEmail, signInWithEmail }

