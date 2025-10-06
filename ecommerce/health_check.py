from rest_framework.decorators import api_view
from rest_framework.response import Response
from django.db import connections
from django.db.utils import OperationalError, Error
from redis import Redis
from django.conf import settings

@api_view(['GET'])
def health_check(request):
    checks = {
        'database': True,
        'redis': True
    }
    
    # Check database
    try:
        connections['default'].cursor()
    except OperationalError:
        checks['database'] = False
    
    # Check Redis
    try:
        redis_client = Redis.from_url(settings.REDIS_URL)
        redis_client.ping()
    except Error:
        checks['redis'] = False
    
    status = 200 if all(checks.values()) else 503
    return Response(checks, status=status)