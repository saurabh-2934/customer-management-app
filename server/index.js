const express = require('express')

const cors = require('cors');
const path = require('path')
const { open } = require('sqlite')
const sqlite3 = require('sqlite3');
const { link } = require('fs');
const { error } = require('console');

const dbPath = path.join(__dirname, 'database.db')
const app = express()
app.use(cors());
app.use(express.json())

let database = null

const InitializeDbAndServer = async () => {
    try {

        database = await open({
            filename: dbPath,
            driver: sqlite3.Database
        })
        const PORT = 5000
        app.listen(PORT, () => {
            console.log(`Server Running On Port number: ${PORT}`)
        } )
    } catch (e) {
        console.log(`DB Error: ${e.message}`)
    }
}

InitializeDbAndServer()

const SelectQuery = (tableName, id) => {
   const selectCustomersQuery = `SELECT
          *
        FROM
            ${tableName}
        WHERE
            id = ${id}`
    return selectCustomersQuery
}

const capitalizeFirst = (str) => {
  if (!str) return "";
  return str.charAt(0).toUpperCase() + str.slice(1).toLowerCase();
}
// API 1 -- Create a new Cutomer
app.post('/api/customers', async (request, response) => {
    const { first_name, last_name, phone_number } = request.body

    if (!first_name || !last_name || !phone_number) {
        return response.status(400).json({ error_msg: "All fields are required" });
    }

    try {
        const phoneNumberCheckQuery = `
        SELECT *
        FROM
            customers
        WHERE
            phone_number = ${phone_number};`
    
        const phoneExist = await database.get(phoneNumberCheckQuery)
    
        if (phoneExist === undefined && phone_number.length === 10) {
            const createCustomerQuery = `
            INSERT INTO
                customers(first_name, last_name, phone_number)
            VALUES
                ('${first_name}', '${last_name}', '${phone_number}');`
            await database.run(createCustomerQuery);
            response.status(201)
            response.send("Customer Created")
        } else {
            response.status(400).json({error_msg: "Invalid mobile number"})
            
        }
    } catch (e) {
        response.status(400).json({error_msg: e.message})
    }
})

// API 2 -- Get All Customers
app.get('/api/customers', async (request, response) => {
  let { page } = request.query;

  page = parseInt(page) || 1; // default = 1
  const limit = 9;            // fixed limit for now
  const offset = (page - 1) * limit;

  try {
    // 1️⃣ Get total number of customers
    const countQuery = `SELECT COUNT(*) as total FROM customers;`;
    const countResult = await database.get(countQuery);
    const total = countResult.total;

    // 2️⃣ Get customers with limit & offset
    const selectCustomersQuery = `
      SELECT *
      FROM customers
      LIMIT ${limit} OFFSET ${offset};`;
    const customers = await database.all(selectCustomersQuery);

    // 3️⃣ Send response with pagination info
    response.json({
      total,                          // total records
      page,                           // current page
      totalPages: Math.ceil(total / limit), 
      limit,
      data: customers
    });
  } catch (e) {
    response.status(400).json({ error_msg: e.message });
  }
});


// API 3 -- Get Customer by id
app.get('/api/customers/:id', async (request, response) => {
    const { id } = request.params
    const selectCustomersQuery = SelectQuery('customers', id)
    const dbResponse = await database.all(selectCustomersQuery)

    if (dbResponse.length !== 0) {
        response.status(200)
        response.send(dbResponse)
    } else {
        response.status(400).json({error_msg: 'Customer not found'})
        
    }
})

// API 4 -- Update Customer Informatation
app.put('/api/customers/:id', async (request, response) => {
    const { id } = request.params

    
    let { first_name, last_name, phone_number } = request.body
    const userSelectQuery = SelectQuery('customers', id)
     
    const dbResponse = await database.get(userSelectQuery)
    if (dbResponse !== undefined) {
        if (!first_name && !last_name && !phone_number) {
            response.status(400).json({error_msg: 'update somthing'})
        }
        try {
            if (first_name.length === 0) {
                first_name = dbResponse.first_name
            }
            if (last_name.length === 0) {
                last_name = dbResponse.last_name
            }
            if (phone_number.length === 0) {
                phone_number = dbResponse.phone_number
            }  

            if (phone_number.length === 10) {
                const updateQuery = `
                UPDATE customers
                SET
                    first_name = '${first_name}',
                    last_name = '${last_name}',
                    phone_number = '${phone_number}'
                WHERE
                    id = ${id};`
                await database.run(updateQuery)
                response.status(200).json({ msg: 'Customer details updated successfully!!!' })
            } else {
                response.status(400).json({error_msg: 'Invalid phone number'})
            }
        }
        catch (e) {
            response.status(400).json({error_msg: e.message})
        }
    } else {
        response.status(400).json({error_msg: 'customer does not exists!!!'})
    }
})

