import { BrowserRouter as Router, Routes, Route } from "react-router-dom";
import Login from "./login"
import Register from "./Register"
import ProtectedRoute from "./components/ProtectedRoute";
import Products from "./customers/Products";
import WishList from "./customers/wishlist";
import Cart from "./customers/Cart";
import Checkout from "./customers/Checkout";

function App(){
  return(
    <Router>
      <Routes>
        <Route path="/login" element={<Login />} />
        <Route path="/register" element={<Register />} />
        <Route element={<ProtectedRoute />}>
            <Route path="/products" element={<Products />} />
            <Route path="/wishlist" element={<WishList/>}/>
            <Route path="/cart" element={<Cart/>}/>
            <Route path="/checkout" element={<Checkout />} />
        </Route>
        <Route path="/" element={<Login />} />
      </Routes>
    </Router>
  )
}

export default App