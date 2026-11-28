import express, { type Express, type Request, type Response } from 'express'

const app: Express = express()

app.get('/', (_req: Request, res: Response) => {
    return res.status(200).json({ msg: 'ok' })
})

app.post('/register/pet', (req: Request, res: Response) => {
    return res.status(200).json({ msg: 'ok' })
})

app.listen(3000, () => {
    console.log(`express application running on port http://localhost:${3000}`)
})
