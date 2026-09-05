"""Run with: python manage.py shell < seed.py
Creates: admin superuser, student01 test user, and a public OIDC client
named 'flutter-web-app' with redirect_uri http://localhost:50000."""
from uuid import uuid4
from django.contrib.auth.models import User
from oidc_provider.models import Client, ResponseType

if not User.objects.filter(username='admin').exists():
    User.objects.create_superuser('admin', 'admin@example.com', 'admin1234')

if not User.objects.filter(username='student01').exists():
    User.objects.create_user('student01', email='student01@example.com', password='test1234',
                              first_name='Student', last_name='One')

client, created = Client.objects.get_or_create(
    name='flutter-web-app',
    defaults=dict(client_type='public', jwt_alg='RS256', reuse_consent=True,
                  redirect_uris=['http://localhost:50000']),
)
if not client.client_id:
    client.client_id = str(uuid4().int)[:8]
    client.redirect_uris = ['http://localhost:50000']
    client.jwt_alg = 'RS256'
    client.client_type = 'public'
    client.save()
rt, _ = ResponseType.objects.get_or_create(value='code')
client.response_types.add(rt)

print('Seed complete.')
print('admin / admin1234  (Django admin superuser)')
print('student01 / test1234  (OIDC end user)')
print('client_id:', client.client_id)
