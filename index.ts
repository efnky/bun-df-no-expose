const port = Number(process.env.PORT ?? 3000);

const server = Bun.serve({
  port,
  fetch(_req) {
    return new Response(`bun-df-no-expose up on :${server.port}\n`);
  },
});

console.log(`Listening on :${server.port}`);
