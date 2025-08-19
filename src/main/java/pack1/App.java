package pack1;

import com.google.auth.oauth2.GoogleCredentials;
import com.google.cloud.firestore.DocumentReference;
import com.google.cloud.firestore.DocumentSnapshot;
import com.google.cloud.firestore.Firestore;
import com.google.firebase.FirebaseApp;
import com.google.firebase.FirebaseOptions;
import com.google.firebase.cloud.FirestoreClient;
import java.io.InputStream; // Important: Change from FileInputStream
import java.util.Map;

public class App {

    public static void main(String[] args) throws Exception {

        // --- 1. INITIALIZE FIREBASE (New, more reliable method) ---
        ClassLoader classLoader = App.class.getClassLoader();
        InputStream serviceAccount = classLoader.getResourceAsStream("myportfolio-2c2b3-firebase-adminsdk-fbsvc-2bc3408388.json");

        // Check if the file was found
        if (serviceAccount == null) {
            System.out.println("Error: Private key file not found. Make sure it's in src/main/resources");
            return;
        }

        FirebaseOptions options = new FirebaseOptions.Builder()
            .setCredentials(GoogleCredentials.fromStream(serviceAccount))
            .build();

        if (FirebaseApp.getApps().isEmpty()) { // Check if the app is already initialized
             FirebaseApp.initializeApp(options);
        }
       
        System.out.println("Firebase has been initialized!");

        Firestore db = FirestoreClient.getFirestore();

        // --- 2. GET A SPECIFIC DOCUMENT ---
        String collectionName = "user_info";
        String documentId = "JqMH2Os7F2ewJ6CMi0Info";

        DocumentReference docRef = db.collection(collectionName).document(documentId);
        DocumentSnapshot document = docRef.get().get();

        // --- 3. PRINT THE DATA ---
        if (document.exists()) {
            System.out.println("Document data: " + document.getData());
            Map<String, Object> data = document.getData();
            System.out.println("Hello, " + data.get("user_name"));
        } else {
            System.out.println("No such document!");
        }
        
     // --- CLEANUP ---
     // FirebaseApp.getInstance().delete();
    }
}