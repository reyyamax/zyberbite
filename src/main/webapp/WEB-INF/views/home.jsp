<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="ZyberBite - Order Delicious Food Online" scope="request"/>
<jsp:include page="header.jsp"/>
<c:set var="ctx" value="${pageContext.request.contextPath}" />
<link rel="stylesheet" href="${ctx}/assets/css/home.css">

<!-- ==================== HERO ==================== -->
<section class="zb-hero py-5">
    <div class="container">
        <div class="row align-items-center g-4 g-lg-5">
            <div class="col-lg-6 text-center text-lg-start order-2 order-lg-1">
                <span class="zb-badge mb-3"><span class="pp"></span> Open now · Avg. delivery 30 min</span>
                <h1 class="zb-title mb-3">Good food,<br><span class="g">delivered with love.</span></h1>
                <p class="zb-lead mb-4 mx-auto mx-lg-0" style="max-width:480px">
                    Handcrafted pizzas, juicy burgers, authentic rice &amp; curry and irresistible desserts —
                    freshly made and rushed hot to your doorstep.</p>

                <form class="zb-search mx-auto mx-lg-0" method="get" action="${ctx}/home#menu" style="max-width:500px">
                    <input type="text" name="q" value="${keyword}" placeholder="What are you craving today?">
                    <button type="submit">Search</button>
                </form>
                <div class="zb-quick d-flex flex-wrap gap-2 mt-3 justify-content-center justify-content-lg-start">
                    <a href="${ctx}/home?q=pizza#menu">🍕 Pizza</a>
                    <a href="${ctx}/home?q=burger#menu">🍔 Burger</a>
                    <a href="${ctx}/home?q=coffee#menu">☕ Coffee</a>
                    <a href="${ctx}/home?q=cake#menu">🍰 Dessert</a>
                </div>

                <div class="row row-cols-4 g-2 mt-3 text-center text-lg-start" style="max-width:460px;margin-inline:auto">
                    <div class="col zb-stat"><div class="n">50<span>+</span></div><div class="l">Dishes</div></div>
                    <div class="col zb-stat"><div class="n">30<span>m</span></div><div class="l">Delivery</div></div>
                    <div class="col zb-stat"><div class="n">4.8<span>★</span></div><div class="l">Rating</div></div>
                    <div class="col zb-stat"><div class="n">10k<span>+</span></div><div class="l">Orders</div></div>
                </div>
            </div>

            <div class="col-lg-6 order-1 order-lg-2">
                <div class="position-relative mx-auto" style="max-width:440px">
                    <div class="zb-hero-img" id="hv">
                        <div class="sl on" style="background-image:url('${ctx}/assets/uploads/pizza.jpg')"></div>
                        <div class="sl" style="background-image:url('${ctx}/assets/uploads/burger.jpg')"></div>
                        <div class="sl" style="background-image:url('${ctx}/assets/uploads/ricecurry.jpg')"></div>
                        <div class="sl" style="background-image:url('${ctx}/assets/uploads/cake.jpg')"></div>
                        <div class="dots" id="hvDots">
                            <span class="on" onclick="hvGo(0)"></span><span onclick="hvGo(1)"></span>
                            <span onclick="hvGo(2)"></span><span onclick="hvGo(3)"></span>
                        </div>
                    </div>
                    <div class="zb-chip d-none d-sm-flex" style="top:20px;left:-14px"><span class="e">🔥</span><div>Hot &amp; Fresh<small>cooked to order</small></div></div>
                    <div class="zb-chip d-none d-sm-flex" style="bottom:50px;right:-14px"><span class="e">🚚</span><div>Free Delivery<small>over Rs. 2000</small></div></div>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- ==================== MARQUEE ==================== -->
<div class="zb-marquee">
    <div class="t">
        <span>🍕 Wood-fired Pizza</span><span class="o">•</span><span>🍔 Gourmet Burgers</span><span class="o">•</span>
        <span>🍚 Rice &amp; Curry</span><span class="o">•</span><span>☕ Fresh Brews</span><span class="o">•</span>
        <span>🍰 Sweet Desserts</span><span class="o">•</span><span>🚚 Free Delivery</span><span class="o">•</span>
        <span>🍕 Wood-fired Pizza</span><span class="o">•</span><span>🍔 Gourmet Burgers</span><span class="o">•</span>
        <span>🍚 Rice &amp; Curry</span><span class="o">•</span><span>☕ Fresh Brews</span><span class="o">•</span>
        <span>🍰 Sweet Desserts</span><span class="o">•</span><span>🚚 Free Delivery</span><span class="o">•</span>
    </div>
