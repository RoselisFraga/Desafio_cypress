
import accountService from '../support/api/accountService'
import { generateEmail } from '../support/utils/generateUser'

describe('API - Criacao de usuário', () => {

  it('Deve criar usuário com sucesso', () => {

    cy.fixture('userData').then((user) => {

      const requestBody = {
        ...user,
        email: generateEmail()
      }

      accountService.createAccount(requestBody)
        .then((response) => {

          // Status 
          expect(response.status).to.eq(201)

          // Tipo de resposta
          expect(response.body).to.have.all.keys(
            'responseCode',
            'message'
          )

          // Validações da resposta no Postman
          expect(response.body.responseCode).to.eq(201)
          expect(response.body.message).to.eq('User created!')

          // Validar criação do usuário
          expect(response.body.message)
            .to.contain('User created')

        })
    })
  })
})