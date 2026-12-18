Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797608905;
	b=LLcT42lzbKjZ/aL00hhYBTrvQLILpxuSyGDpz21kUCF7n3CjxA/clTtOPC8Nb7CcJ0wT
	 PUAMBPhdJOQOHOMFiRsqU7htVIlLrDjz0izW0pWrLTQMLgk+VyfoF3yalUVBsRQIaZF0f
	 3KbjUrpokCLZvN8fcMUByuifKM3nmwa3MKBK/8TCsg3P3GYy2rpBeKx5eAppmF8feYsQm
	 ApCrkeR0Uo4DXJpg+4W3k17hh659paWDt1SGOQQbsWDt2RwUoZaldrByRqB4mdDivb8SY
	 96b40PCIlPmjjDObF0iZ/oUVBfQYmj82aKfhA2qoT3RHxoCMDxziIlOdxGhEJy4hMFA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608905;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8i4VI8WLZtr0VgKJ/aHzD1grE54XMv/wnF5QqNCylHU=;
	b=xOEQMQRuXtROuiXYDZuKyrEdVY8Z8hg15QfIWvs74XWaqLg8Q2iHEfB65vPk2xZ2e0s6
	 7J9g3ZJFW6ko+1Ioz2nlfDeD0EMYVPI8okjlDqRtSs+qj03yMzNXaz0xDInoLvYdeXTMQ
	 esHuuawlUhHilj7NKrU+VackRDkPU970qaKaVTZYhktRi9MSFnAy4ZUO7FS3et1FkEVuL
	 DH4wkQLSwH8cJwe0eum1b1rp4Mr1RjRVpz5xaP6y5eHf3oG6EE6rrUnnSZkceV62QAaEs
	 C2qmZTRfqviyGEoGuVXvvG2WYBprLPjYyv1DKm2flX01oY+OTCAwv3hfgCOvQ4Gr/bQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jjda0MTX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDE83606A339;
	Fri, 18 Dec 2026 15:48:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jjda0MTX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797608904;
	b=xZJveBOcqUn9ZDokA+W4M19k9IP4EHntzq0pshC2h2TsddpHvrD2ctCzceo+GOjW7nDj
	 gXMrODc1rjR851TDIrAT5ijQsLHT9SM7GMP0T7Dm09Z/GH88UFLKq9mieBZKO/6191hAs
	 t90Ne+v516UgCKBxd/XF9X2PmBGwx/1JjzR6txFG1zJbWFuOnTc06WNOxLNYCIz2y0hKY
	 Zuvkr25HKECLSXI/DRReIZbEAI4/IPksNhYM+6IDjjSUKemxSGUgp7x5LRHe+RyQ8dZBb
	 kPqaTzGdE65/zadMme0f9iw5zfd1kQ+M2cxOBHp/8lRLldrmAsk+YIsYEwLCWtqADpg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797608904;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8i4VI8WLZtr0VgKJ/aHzD1grE54XMv/wnF5QqNCylHU=;
	b=I2X/r/ZFoeX7SMfBYLAwjjUNOXarFgQ0bYZcIxYG6QDws1OgCNrSns0o8KjezXaGGaTF
	 c8T6ja9NbKax/cJa+a7wt+Xq810VBEJoI4hOnJAH33e66d4O/2vRCbhI4qb0AFgN1jL1V
	 7afheKlyOE0iV7x3vwelo7GHW4SPP1Up6AaORaKn1OdfQGgXuORAtGTVETGA8tpCaOCyd
	 W+Wg3u7KI2HDb5wY6QbvkpoaM7V4AAtX6J+MQFayOsz8bh8bse1cbXtFGnGtWnRMHysnj
	 BwkH+xLm392aPfBTKiDx6XHxbFwzluLRdTJSuXrfElrbBu9q1crZcnM0Qlz5t4Qa4lg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3846A1F000DB;
	Fri, 18 Dec 2026 15:48:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797608904;
	bh=8i4VI8WLZtr0VgKJ/aHzD1grE54XMv/wnF5QqNCylHU=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=jjda0MTX/Z12CldNriQX4Se+pW0ACnQV8QbfgPF58ttkcAo5Pc7bKrpHxU/gpmJva
	 SAKVIFKdWgaa/RH/59uBhAOcXcf4nqNWOg+CI4zCXyHPg1gPnnOIWDD+Eb8cy8Ncdw
	 6E7/dPsMOz7/ZuLv5MXAhfaaFanunwgZOrR+Z4qkdO2ljf22Mxsg2Pb65GGYxatDqK
	 H2aewkeX0OwqbPanH5xbhNhsf1Ry2ZiyO81pKNnGC5sY7lM/kk97VhnhynSidk3WHi
	 EnUvy1SqxyIBUbRl1m7iLHITu0y3MPjhMT/spe3jX2fYGc+zxkAsF5jCx2TsRZ1HCm
	 ApcR5pzQ1EkOQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8ABE255392;
	Fri, 18 Dec 2026 15:48:23 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Fri, 18 Dec 2026 15:48:23 +0000
