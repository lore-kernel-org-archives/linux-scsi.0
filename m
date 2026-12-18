Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797607317;
	b=vTtbzpSLEO3jRcSG9ZUcs8YuwneIWtvGzjeEJwuyVGSWrMzMNdTwYQ0EHtVNwKyYtEZ7
	 AcRIWapke5MLaq1AdcXquzAGC4ajVoMMlCp31sL4MRQkbB7exYfRiEwXeaau++TAAivVz
	 wVlOt9Xj6YaoyCmXTwgWg6W/h2ANUVVQt9ynHAH/k5oHYKQu13NRlJ59pp4XkAVgjgwOF
	 K/6HknXoMtAYiGqqLIgISDJgyJJG/dKAWVztPU+uJArPJ/d67N758V0JbO5UJZjkhIgd1
	 s/MVgCgaALbQ+lDOp+h+Y5dfDxUxH1ZqUjJLTAPUC+ugtTaBHZvq6vZaMaQtk6ECdiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607317;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fkTEj4yQojZFI3CFthhyqIHlqNmxZ8FvwHa+4t+Wvjw=;
	b=0neQvCNjGqYaGOKfM7bv2vPBd1gFbM2yaPaFU8ENToRCT0fb8fVrxRakn2zx8T97lYxr
	 jT67KxyOChiHNhEdRoRRRmBbXcBJo3mnxt74y0F4BUV31oNI3Bmti9XpdyMOw2XbuS7N7
	 A/f3JjIj0I1MijHl4a9eJk2Cd2gdc9Kf+gOIoZS4r4VWVJveELS0/+8VjR3xp7NzcegWK
	 K1yo2kGeQ/Rt6a5xfwmT+4eqHPSHnysTscI/BF2W+zeU2FrdX4rE4tLV7n5q2883bWeHM
	 MxnY/QPNrtkIj+DlpvEkIkDYRonm0sS3pVsLkat2HOsRgWeyFKvYzJ2Id0nR54T4Jfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lojQoXWd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D533606A698;
	Fri, 18 Dec 2026 15:21:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lojQoXWd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797607317;
	b=fcO5oOuTS1rPtl2UW+NLPNzQkGhSs2Dg9thGiYFoIH7jOxPzMru4s7BxlnJGh4PVklf1
	 gCBiAeE8oez3UwO5up4kQJUqPY2IMRBJL8vsvE21rKkmWUSNd+FFMwciOpw0yNyMiuNgz
	 00mWByVPH3iBXE57ol2DFAVP0jta6ozII3K/ZCnuqlLen+dsnDvjhK7fSN71cysSxILG0
	 7EjYPs+zm4nVDaxkxX3/e1c2jpGTYGGpYXzXXfH6bIlG/U7nG2mTh0QE3s+fp5lUCsO7I
	 u1uKvyI72agk8axi1P2kyB47DgfSroVVfmw+wLDTWE9B77hkKAxPIi3YPA9CKoPWHeQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797607317;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fkTEj4yQojZFI3CFthhyqIHlqNmxZ8FvwHa+4t+Wvjw=;
	b=z+qJ5OwC2P8FmLI9Gt+0nVa/3oA98xu3AYw9EYqrWtTQUsowi0U4sKu0Vs29xMunHIpw
	 LrHbxlBeH4haNwxmRjCCzsye6q4AjZU1FgjAR9HhrW1YNJnIwMFRV/hENqbCJnteQw95+
	 g0V+RYtNlfaxDRHLGApIIj93oK5UnB0byDPmdBjn0MN6fOS2RDVnMdAzwD9D49HfDqhbK
	 iho48evPLevyKNpTbWvswXXteX2rF+anE+S5vr0hk5jsnJjaXPzOYYkdUM8cdbHtVfAEH
	 1YraqE8bCoM4rOLtteC5pfGRUPbZUZpWsV6D3ZaOqtkI1Z4iTR2fnsQvpzmc9slsOeA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B5D611F000DE;
	Fri, 18 Dec 2026 15:21:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797607317;
	bh=fkTEj4yQojZFI3CFthhyqIHlqNmxZ8FvwHa+4t+Wvjw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=lojQoXWdiU3sz80hLYdvcesYFy+zKHT4ftv+NFx82ZlG3FFAsF9fYw/m8jcpXj2rq
	 lB0vyR5xb8uMNNmSWaOZElxmEvAB9etlzM/sALGmLjS3TXg2JOZDoNyP1fUAiw5gTi
	 TJyvvsjr8NC8IbYrIXCOA3sfspN6j1AACrJMSDRi9Tp4Hm6YYtautEITDpzG14apg7
	 MlDQVc3e1n43ixPU40YLRsfFAlazd8prQbrzlutKvJRThd893fSmL3j4VkUYxMS59V
	 FViQoE5PH19pQtATurp7tu18J0iLx6TzYvInRtgKg0+l5l5/+pqYAsdhjd1g9m0why
	 NWsMndWJMA9zQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1210555373;
	Fri, 18 Dec 2026 15:21:56 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Fri, 18 Dec 2026 15:21:55 +0000
Subject: [PATCH] scsi: ufs: exynos: Fix APB clock divider calculation in
 exynos_ufs_get_clk_info()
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
Message-Id: <20261218-ufs-exynos-apb-div-v1-1-830247870683@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMMQ6DMAxA0asgz7WUBIJQr1J1SMCAGQKKCwJF3
 J0Uxjf8n0AoMgm8iwSRNhaeQ4Z+FdCOLgyE3GWDUabWRje49oK0H2EWdIvHjjdsnDJU1aW3ykI
 Ol0g97/f0830sq5+o/f1PcJ4XXbJVVXYAAAA=
