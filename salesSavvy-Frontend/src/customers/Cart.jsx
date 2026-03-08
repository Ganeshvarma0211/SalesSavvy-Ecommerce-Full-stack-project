import Navbar from "../components/NavBar";
import { useEffect, useState } from "react";
import "./Cart.css";
import { useNavigate } from "react-router-dom";

function Cart() {
  const [products, setProducts] = useState([]);

  const navigate = useNavigate();

  useEffect(() => {
    const token = localStorage.getItem("token");

    fetch("http://localhost:8080/cart/display", {
      headers: { Authorization: "Bearer " + token }
    })
      .then(res => res.json())
      .then(setProducts);
  }, []);

  function increase(productId) {
    const token = localStorage.getItem("token");
    fetch(`http://localhost:8080/cart/increase/${productId}`, {
      method: "POST",
      headers: {
        "Authorization": "Bearer " + token
      }
    }).then(response => {
      if (!response.ok) {
        throw new Error("Failed to increase");
      }
      return response.text();
    })
      .then(() => {
        reload()
      })
      .catch(err => {
        console.error(err);
      })
  }

  function decrease(productId) {
    const token = localStorage.getItem("token");
    fetch(`http://localhost:8080/cart/decrease/${productId}`, {
      method: "POST",
      headers: {
        "Authorization": "Bearer " + token
      }
    })
      .then(response => {
        if (!response.ok) {
          throw new Error("Failed to decrease");
        }
        return response.text();
      })
      .then(() => {
        reload()
      })
      .catch(err => {
        console.error(err);
      })
  }

  function reload() {
    const token = localStorage.getItem("token");
    fetch("http://localhost:8080/cart/display", {
      method: "GET",
      headers: {
        "Authorization": "Bearer " + token
      }
    })
      .then(res => res.json())
      .then(data => setProducts(data))
  }

  const total = products.reduce(
    (sum, p) => sum + p.price * p.quantity,
    0
  );

  function remove(productId) {
    const token = localStorage.getItem("token");
    fetch(`http://localhost:8080/cart/remove/${productId}`, {
      method: "POST",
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
        setProducts(prev =>
          prev.filter(item => item.productId !== productId)
        );
      })
      .catch(err => {
        console.error(err);
      })
  }

  return (
    <>
      <Navbar />

      <div className="cart-container">
        <h2 className="cart-title">🛒 My Cart</h2>

        {products.length === 0 ? (
          <p className="empty">Cart is empty</p>
        ) : (
          <>
            {products.map(item => (
              <div className="cart-row" key={item.productId}>
                <img src={item.imageUrl} className="cart-img" />

                <div className="cart-name">{item.name}</div>

                <div className="cart-price">₹{item.price}</div>

                <div className="qty-box">
                  <button onClick={() => decrease(item.productId)}>-</button>
                  <span>{item.quantity}</span>
                  <button onClick={() => increase(item.productId)}>+</button>
                </div>

                <div className="subtotal">
                  ₹{item.price * item.quantity}
                </div>

                <button className="delete" onClick={() => remove(item.productId)}>🗑️</button>
              </div>
            ))}

            <div className="cart-footer">
              <div className="cart-total">
                Total: ₹{total.toFixed(2)}
              </div>

              <button className="checkout-btn" onClick={() => navigate("/checkout")}>
                Proceed to Checkout →
              </button>
            </div>
          </>
        )}
      </div>
    </>
  );
}

export default Cart;