import { useState } from "react";
import { Link } from "react-router-dom"; 
import { useNavigate } from "react-router-dom";


function Login(){
    const[userName, setuserName] = useState("");
    const[password, setPassword] = useState("");

    const data = {
        userName : userName,
        password : password
    }

    const[error ,setError] = useState("");

    const navigate = useNavigate();


    
    async function handleSubmit(e) {
        e.preventDefault();

        try {
            const response = await fetch("http://localhost:8080/auth/login", {
                method: "POST",
                headers: {
                    "Content-Type": "application/json"
                },
                body: JSON.stringify(data)
            });

            if (!response.ok) {
                const err = await response.text();
                setError(err || "Invalid credentials");
                return;
            }

            const result = await response.json();

            localStorage.setItem("token", result.token);

            console.log("Username:", result.user.userName); 
            console.log("Token:", result.token);   

            setPassword("");
            setuserName("");
            setError("");
            navigate("/products");

        } catch (error) {
            setError("Something went wrong");
            console.log(error);
        }
    }
    return(
        <div className="form">
            <h2>Login</h2>
            <form>
                <label for="userName">User Name  </label>
                <input type="text" id="userName" name="userName" value={userName} onChange={(e) => setuserName(e.target.value)} required/><br/><br/>
                <label for="password">Password  </label>
                <input type="password" id="password" name="password" value={password} onChange={(e) => setPassword(e.target.value)} required/><br/><br/>
                <button onClick={handleSubmit}>Login</button>
            </form>
            <br/>
            <p>
                Don’t have an account?{" "}
                <Link to="/register">Sign up</Link>
            </p>
        </div>
    );  
}

export default Login