/* campus_book 前端交互：调用后端 API */
function tip(msg, ok) {
  alert((ok ? '✓ ' : '✗ ') + msg);
}

async function post(url, data, onOk) {
  const body = new URLSearchParams(data || {});
  const res = await fetch(url, { method: 'POST', body });
  let r;
  try { r = await res.json(); } catch (e) { tip('服务器返回异常', false); return; }
  tip(r.msg || (r.ok ? '操作成功' : '操作失败'), r.ok);
  if (r.ok && onOk) onOk();
}

function placeOrder(listingId) {
  if (!confirm('确认购买该挂单？将调用存储过程 sp_place_order（锁定挂单并生成订单）')) return;
  post('/api/order', { listing_id: listingId }, () => location.reload());
}

function favorite(listingId) {
  post('/api/favorite', { listing_id: listingId }, () => location.reload());
}

function addWant(event, bookId) {
  event.preventDefault();
  const f = event.target;
  post('/api/want', { book_id: bookId, max_price: f.max_price.value }, () => f.reset());
}

function setStatus(orderId, status) {
  if (!confirm('确认将订单状态改为 ' + status + '？')) return;
  post('/api/order/' + orderId + '/status', { status: status }, () => location.reload());
}

function addReview(event, orderId, revieweeId) {
  event.preventDefault();
  const f = event.target;
  post('/api/review', {
    order_id: orderId, reviewee_id: revieweeId,
    rating: f.rating.value, content: f.content.value
  }, () => location.reload());
}

function audit(listingId, result) {
  post('/api/audit/' + listingId, { result: result }, () => location.reload());
}
