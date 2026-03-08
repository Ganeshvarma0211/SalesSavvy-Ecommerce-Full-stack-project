import Navbar from "../components/NavBar";
import ProductCard from "./productCard";
import { useState, useEffect } from "react";

function Products() {
  const [products, setProducts] = useState([]);
  const [error, setError] = useState("");
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    fetchProducts();
  }, []);

  function fetchProducts() {
    const token = localStorage.getItem("token");

    fetch("http://localhost:8080/products", {
      method: "GET",
      headers: {
        Authorization: "Bearer " + token
      },
    })
      .then((res) => {
        if (!res.ok) throw new Error("Failed to fetch products");
        return res.json();
      })
      .then((data) => {
        setProducts(data);
        setLoading(false);
      })
      .catch((err) => {
        setError(err.message);
        setLoading(false);
      });
  }

  return (
    <>
      <Navbar />
      {loading && <p style={{ textAlign: "center" }}>Loading...</p>}
      {error && <p style={{ textAlign: "center", color: "red" }}>{error}</p>}
      <div style={styles.page}>
        <div style={styles.grid}>
          {products.map((product) => (
            <ProductCard
              key={product.productId}
              product={product}
            />
          ))}
        </div>
      </div>
    </>
  );
}

const styles = {
  page: {
    width: "100%",
    minHeight: "100vh",
    display: "flex",
    justifyContent: "center",
  },

  grid: {
    display: "grid",
    gridTemplateColumns: "repeat(auto-fit, minmax(250px, 1fr))",
    gap: "24px",
    width: "100%",
    maxWidth: "1400px",
    padding: "20px",
    boxSizing: "border-box",
  },
};

export default Products;