</div>

<!-- ==================== CATEGORIES ==================== -->
<section class="py-5 rv">
    <div class="container">
        <div class="d-flex justify-content-between align-items-end flex-wrap gap-2 mb-4">
            <div><div class="zb-kicker">Browse by craving</div><h2 class="zb-h2 mb-0">Shop by Category</h2></div>
            <a class="zb-more" href="${ctx}/home#menu">View full menu →</a>
        </div>
        <div class="row row-cols-2 row-cols-md-3 row-cols-lg-5 g-3">
            <div class="col"><a class="zb-cat" href="${ctx}/home?q=pizza#menu"><div class="iw"><img src="${ctx}/assets/uploads/cat_pizza.jpg" loading="lazy" onerror="this.src='${ctx}/assets/uploads/pizza.jpg'"></div><b>Pizza</b><br><small>Cheesy &amp; hot</small></a></div>
            <div class="col"><a class="zb-cat" href="${ctx}/home?q=burger#menu"><div class="iw"><img src="${ctx}/assets/uploads/cat_burger.jpg" loading="lazy" onerror="this.src='${ctx}/assets/uploads/burger.jpg'"></div><b>Burgers</b><br><small>Juicy bites</small></a></div>
            <div class="col"><a class="zb-cat" href="${ctx}/home?q=rice#menu"><div class="iw"><img src="${ctx}/assets/uploads/cat_rice.jpg" loading="lazy" onerror="this.src='${ctx}/assets/uploads/ricecurry.jpg'"></div><b>Rice &amp; Curry</b><br><small>Local flavours</small></a></div>
            <div class="col"><a class="zb-cat" href="${ctx}/home?q=coffee#menu"><div class="iw"><img src="${ctx}/assets/uploads/cat_drinks.jpg" loading="lazy" onerror="this.src='${ctx}/assets/uploads/coffee.jpg'"></div><b>Drinks</b><br><small>Stay refreshed</small></a></div>
            <div class="col"><a class="zb-cat" href="${ctx}/home?q=cake#menu"><div class="iw"><img src="${ctx}/assets/uploads/cat_dessert.jpg" loading="lazy" onerror="this.src='${ctx}/assets/uploads/cake.jpg'"></div><b>Desserts</b><br><small>Sweet treats</small></a></div>
        </div>
    </div>
</section>

