from rest_framework.permissions import IsAuthenticated
from rest_framework.response import Response
from rest_framework.views import APIView
from rest_framework_simplejwt.views import TokenObtainPairView

from .models import Booking
from .serializers import BookingSerializer, MyTokenObtainPairSerializer


class MyTokenObtainPairView(TokenObtainPairView):
    serializer_class = MyTokenObtainPairSerializer


class BookingListView(APIView):
    """Protected endpoint: requires a valid access token."""
    permission_classes = (IsAuthenticated,)

    def get(self, request):
        bookings = Booking.objects.all()
        serializer = BookingSerializer(bookings, many=True)
        return Response({'bookings': serializer.data})


class MeView(APIView):
    """Returns the identity of the currently authenticated user."""
    permission_classes = (IsAuthenticated,)

    def get(self, request):
        return Response({
            'id': request.user.id,
            'username': request.user.username,
            'email': request.user.email,
        })
