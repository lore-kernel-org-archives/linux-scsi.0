Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795907136;
	b=SZVsLXMePh9veATvAp5ygKuiPfRp/np5/kqF/jc/qOtuPK3bUl9OpWntjv3Zs4Zsz2Dg
	 9cVA0OWR2eJajfVoS8JTqMKkW1SCpXNwZr5GJZ1KDj5ovsBcjffyBODtVdNQvtM3nYVg+
	 5VTqBq5q+XXJQVBs4fFuY+IykM8JVlOVex3wOKdvae26LhEJFJlTBkeZM62TTtJ1CH/2J
	 hLJdEwls5qR+pGbBC8CZyRL+vkyEWFACJf5YVkWKytGc30so7ULbkQdJ6GmE+lXGzDJ8h
	 a/+FFfybI1HJeCH//kUAWBJrnOE/w5tuuKwR75Ck1l7SL5X0C19Bve/pARslKQu8/0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795907136;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ehcibkr1T2DVFVLrDOT6ecPlPBqwfyakkyfQkviuu+E=;
	b=YrAxOwIXKqBJd5xYAIu8im0Ha6zFBuP0rFCnK+sfmqCd7wudo3zpq7qnK5IKYdaMCmdP
	 ep8TYYCxJOgRxMV+gjOudyOOCaL/b2cuTXyjeE85o+GirMOc/aA73i59mmbc++bo/JPjA
	 Ahhbirwc2D2tg63660E+9HehlKj9PFfw04cZLtV+XWR2Ey5nIGNX1zEhyRR5YWk1V3QJf
	 6EJe32wIGvjxgGERfdG2gSzPDRj4wNXEOKuXbOGszQEVOCM4dGu39/+ZISztoxBLrISCi
	 wCn/o7z8BXpfLb1WWuz5QDYwgg2er1rtsKKZHCKLLb9iLvcggyzYqRAaycZqn/eBBfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jC/u+6er";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AE30606A31C;
	Sat, 28 Nov 2026 23:05:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jC/u+6er
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795907136;
	b=l4J8bRCQZrWA+qz14cb2TUCMthzqp0UB/Fjb+robu1tx8MSnTyZ4YIhrKJvUUe6dofMc
	 LBSpHdnm4jOExVsY/jZaNf+edgujFzNT9kUGF19D0PSXBUKxiDs8mpntxIm/j5E6sjh/f
	 0oYxkX4e1ovFZv2Dce4LUaSUg9wekZu2ha87xgp/AM3n6gWoNL5fwa2wYQMgIuqKWq9hU
	 2XvqlI6i2aspPgdoQmsrkX2H2NSZwlfa0Ca6PKjmwpNHBGNuQweQyJWBlbj+9Sck62EkT
	 +R9BY7I6gfaJ5p58y1jN2bvYobiABWNjYnnKdbVpVEe+ChCErZoTJIyJOBwYIFimLdQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795907136;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ehcibkr1T2DVFVLrDOT6ecPlPBqwfyakkyfQkviuu+E=;
	b=ovvX6e8QJkcsCXkoh0wTY7Y4VUyOyUSLtwkSrabu9/oh7EzWvdzXBhq6R9aJfWDH3HRC
	 5QW0zS56EB1McZmtvjIffP49oD9/uQ4ekED+9AUuDd5VwUzWfCAPpGJ/e2iGTBEvNte5R
	 K5TeSynqRtz2OIZqJ6vpafGExgE44FxEnAbSPsLQGT2UVGhTe0+VFXzW65nZWhJ0QkDpw
	 nOJuBYdR/1mYFsh1IOZMDWWDsmhSGFz6+NXsnYfAbgURDAW4toUMTOlQivYfkVfDPhe43
	 o1aLu4yq7UmyP0LjkjgTPiLmlaVyMYVVjUlICtt4BKaAH/0f+X7pcpbOUTN/V8DtUYw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 869741F000C1;
	Sat, 28 Nov 2026 23:05:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795907136;
	bh=ehcibkr1T2DVFVLrDOT6ecPlPBqwfyakkyfQkviuu+E=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=jC/u+6erf1ZKit7hFCx+yMp+r7tJEEAvLKjebY1e8dOKyB+1dJ3ddzMTybIVUf0lQ
	 fU49wdLYN8taEe9KXxoISnQjVFHbDIfFy1dLIzG9E5P9n7x9GvrRbLbcxK7vUmRZxr
	 1Q2PUxb+5w0jEhmMKcOmmZZWIvKggpcq+/ikLAR3pZ7RpHuO3m/Ij/gb1z9Qc9foC/
	 WzwV02vQNyPu88ZefGBBkFW4XvgEvAwEVActOTIo1JOYIBVCKEu8FLqJXIQEK2yZbC
	 JsX6HFJlfy41kwkzppz7CyNxXGKnckDas2zW1J+hymNHOm6r6aIAXASO19zxZR+gf4
	 Az1xBQzmUp6HA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DB6414E2A2;
	Sat, 28 Nov 2026 23:05:34 +0000 (UTC)