// API 5 -- Delete customer
app.delete('/api/customers/:id', async (request, response) => {
    const { id } = request.params
    
    const selectCustomersQuery = SelectQuery('customers', id)
    const dbResponse = await database.get(selectCustomersQuery)
    if (dbResponse !== undefined) {
        // delete customer query
        const deleteQuery = `
            DELETE FROM customers
            WHERE
                id = ${id};`
        await database.run(deleteQuery)

        // delete address regarding customer
        const deleteAddress = `
            DELETE FROM addresses
            WHERE
                customer_id = ${id};
        `
        await database.run(deleteAddress)

        response.status(204)
        response.send(`Customer with id: ${id} is deleted`)
    } else {
        response.status(400)
        response.send("Customer does not Exists!!!")
    }
})

// API 6 -- Add new address to customer
app.post('/api/customers/:id/addresses', async (request, response) => {
    const { id } = request.params
    
    let { address_details, city, state, pin_code } = request.body

    console.log(id, address_details, city, state, pin_code)
     
    if (!address_details || !city || !state || !pin_code) {
        response.status(401).json({ error_msg: 'All fields are required' })
    } else {

            try {
                address_details = capitalizeFirst(address_details)
                city = capitalizeFirst(city)
                state = capitalizeFirst(state)
                const checkCustomerQuery = SelectQuery('customers', id)

                const isCustomerExists = await database.get(checkCustomerQuery)
                const insertQuery = `
                INSERT INTO
                    addresses(customer_id, address_details, city, state, pin_code)
                VALUES
                    (${id}, '${address_details}', '${city}', '${state}', '${pin_code}');`
            
                await database.run(insertQuery)
                response.status(201).json({ msg: 'Address added successfully!!!' })
            } catch (e) {
                response.status(400).json({ error_msg: e.message })
            }
    
    }

})

// API 7 -- Get address by customer id
app.get('/api/customers/:id/addresses', async (request, response) => {
    const { id } = request.params
    
    const checkCustomerQuery = SelectQuery('customers', id)

    const isCustomerExists = await database.get(checkCustomerQuery)

    if (isCustomerExists !== undefined) {
        const selectAddressQuery = `
            SELECT *
            FROM
                addresses
            WHERE
                customer_id = ${id};`
        const dbResponse = await database.all(selectAddressQuery)
        if (dbResponse.length !== 0) {
            response.status(200)
            response.send(dbResponse)
        } else {
            response.status(400).json({error_msg: "Customer does not have any Address"})
        }
    } else {
        response.status(400).json({error_msg: "Customer does not exist!!!"})
    }
})

// API 8 -- Update Specific Address
app.put('/api/addresses/:addressId', async (request, response) => {
    const { addressId } = request.params
    console.log(addressId)
    let { address_details, city, state, pin_code } = request.body
    
    address_details = capitalizeFirst(address_details)
    city = capitalizeFirst(city)
    state = capitalizeFirst(state)

    const selectAddressQuery = SelectQuery('addresses', addressId)
    const dbResponse = await database.get(selectAddressQuery)
    
    if (dbResponse !== undefined) {
        if (!address_details && !city && !state && !pin_code) {
            response.status(400).json({error_msg: 'update at least one section'})
        }
        try {
            if (address_details === '') {
                address_details = dbResponse.address_details
            }
            if (city === '') {
                city = dbResponse.city
            }
            if (state === '') {
                state = dbResponse.state
            }
            if (pin_code === '') {
                pin_code = dbResponse.pin_code
            }

            const updateAdressQuery = `
                UPDATE addresses
                SET
                   customer_id = ${dbResponse.customer_id},
                   address_details = '${address_details}',
                   city = '${city}',
                   state = '${state}',
                   pin_code = '${pin_code}'
                WHERE
                    id = ${addressId};`
            
            await database.run(updateAdressQuery)
            response.status(200).json({msg: 'Address updated successfully!!'})
        } catch (e) {
            response.status(400).json({error_msg: e.message})
        }
    } else {
        response.status(400)
        response.send("Address does not exist!!!")
    }
})

// API 9 -- delete address using address id
app.delete('/api/addresses/:addressId', async (request, response) => {
    const { addressId } = request.params
    
    const selectAddressQuery = SelectQuery('addresses', addressId)

    const dbResponse = await database.get(selectAddressQuery)

    if (dbResponse !== undefined) {
        const deleteQuery = `
            DELETE FROM addresses
            WHERE
                id = ${addressId};`
        
        await database.run(deleteQuery)
        response.status(204)
        response.send(`Address with id: ${addressId} is deleted`)
    } else {
        response.status(400).json({error_msg: "Address does not Exists!!!"})
    }
})