X-Change-ID: 20261218-ufs-exynos-apb-div-8a02e463b505
To: krzk@kernel.org, James.Bottomley@HansenPartnership.com, mkp@kernel.org, 
 alim.akhtar@samsung.com
Cc: linux-samsung-soc@vger.kernel.org, linux-scsi@vger.kernel.org, 
 peter.griffin@linaro.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797607314; l=3467;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=JXtxwJeUY+5I5Mr7nHg2k+YEig9IZ77XtUwR+HD2DsY=;
 b=NE+7P7wDHuCXsUsNOcv4Us9FOYCyyrDyqgv//WS1OPrBZ9UT8FdE9HcVcsgjzxAxQZ7E5iDod
 Pva4STZtFonBiNJmYuAoMsu+bdaidHx4W/6NJ5mzbwvypPRSIp/iU87
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

In exynos_ufs_get_clk_info(), the EXYNOS_UFS_OPT_HAS_APB_CLK_CTRL loop
repeatedly divides pclk_rate in place by (div + 1), computing
core_clk / (div + 1)! instead of core_clk / (div + 1). Whenever a divider
of 3 or greater (div >= 2) is needed, ufs->pclk_rate is underestimated
relative to the hardware divider programmed into HCI_UNIPRO_APB_CLK_CTRL,
skewing downstream PHY timing calculations or rejecting valid clock rates.

In addition, the loop does not clamp div to the 4-bit UNIPRO_APB_CLK_MASK
field, and returning 0 early when clk_list_head is empty (or allowing a
zero clock rate) leaves ufs->pclk_rate as 0 and leads to a division by
zero in exynos_ufs_calc_time_cntr().

Divide from the original core_clk_rate on each step, cap div at
UNIPRO_APB_CLK_MASK, drop the silent success on an empty clock list so
the existing missing-clock error path runs, and reject zero clock rates.

Fixes: 55f4b1f73631 ("scsi: ufs: ufs-exynos: Add UFS host support for Exynos SoCs")
Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
scsi: ufs: exynos: Fix APB clock divider calculation in exynos_ufs_get_clk_info()
---
 drivers/ufs/host/ufs-exynos.c | 28 ++++++++++++++++------------
 1 file changed, 16 insertions(+), 12 deletions(-)

diff --git a/drivers/ufs/host/ufs-exynos.c b/drivers/ufs/host/ufs-exynos.c
index 265e014..9173ff0 100644
--- a/drivers/ufs/host/ufs-exynos.c
+++ b/drivers/ufs/host/ufs-exynos.c
@@ -46,7 +46,9 @@
 #define UFS_SW_RST_MASK		(UFS_UNIPRO_SW_RST | UFS_LINK_SW_RST)
 #define HCI_DATA_REORDER	0x60
 #define HCI_UNIPRO_APB_CLK_CTRL	0x68
-#define UNIPRO_APB_CLK(v, x)	(((v) & ~0xF) | ((x) & 0xF))
+#define UNIPRO_APB_CLK_MASK	0xF
+#define UNIPRO_APB_CLK(v, x)	\
+	(((v) & ~UNIPRO_APB_CLK_MASK) | ((x) & UNIPRO_APB_CLK_MASK))
 #define HCI_AXIDMA_RWDATA_BURST_LEN	0x6C
 #define WLU_EN			BIT(31)
 #define WLU_BURST_LEN(x)	((x) << 27 | ((x) & 0xF))
@@ -545,14 +547,11 @@ static int exynos_ufs_get_clk_info(struct exynos_ufs *ufs)
 	struct ufs_hba *hba = ufs->hba;
 	struct list_head *head = &hba->clk_list_head;
 	struct ufs_clk_info *clki;
-	unsigned long pclk_rate;
+	unsigned long pclk_rate, core_clk_rate;
 	u32 f_min, f_max;
 	u8 div = 0;
 	int ret = 0;
 
-	if (list_empty(head))
-		goto out;
-
 	list_for_each_entry(clki, head, list) {
 		if (!IS_ERR(clki->clk)) {
 			if (!strcmp(clki->name, "core_clk"))
@@ -569,18 +568,23 @@ static int exynos_ufs_get_clk_info(struct exynos_ufs *ufs)
 	}
 
 	ufs->mclk_rate = clk_get_rate(ufs->clk_unipro_main);
-	pclk_rate = clk_get_rate(ufs->clk_hci_core);
+	core_clk_rate = clk_get_rate(ufs->clk_hci_core);
+	if (!ufs->mclk_rate || !core_clk_rate) {
+		dev_err(hba->dev, "invalid clock rates: mclk %lu, core %lu\n",
+			ufs->mclk_rate, core_clk_rate);
+		ret = -EINVAL;
+		goto out;
+	}
+
+	pclk_rate = core_clk_rate;
 	f_min = ufs->pclk_avail_min;
 	f_max = ufs->pclk_avail_max;
 
 	if (ufs->opts & EXYNOS_UFS_OPT_HAS_APB_CLK_CTRL) {
-		do {
-			pclk_rate /= (div + 1);
-
-			if (pclk_rate <= f_max)
-				break;
+		while (pclk_rate > f_max && div < UNIPRO_APB_CLK_MASK) {
 			div++;
-		} while (pclk_rate >= f_min);
+			pclk_rate = core_clk_rate / (div + 1);
+		}
 	}
 
 	if (unlikely(pclk_rate < f_min || pclk_rate > f_max)) {

---
base-commit: 00edba4a8aa4fc8723df0e41f9217b2e99e95c2e
change-id: 20261218-ufs-exynos-apb-div-8a02e463b505

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>


