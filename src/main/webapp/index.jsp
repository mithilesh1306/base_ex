<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Firebase Front-End</title>
    <style>
        body { font-family: sans-serif; padding: 20px; }
        form { margin-top: 30px; border-top: 1px solid #ccc; padding-top: 20px; }
        input { display: block; margin-bottom: 10px; padding: 5px; }
    </style>
</head>
<body>

    <h1>Data from Firestore:</h1>
    <p id="readData">Loading...</p>

    <form id="addUserForm">
        <h2>Add a New User</h2>
        <label for="userName">Name:</label>
        <input type="text" id="userName" name="userName" required>

        <label for="userAge">Age:</label>
        <input type="number" id="userAge" name="userAge" required>

        <button type="submit">Save User to Firebase</button>
    </form>


    <script type="module">
        
        import { initializeApp } from "https://www.gstatic.com/firebasejs/10.12.2/firebase-app.js";
        
        import { getFirestore, doc, getDoc, collection, addDoc } from "https://www.gstatic.com/firebasejs/10.12.2/firebase-firestore.js";

        
        const firebaseConfig = {
          apiKey: "AIzaSyCwqCmNj-wIZHvaQTsZQoFnJd2VoaES64Q",
          authDomain: "myportfolio-2c2b3.firebaseapp.com",
          projectId: "myportfolio-2c2b3",
          storageBucket: "myportfolio-2c2b3.appspot.com",
          messagingSenderId: "270902939688",
          appId: "1:270902939688:web:927ad7be5dac2cc0c9651d"
        };

        // --- 2. INITIALIZE FIREBASE ---
        const app = initializeApp(firebaseConfig);
        const db = getFirestore(app);

        // --- 3. FUNCTION TO WRITE NEW DATA ---
        const addUserForm = document.getElementById("addUserForm");
        addUserForm.addEventListener("submit", async (e) => {
            e.preventDefault(); // Prevents the page from reloading

            // Get the values from the form
            const name = addUserForm.userName.value;
            const age = parseInt(addUserForm.userAge.value); // Convert age to a number

            try {
                // The 'addDoc' function adds a new document with a unique, auto-generated ID
                const docRef = await addDoc(collection(db, "user_info"), {
                    user_name: name,
                    user_age: age,
                });
                
                alert("User added successfully with ID: " + docRef.id);
                addUserForm.reset(); // Clear the form
            } catch (error) {
                console.error("Error adding document: ", error);
                alert("Error adding user. Check the console.");
            }
        });

        // --- 4. EXISTING FUNCTION TO READ DATA (for demonstration) ---
        async function readUserData() {
            const docRef = doc(db, "user_info", "JqMH2Os7F2ewJ6CMi0Info");
            const docSnap = await getDoc(docRef);
            if (docSnap.exists()) {
                document.getElementById("readData").textContent = "Reading user: " + docSnap.data().user_name;
            } else {
                document.getElementById("readData").textContent = "Could not find user to read.";
            }
        }
        
        readUserData(); // Call the read function when the page loads

    </script>
</body>
</html>