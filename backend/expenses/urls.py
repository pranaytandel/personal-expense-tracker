from rest_framework.routers import DefaultRouter
from .views import ExpensesViewSet

router = DefaultRouter()

router.register('expenses', ExpensesViewSet)

urlpatterns = router.urls