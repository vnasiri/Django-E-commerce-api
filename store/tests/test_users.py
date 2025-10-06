import pytest
from django.contrib.auth import get_user_model


@pytest.mark.django_db
class TestAuthenticateUser:
    def test_if_user_exists_and_password_is_correct_returns_200(self, api_client):
        user = get_user_model().objects.create_user(
            username='testuser',
            email='test@example.com',
            password='testpass123'
        )
        response = api_client.post('/api/token/', {
            'email': 'test@example.com',
            'password': 'testpass123'
        })
        assert response.status_code == 200
        assert 'access' in response.data
        assert 'refresh' in response.data

    def test_invalid_token(self, api_client):
        response = api_client.get(
            '/api/products/',
            HTTP_AUTHORIZATION='Bearer invalid_token'
        )
        assert response.status_code == 401