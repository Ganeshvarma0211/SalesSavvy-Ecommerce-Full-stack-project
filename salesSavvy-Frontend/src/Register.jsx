import { useState } from "react"
import { Link, useNavigate } from "react-router-dom";


function Register(){
    const[email, setemail] = useState("");
    const[password, setPassword] = useState("");
    const[userName, setuserName] = useState("");
    const[role, setRole] = useState("");

    const navigate = useNavigate("");

    const data = {
        email : email,
        password : password,
        user_name : userName,
        role : role
    };

    const[error, setError] = useState("");
    async function handle(e){
        e.preventDefault();
        console.log(email);
        console.log(password);

        try{
            const response = await fetch("http://localhost:8080/auth/res", {
                method : "post",
                headers : {
                    "Content-Type": "application/json"
                },
                body: JSON.stringify(data)
            })

            if (response.ok) {
                setemail("");
                setPassword("");
                setuserName("");
                setRole("");
                setError(""); 
                navigate("/login")
            }else{
                throw new Error("Something went wrong");
            }
            
        }catch(error){
            setError("Something went wrong");
            console.log(error);
        }

    }
    
    return(
        <div className="form">
             <h2>Registration</h2>
            <form onSubmit={handle}>
                <label>Email</label>
                <input type="email" name="email" value={email} onChange={(e) => setemail(e.target.value)} required></input>
                <label>password</label>
                <input type="password" name="password" value={password} onChange={(e) => setPassword(e.target.value)} required></input>
                <label>UserName</label>
                <input type="text" name="user" value={userName} onChange={(e) => setuserName(e.target.value)} required></input>
                <label>Role</label>
                <select name="role" value={role} onChange={(e) => setRole(e.target.value)}>
                    <option value="" selected disabled>Select Role</option>
                    <option value="Admin">Admin</option>
                    <option value="Customer">Customer</option>
                </select>
                <button type="submit">Register</button>
            </form>
            <br/>
            <p>
                Already have an account?{" "}
                <Link to="/login">Login</Link>
            </p>
        </div>
    )
}

export default Register