From: TAKANO Mitsuhiro via B4 Relay <devnull+takano32.gmail.com@kernel.org>
Date: Sat, 28 Nov 2026 23:05:34 +0000
Subject: [PATCH] scsi: wd719x: avoid dereferencing list head in
 wd719x_interrupt()
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261128-b4-scsi-wd719x-list-head-v1-1-6ff35c5e74ce@gmail.com>
X-B4-Tracking: v=1; b=H4sIAD1eC2sC/yXMTQ6CMBBA4auQWTMJrcjfVYiLtjPKGAKkA0pCu
 LtVl9/ivQOUo7BClx0Q+SUq85Rg8gzC4KYHo1Ay2MJWxtgGfYkaVPBNtWl3HEVXHNgRtr5wRLU
 rr9UFUr5Evsv+W/e3v3XzTw7r9wfn+QFnZsBLfAAAAA==
X-Change-ID: 20261128-b4-scsi-wd719x-list-head-9b0add7a4563
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, 
 TAKANO Mitsuhiro <takano32@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795907133; l=1857;
 i=takano32@gmail.com; s=20261128; h=from:subject:message-id;
 bh=Piz82NwIi82FwYZIUV8NT4tix/RqUYrqH2hl0ourqi4=;
 b=4IrzDisQplDHiQTyFmS5zr6h7B46iDi+czpdC/uqT5CIbufE5fbBOtSGt4gIYhd0KuNDJDeLB
 VuwZgysOuaXBrN8DiVfrg5KvwIxvWL1rzd70t6G+sjbPgYy4BMbtAbf
X-Developer-Key: i=takano32@gmail.com; a=ed25519;
 pk=TRagOzwhUH617+mf3t6zOBDec87yxkHafrF76srBcI8=
X-Endpoint-Received: by B4 Relay for takano32@gmail.com/20261128 with
 auth_id=1682
X-Original-From: TAKANO Mitsuhiro <takano32@gmail.com>
Reply-To: takano32@gmail.com
Content-Transfer-Encoding: 7bit

From: TAKANO Mitsuhiro <takano32@gmail.com>

In wd719x_interrupt(), if SCB_out does not match any entry in
wd->active_scbs, the list_for_each_entry() loop terminates with scb
pointing to the list head rather than a valid struct wd719x_scb. The
subsequent check 'if (SCB_out == scb->phys)' then dereferences an
invalid type-confused pointer.

Use !list_entry_is_head() to verify that a matching SCB was found before
calling wd719x_interrupt_SCB().

Fixes: 48a310300663 ("wd719x: Introduce Western Digital WD7193/7197/7296 PCI SCSI card driver")
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
---
Verification: compile-tested on x86_64 with CONFIG_SCSI_WD719X=m
(make W=1 drivers/scsi/wd719x.o; 0 warnings) and checked with
scripts/checkpatch.pl --strict. Checked against linux-next (next-20261127)
and lore.kernel.org for duplicates. Not runtime-tested on WD719x hardware.

The change and the changelog text were produced with an AI coding
assistant (Gemini) working from the tree; I reviewed the diff and the
reasoning, and I am responsible for the submission.
---
 drivers/scsi/wd719x.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/scsi/wd719x.c b/drivers/scsi/wd719x.c
index 85cf6c9d2..2f9a390d0 100644
--- a/drivers/scsi/wd719x.c
+++ b/drivers/scsi/wd719x.c
@@ -689,7 +689,7 @@ static irqreturn_t wd719x_interrupt(int irq, void *dev_id)
 			list_for_each_entry(scb, &wd->active_scbs, list)
 				if (SCB_out == scb->phys)
 					break;
-			if (SCB_out == scb->phys)
+			if (!list_entry_is_head(scb, &wd->active_scbs, list))
 				wd719x_interrupt_SCB(wd, regs, scb);
 			else
 				dev_err(&wd->pdev->dev, "card returned invalid SCB pointer\n");

---
base-commit: f93eb7cfc4bfa5d46340f360873726e3e77f2365
change-id: 20261128-b4-scsi-wd719x-list-head-9b0add7a4563

Best regards,
--  
TAKANO Mitsuhiro <takano32@gmail.com>


