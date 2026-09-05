def userinfo(claims, user):
    """Fill the standard OIDC claims returned by /userinfo/ for a given user."""
    claims['name'] = user.get_full_name() or user.username
    claims['given_name'] = user.first_name
    claims['family_name'] = user.last_name
    claims['email'] = user.email
    claims['preferred_username'] = user.username
    return claims
