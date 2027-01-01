import { getSupabaseClient } from './supabase_client'

let dbClient: string = 'supabase'
let db: any = null

const setDbClient = (newDb: string) => {
    dbClient = newDb
}

const getDBClient = (dbClientToUse: string) => {
    switch (dbClientToUse) {
        case 'supabase':
            db = getSupabaseClient()
            break
        default:
            throw Error(`DB Client ${dbClientToUse} is not supported`)
    }
}

const signUp = (email: string, password: string) => {
    getDBClient(dbClient)
    return db.signUpWithEmail(email, password)
}

const logIn = (email: string, password: string) => {
    getDBClient(dbClient)
    return db.signInWithEmail(email, password)
}


export { setDbClient, signUp, logIn }

