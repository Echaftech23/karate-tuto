Feature: basic todo features

  Scenario: Get all todos from JSONPlaceholder
        Given url "https://jsonplaceholder.typicode.com/todos"
        When method get
        Then status 200
        And match response[0] contains { userId: '#number', id: '#number', title: '#string', completed: '#boolean' }

  Scenario: Create a new todo
        Given url "https://jsonplaceholder.typicode.com/todos"
        And request { "title": "New Todo", "completed": true, "userId": 1 }
        When method post
        Then status 201
        And match response contains { title: 'New Todo', completed: true, userId: 1 }

  Scenario: Update an existing todo
        Given url "https://jsonplaceholder.typicode.com/todos/1"
        And request { "title": "Updated Todo", "completed": false, "userId": 1 }
        When method put
        Then status 200
        And match response contains { title: 'Updated Todo', completed: false, userId: 1 }

  Scenario: Delete a todo
        Given url "https://jsonplaceholder.typicode.com/todos/1"
        When method delete
        Then status 200
        And match response == {}