<!-- ==================== MENU ==================== -->
<section class="pb-5 rv" id="menu">
    <div class="container">
        <div class="d-flex justify-content-between align-items-end flex-wrap gap-2 mb-3">
            <div><div class="zb-kicker">Freshly made</div><h2 class="zb-h2 mb-0">Our Menu</h2></div>
            <c:if test="${not empty keyword}"><a class="zb-more" href="${ctx}/home#menu">Clear search ✕</a></c:if>
        </div>

        <div class="zb-filter mb-3">
            <form method="get" action="${ctx}/home#menu" class="row g-2 align-items-center">
                <div class="col-12 col-md"><input type="text" name="q" value="${keyword}" class="form-control" placeholder="🔍 Search dishes..."></div>
                <div class="col-6 col-md-auto">
                    <select name="category" class="form-select">
                        <option value="">All categories</option>
                        <c:forEach var="cat" items="${categories}">
                            <option value="${cat.id}" ${selectedCategory == cat.id.toString() ? 'selected' : ''}>${cat.name}</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="col-3 col-md-auto"><input type="number" name="min" value="${min}" class="form-control" placeholder="Min" step="0.01"></div>
                <div class="col-3 col-md-auto"><input type="number" name="max" value="${max}" class="form-control" placeholder="Max" step="0.01"></div>
                <div class="col-6 col-md-auto">
                    <select name="sort" class="form-select">
                        <option value="">Sort</option>
                        <option value="price_asc"  ${sort == 'price_asc'  ? 'selected' : ''}>Price ↑</option>
                        <option value="price_desc" ${sort == 'price_desc' ? 'selected' : ''}>Price ↓</option>
                    </select>
                </div>
                <div class="col-6 col-md-auto d-grid"><button type="submit" class="btn zb-go px-4">Apply</button></div>
            </form>
        </div>

        <div class="d-flex flex-wrap gap-2 mb-4">
            <a href="${ctx}/home#menu" class="zb-chip-link ${empty selectedCategory ? 'on' : ''}">🍴 All</a>
            <c:forEach var="cat" items="${categories}">
                <a href="${ctx}/home?category=${cat.id}#menu" class="zb-chip-link ${selectedCategory == cat.id.toString() ? 'on' : ''}">${cat.name}</a>
            </c:forEach>
        </div>

        <c:choose>
            <c:when test="${empty items}">
                <div class="text-center py-5">
                    <div style="font-size:3rem">🍽️</div>
                    <h3>No items found</h3>
                    <p class="text-muted">Try a different search or browse all categories.</p>
                    <a href="${ctx}/home#menu" class="btn zb-go px-4">Show all</a>
                </div>
            </c:when>
            <c:otherwise>
                <div class="row row-cols-2 row-cols-md-3 row-cols-xl-4 g-3 g-md-4">
                    <c:forEach var="f" items="${items}">
                        <div class="col">
                            <div class="zb-card">
                                <div class="zb-imw">
                                    <a href="${ctx}/item?id=${f.id}">
                                        <img src="${ctx}/${f.imagePath}" alt="${f.name}" loading="lazy"
                                             onerror="if(!this.dataset.f){this.dataset.f=1;this.src='${ctx}/assets/uploads/sample.jpg';}">
                                    </a>
                                    <c:if test="${not empty f.categoryName}"><span class="zb-tag">${f.categoryName}</span></c:if>
                                    <button class="zb-fav" onclick="this.textContent=this.textContent.trim()=='🤍'?'❤️':'🤍'">🤍</button>
                                </div>
                                <div class="zb-cb">
                                    <h3>${f.name}</h3>
                                    <div class="zb-rt">★★★★<span class="gr">★</span> <span class="text-muted">(4.0)</span></div>
                                    <p class="zb-ds">${f.description}</p>
                                    <div class="d-flex align-items-center justify-content-between gap-2">
                                        <div class="zb-price">Rs. ${f.price}</div>
                                        <button class="zb-add" onclick="addToCart(${f.id})">+ Add</button>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:otherwise>
        </c:choose>

        <c:if test="${totalPages > 1}">
            <div class="zb-pager d-flex gap-2 justify-content-center mt-4">
                <c:if test="${page > 1}"><a href="${ctx}/home?q=${keyword}&category=${selectedCategory}&min=${min}&max=${max}&sort=${sort}&page=${page-1}#menu">‹</a></c:if>
                <c:forEach begin="1" end="${totalPages}" var="p">
                    <c:choose>
                        <c:when test="${p == page}"><span class="on">${p}</span></c:when>
                        <c:otherwise><a href="${ctx}/home?q=${keyword}&category=${selectedCategory}&min=${min}&max=${max}&sort=${sort}&page=${p}#menu">${p}</a></c:otherwise>
                    </c:choose>
                </c:forEach>
                <c:if test="${page < totalPages}"><a href="${ctx}/home?q=${keyword}&category=${selectedCategory}&min=${min}&max=${max}&sort=${sort}&page=${page+1}#menu">›</a></c:if>
            </div>
        </c:if>
    </div>
</section>

<!-- ==================== ABOUT / CHEF ==================== -->
<section class="py-5 rv">
    <div class="container">
        <div class="row align-items-center g-4 g-lg-5">
            <div class="col-lg-5">
                <div class="zb-about-img">
                    <img src="${ctx}/assets/uploads/chef.jpg" alt="Our chef" loading="lazy">
                    <div class="float"><span class="e">👨‍🍳</span><div><b>Made fresh</b><br><small class="text-muted">by expert chefs</small></div></div>
                </div>
            </div>
            <div class="col-lg-7">
                <div class="zb-kicker">Why ZyberBite</div>
                <h2 class="zb-h2 mb-2">Crafted with passion, served with speed</h2>
                <p class="text-muted mb-4">Every dish is prepared to order using fresh ingredients, then delivered fast so it reaches you hot and full of flavour.</p>
                <div class="row g-3">
                    <div class="col-12 col-sm-6"><div class="zb-feat d-flex gap-3"><div class="e">🥗</div><div><h4>Fresh Ingredients</h4><p>Locally sourced, never frozen.</p></div></div></div>
                    <div class="col-12 col-sm-6"><div class="zb-feat d-flex gap-3"><div class="e">⚡</div><div><h4>Lightning Fast</h4><p>Average delivery in 30 minutes.</p></div></div></div>
                    <div class="col-12 col-sm-6"><div class="zb-feat d-flex gap-3"><div class="e">💳</div><div><h4>Easy Payments</h4><p>Card or cash on delivery.</p></div></div></div>
                    <div class="col-12 col-sm-6"><div class="zb-feat d-flex gap-3"><div class="e">📍</div><div><h4>Live Tracking</h4><p>Follow your order in real time.</p></div></div></div>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- ==================== HOW IT WORKS ==================== -->