Subject: [PATCH v2] scsi: ufs: core: Clear clki->enabled on clock enable
 rollback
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
Message-Id: <20261218-ufshcd-clk-rollback-enabled-v2-1-0386b63a2954@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMwQ6CMAwA0F8hPdvEDWfUXzEctq5IZRlmFWNC+
 HeGHt/lLaBchBVuzQKFP6Iy5Qp7aIAGnx+MEqvBHu3ZWHPBudeBIlIasUwpBU8jcvYhccT26oI
 zxrYn56EOr8K9fH/7vftb5/Bkeu8lrOsGycApqH8AAAA=
X-Change-ID: 20261218-ufshcd-clk-rollback-enabled-395b5112345a
To: James.Bottomley@HansenPartnership.com, mkp@kernel.org
Cc: beanhuo@micron.com, linux-kernel@vger.kernel.org, stanleyjhu@google.com, 
 linux-scsi@vger.kernel.org, alim.akhtar@samsung.com, bvanassche@acm.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797608902; l=1707;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=BvS0dcFijWCG2XxmUUVwGDM2pxMC8JBEShB4brKc2ZY=;
 b=6+PuY90du7yAPVZNs0ER396ZrWWK6Lcnwn4AC2sWPN+Q5YOu+etBcnUurxTs/qx6SodIQB5tI
 p6dQBerJk6YA1DYJICo5EN+lVr81odIiROsuzveowV9jobfW7QsbpL/
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

In ufshcd_setup_clocks(), if clk_prepare_enable() fails partway through
the clock list, the error path disables and unprepares all previously
enabled clocks but leaves clki->enabled set to true.

As a result, subsequent clock disable calls will disable those clocks a
second time, causing clock enable count underflow warnings, while
subsequent enable calls will skip re-enabling them.

Clear clki->enabled after calling clk_disable_unprepare() in the rollback
loop.

Fixes: c6e79dacd86f ("ufs: Add clock initialization support")
Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
Changes in v2:
- Add Fixes: c6e79dacd86f ("ufs: Add clock initialization support").
- Link to v1: https://lore.kernel.org/r/20261218-ufshcd-clk-rollback-enabled-v1-1-ab2166632ab6@gmail.com
---
 drivers/ufs/core/ufshcd.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index c9b2eef..bc24451 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -9955,8 +9955,10 @@ static int ufshcd_setup_clocks(struct ufs_hba *hba, bool on)
 out:
 	if (ret) {
 		list_for_each_entry(clki, head, list) {
-			if (!IS_ERR_OR_NULL(clki->clk) && clki->enabled)
+			if (!IS_ERR_OR_NULL(clki->clk) && clki->enabled) {
 				clk_disable_unprepare(clki->clk);
+				clki->enabled = false;
+			}
 		}
 	} else if (!ret && on && hba->clk_gating.is_initialized) {
 		scoped_guard(spinlock_irqsave, &hba->clk_gating.lock)

---
base-commit: d2c42cf1d03f6eea545bb4b6c579664871fb27f3
change-id: 20261218-ufshcd-clk-rollback-enabled-395b5112345a

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>


