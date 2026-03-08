import { useNavigate } from "react-router-dom";
import WishList from "../customers/wishlist";
import { Link } from "react-router-dom"; 

function Navbar() {
    const navigate = useNavigate();

    function handleLogout() {
        localStorage.removeItem("token");
        navigate("/login");
    }

    return (
        <nav className="navbar">
            <span>
                <img
                    src="/src/assets/logo.png"
                    alt="SalesSavvy Logo"
                    className="navbar-logo"
                    onClick={() => navigate("/products")}
            /></span>
            <Link to="/wishlist" className="wishlist-link">
                ❤️ Wishlist
            </Link>
            <Link to="/cart" className="cart-link">
                🛒 Cart
            </Link>
            <button className="logout-btn" onClick={handleLogout}>Logout</button>
        </nav>
    );
}

export default Navbar;