<section class="zb-soft py-5 rv">
    <div class="container">
        <div class="zb-kicker">Simple &amp; fast</div>
        <h2 class="zb-h2 mb-4">How It Works</h2>
        <div class="row row-cols-1 row-cols-sm-2 row-cols-lg-4 g-3">
            <div class="col"><div class="zb-step"><span class="nm">1</span><div class="e">🔎</div><h4>Browse</h4><p>Pick your favourite dishes.</p></div></div>
            <div class="col"><div class="zb-step"><span class="nm">2</span><div class="e">🛒</div><h4>Add to Cart</h4><p>Choose quantity and build your order.</p></div></div>
            <div class="col"><div class="zb-step"><span class="nm">3</span><div class="e">💳</div><h4>Checkout</h4><p>Pay by card or cash on delivery.</p></div></div>
            <div class="col"><div class="zb-step"><span class="nm">4</span><div class="e">🚀</div><h4>Enjoy</h4><p>Track it live to your door.</p></div></div>
        </div>
    </div>
</section>

<!-- ==================== REVIEWS ==================== -->
<section class="py-5 rv">
    <div class="container">
        <div class="zb-kicker">Loved by foodies</div>
        <h2 class="zb-h2 mb-4">What Our Customers Say</h2>
        <div class="row row-cols-1 row-cols-md-3 g-3">
            <div class="col"><div class="zb-review"><div class="q">&rdquo;</div><div class="stars">★★★★★</div><p>The pizza arrived piping hot and delivery was super fast. My new go-to!</p><div class="d-flex align-items-center gap-2"><div class="zb-av">A</div><div><b>Amara P.</b><br><small class="text-muted">Verified customer</small></div></div></div></div>
            <div class="col"><div class="zb-review"><div class="q">&rdquo;</div><div class="stars">★★★★★</div><p>Loved the rice &amp; curry — tastes just like home. Easy ordering and great prices.</p><div class="d-flex align-items-center gap-2"><div class="zb-av">K</div><div><b>Kasun R.</b><br><small class="text-muted">Verified customer</small></div></div></div></div>
            <div class="col"><div class="zb-review"><div class="q">&rdquo;</div><div class="stars">★★★★☆</div><p>Smooth checkout and the live tracking is a brilliant touch. Will order again.</p><div class="d-flex align-items-center gap-2"><div class="zb-av">N</div><div><b>Nimali S.</b><br><small class="text-muted">Verified customer</small></div></div></div></div>
        </div>
    </div>
</section>

<!-- ==================== CTA ==================== -->
<section class="pb-5 rv">
    <div class="container">
        <div class="zb-cta d-flex flex-wrap justify-content-between align-items-center gap-4">
            <div><h2>Get 20% off your first order! 🎉</h2>
                <p class="mb-0 opacity-75" style="max-width:460px">New to ZyberBite? Sign up today and enjoy a tasty welcome discount on your first delivery.</p></div>
            <div class="code"><div class="c">ZYBER20</div><div class="small opacity-75">Use at checkout</div></div>
        </div>
    </div>
</section>

<script>
    (function(){
        var els=document.querySelectorAll('.rv');
        if(!('IntersectionObserver' in window)){els.forEach(e=>e.classList.add('show'));return;}
        var io=new IntersectionObserver(function(en){en.forEach(function(e){if(e.isIntersecting){e.target.classList.add('show');io.unobserve(e.target);}});},{threshold:.08});
        els.forEach(function(e){io.observe(e);});
    })();
    var hi=0,ht,hs=document.querySelectorAll('#hv .sl'),hd=document.querySelectorAll('#hvDots span');
    function hvShow(i){hi=(i+hs.length)%hs.length;hs.forEach((s,n)=>s.classList.toggle('on',n===hi));hd.forEach((d,n)=>d.classList.toggle('on',n===hi));}
    function hvGo(i){hvShow(i);hvRestart();}
    function hvRestart(){clearInterval(ht);ht=setInterval(()=>hvShow(hi+1),3500);}
    if(hs.length){hvRestart();}
</script>

<jsp:include page="footer.jsp"/>
