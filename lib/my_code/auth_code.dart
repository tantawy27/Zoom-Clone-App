import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthCode {
    
final FirebaseAuth _auth = FirebaseAuth.instance;  //FirebaseAuth get _auth {return FirebaseAuth.instance;
final FirebaseFirestore _firestore = FirebaseFirestore.instance;
final GoogleSignIn _googleSignIn = GoogleSignIn();


Stream<User?> get authChanges => _auth.authStateChanges();  //login or not login
User? get currentUser=>_auth.currentUser;   //class level, كنت ممكن اسميه يوزر عادي بس عشان تلغبطش بينو وبين الوزر بتاع اللوكال
SignInWithGoogle() async {
final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();              
final GoogleSignInAuthentication? googleAuth = await googleUser?.authentication; 
final credential =  GoogleAuthProvider.credential(
    accessToken: googleAuth?.accessToken ,
    idToken: googleAuth?.idToken,
    
);

UserCredential userCredential = await _auth.signInWithCredential(credential);

User? user = userCredential.user;       //Local Level not class level

if (user!=null) {
  if (userCredential.additionalUserInfo!.isNewUser) {
    _firestore
    .collection("users")
    .doc(user.uid)
    .set({'username':user.displayName,'uid': user.uid,'iamge':user.photoURL,'phonenumber':user.phoneNumber
    
    
    }
    
    );
    }

}

}

}