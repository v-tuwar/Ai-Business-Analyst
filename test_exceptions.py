from app.utils.exceptions import NotFoundException

try:
    raise NotFoundException("Customer not found")
except Exception as e:
    print(type(e).__name__)
    print(e)