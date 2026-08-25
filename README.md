# openbb-api-server

Self-hosted OpenBB Open Data Platform (ODP) REST API — deployed as a Docker
web service, feeding the "Research" tab in [dhan-dashboard](https://github.com/vignesh4200/dhan-dashboard).

This is **not** a hosted service OpenBB runs for you. This repo just wraps
their official Docker approach (see `Dockerfile`) so it can be deployed to a
free-tier PaaS like Render or Railway.

## Deploy to Render (free tier)

1. Go to https://render.com and sign in (GitHub login is fine).
2. New → Web Service → connect this repo (`vignesh4200/openbb-api-server`).
3. Environment: **Docker** (Render auto-detects the `Dockerfile`).
4. Instance type: Free.
5. Render sets a `PORT` env var automatically — the Dockerfile already reads it.
6. Deploy. First build can take several minutes (installing `openbb` pulls in
   pandas/numpy/etc.). Once live, note the service URL, e.g.
   `https://openbb-api-server.onrender.com`.
7. Sanity check it's alive by visiting `/docs` on that URL — you should see
   the FastAPI Swagger UI with all the OpenBB routes.

Free-tier note: Render's free web services spin down after ~15 minutes of
inactivity and take 30-60s to cold-start on the next request. That's fine for
a personal dashboard, just expect the first Research tab load after a while
to be slow.

## Wire it into dhan-dashboard

In the dhan-dashboard Vercel project's Environment Variables, set:

- `OPENBB_API_URL` = the Render service URL from step 6 above
- `OPENBB_API_KEY` = leave blank (this deployment has no auth in front of it —
  see security note below)

Redeploy dhan-dashboard, then open its Research tab.

## Security note

This deployment has no authentication in front of it — anyone with the URL
can query it. It only serves market data (no credentials, no personal data),
so the risk is low, but don't point it at anything sensitive. If you want to
lock it down later, front it with a simple API-key check and set
`OPENBB_API_KEY` to match on both ends.
