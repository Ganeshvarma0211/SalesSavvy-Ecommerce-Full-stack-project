import { useState } from "react";
import Navbar from "../components/NavBar";
import "./Checkout.css";

function Checkout() {

  const [address, setAddress] = useState("");
  const [loading, setLoading] = useState(false);

  const payAndPlaceOrder = async () => {

    if (!address.trim()) {
      alert("Please enter delivery address");
      return;
    }

    const token = localStorage.getItem("token");

    const options = {
      key: "YOUR_RAZORPAY_KEY",   
      amount: 50000,             
      currency: "INR",
      name: "My ECommerce Store",
      description: "Order Payment",

      handler: async function (response) {

        try {

          const res = await fetch(
            `http://localhost:8080/orders/place?address=${encodeURIComponent(address)}`,
            {
              method: "POST",
              headers: {
                Authorization: "Bearer " + token
              }
            }
          );

          if (!res.ok) {
            throw new Error("Order failed");
          }

          const message = await res.text();

          alert("Payment Successful\n" + message);

          window.location.href = "/products";

        } catch (error) {
          console.error(error);
          alert("Order failed after payment");
        }
      },

      prefill: {
        name: "Customer",
        email: "customer@example.com"
      },

      theme: {
        color: "#3399cc"
      }

    };

    const rzp = new window.Razorpay(options);
    rzp.open();
  };

  return (
    <>
      <Navbar />

      <div className="checkout-container">
        <div className="checkout-card">

          <h2 className="checkout-title">Checkout</h2>

          <label className="checkout-label">
            Delivery Address
          </label>

          <textarea
            className="checkout-input"
            placeholder="Enter your delivery address"
            value={address}
            onChange={(e) => setAddress(e.target.value)}
          />

          <button
            className="place-order-btn"
            onClick={payAndPlaceOrder}
            disabled={loading}
          >
            Pay & Place Order
          </button>

        </div>
      </div>
    </>
  );
}

export default Checkout;