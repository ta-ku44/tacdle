import { test, expect } from "vitest";
import app from "../src/index";

test("Get /", async () => {
  const res = await app.request("/");
  expect(res.status).toBe(200);
  expect(await res.text()).toBe("Hello Hono!");
});
