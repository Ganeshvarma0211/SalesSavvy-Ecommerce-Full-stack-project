import { useState, useEffect} from "react";
import Navbar from "../components/NavBar";
function WishList(){
    const [products, setProducts] = useState([]);
    useEffect(()=>{
        const token = localStorage.getItem("token");
        fetch("http://localhost:8080/wishlist/display",{
            method : "GET",
            headers : {
                "Authorization" : "Bearer " + token
            }
        })
        .then(response => {
            if(!response.ok){
                throw new Error("Login required");
            }
            return response.json();
        })
        .then(data => {
            setProducts(data)
        })
        
    },[])

    function removeFromWishlist(productId) {
  const token = localStorage.getItem("token");

  fetch(`http://localhost:8080/wishlist/delete/${productId}`, {
    method: "POST",   // change to DELETE if backend uses @DeleteMapping
    headers: {
      "Authorization": "Bearer " + token
    }
  })
    .then(response => {
      if (!response.ok) {
        throw new Error("Failed to delete");
      }
      return response.text();
    })
    .then(message => {
      alert(message);
      setProducts(prev =>
        prev.filter(item => item.productId !== productId)
      );
    })
    .catch(err => {
      console.error(err);
      alert("Error removing product");
    });
}
    return(
        <>
            <Navbar/>
            <div className="wishlist-container">
                <h1 className="wishlist-title">My Wishlist</h1>
                    {products.length === 0 ? (
                    <p className="empty-text">No items in wishlist</p>
                     ) : (
                         <div className="wishlist-grid">
                            {products.map(item => (
                                <div key={item.id} className="wishlist-card">
                                    <button className="remove-btn" onClick={() => removeFromWishlist(item.productId)}>
                                        🗑️
                                    </button>
                                    <img 
                                        src={item.imageUrl} 
                                        alt={item.name} 
                                        className="wishlist-image"
                                    />
                                    <h3>{item.name}</h3>
                                    <p className="price">₹{item.price}</p>
                                </div>
                            ))}
                        </div>
                )}
            </div>
        </>
    );
}

export default WishList;

