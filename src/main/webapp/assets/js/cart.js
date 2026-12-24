// ZyberBite frontend - uses Fetch API + JSON to talk to the servlets (SRS: Fetch Api / Json)
const ctx = document.body.dataset.ctx || "";

function refreshCartCount() {
  fetch(ctx + "/cart/count")
    .then(r => r.json())
    .then(d => {
      const el = document.getElementById("cartCount");
      if (el) el.textContent = d.count;
    })
    .catch(() => {});
}

function addToCart(foodId, qty = 1) {
  const params = new URLSearchParams({ foodId, qty });
  fetch(ctx + "/cart/add", { method: "POST", body: params })
    .then(r => r.json())
    .then(d => {
      if (d.success) {
        const el = document.getElementById("cartCount");
        if (el) el.textContent = d.count;
        showToast("Added to cart!");
      }
    })
    .catch(() => showToast("Could not add to cart"));
}

function updateCartItem(opts, qty) {
  const params = new URLSearchParams(Object.assign({ qty }, opts));
  return fetch(ctx + "/cart/update", { method: "POST", body: params })
    .then(r => r.json())
    .then(() => location.reload());
}

function removeCartItem(opts) {
  const params = new URLSearchParams(opts);
  fetch(ctx + "/cart/remove", { method: "POST", body: params })
    .then(r => r.json())
    .then(() => location.reload());
}

function showToast(msg) {
  let t = document.getElementById("toast");
  if (!t) {
    t = document.createElement("div");
    t.id = "toast";
    t.style.cssText =
      "position:fixed;bottom:24px;left:50%;transform:translateX(-50%);background:#1f2430;" +
      "color:#fff;padding:12px 22px;border-radius:10px;z-index:999;font-size:.9rem;box-shadow:0 4px 14px rgba(0,0,0,.2)";
    document.body.appendChild(t);
  }
  t.textContent = msg;
  t.style.opacity = "1";
  clearTimeout(window.__toastT);
  window.__toastT = setTimeout(() => (t.style.opacity = "0"), 1800);
}

document.addEventListener("DOMContentLoaded", refreshCartCount);
