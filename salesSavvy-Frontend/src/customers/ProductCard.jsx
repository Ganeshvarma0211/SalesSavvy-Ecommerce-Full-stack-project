import "./ProductCard.css";
const ProductCard = ({ product }) => {

  function addToWishlist(productId) {
    const token = localStorage.getItem("token");
    console.log("TOKEN =", token);
    fetch(`http://localhost:8080/wishlist/add/${productId}`, {
      method: "POST",
      headers: {
        "Authorization": "Bearer " + token
      }
    })
      .then(response => {
        if (!response.ok) {
          throw new Error("Login required");
        }
        return response.text();
      })
      .then(message => {
        alert(message);
      })
      .catch(error => {
        alert("Please login to add to wishlist");
        console.error(error);
      });
  }
  function addToCart(productId) {
  const token = localStorage.getItem("token");

  fetch(`http://localhost:8080/cart/add/${productId}`, {
    method: "POST",
    headers: {
      Authorization: "Bearer " + token
    }
  })
    .then(res => res.text())
    .then(msg => alert(msg));
}
  return (
    <div className="product-card">
      <div className="image-wrapper">
        <img
          src={product.imageUrl}
          alt={product.name}
          className="product-image"
          onError={(e) => {
            e.target.src = "https://via.placeholder.com/300";
          }}
        />

        <button
          className="wishlist-btn"
          onClick={() => addToWishlist(product.productId)}
        >
          ❤️
        </button>
      </div>

      <div className="product-body">
        <h3 className="product-title">{product.name}</h3>

        <p className="product-price">₹{product.price}</p>

        <p
          className={`product-stock ${product.stock > 0 ? "in-stock" : "out-stock"
            }`}
        >
          {product.stock > 0
            ? `In Stock (${product.stock})`
            : "Out of Stock"}
        </p>
      </div>
      <button className="cart-btn" onClick={() => addToCart(product.productId)}>
      🛒 Add to Cart
      </button>
    </div>

  );
};

export default ProductCard