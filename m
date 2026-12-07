Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796623540;
	b=TW79KdkZcKheyZtQUfUFzTMP+jzhAkZTI7bXuC428TSeAujP0iFCX1zokeenaTNwH8bG
	 uIKlJNUsIMDNgQN5pgC76KkmSkjldg61PMQo6vaLpVaiGQlTPJaB/obkG/Q2unBCS+6/6
	 XASiQywi9C6a/rjNrlT6QCZ4gXgr/fNON9QoY2LCcIf9KxS9QpqwqxFYINBBjfIbqonHU
	 /q25+NTmZpr9zOhcvQYMNoIOm+7h0pwzJX0S+zf2SAyp7wYML7ULn7t5Cv4W0Q8dT2eJr
	 BWNDfgCnR/UgbgxSzo9qRttywGzzZ3eAGtU3Kt8VQ3PKmFpL4clPuWyGU5QDC32c65w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796623540;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nj/IRLONsZYBhokaOfp+IT6cQlVsmYb/C2ZncGXmNos=;
	b=zVFTDBSS274/icIVtgaRRjT3QbR4TfrF5ENyqDWtoxAFQS4gzb2jA2MLsshnWxpILcyN
	 2oCYQDWEi+I1vSty7sUd6fiNKxRRjI8S6Rge5Q4WD+YpjBxPpp1NNP4Izm+IwAtolvxr+
	 N4o1SoYvBgBO+rzP7YWMn19/sioJBWlInuvI1nQu/e+WpKNdIAiPWM/a/2AGSB9fqsIIR
	 kDeivdM0SJEh3uX68STeBiwiViitFwTtjr9ae7jkOVs22CdFpKL6H1KQCjXKIkRBPwDa9
	 n9dOweFeM7zeM82m4tgjV66BWlPGP/Dfzk0nvSf5lSeEnZUIbtTUmmikJ6Z9GcWbLVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TAYSNOXr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D71B1606A693;
	Mon,  7 Dec 2026 06:05:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TAYSNOXr
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796623540;
	b=ioIct38+vW4uckMqbajFKIKHBFy9sgN9vOdYg+wKSlwsBDHFIKaRIrRSiZmS+eqmOJpu
	 K7fNWi9zXL75Hzq6u4TXJVW7XZFPb1rmuR5AmPCrIFvmnKTPkHX+QGrngcSYqVgbos5vy
	 xIt+JZfOjDstZUT64v20QfVA4mNThL5yaAM659zrXKLrOeF1MUjv0wGcStDu1bWk+F4UW
	 hewdes2jhpvd+moMWB4WbeIu099fAaw1BgV77SIw17CfaW/dSBmudY6Kq2xxqUBqUI099
	 Rycc2/bEk0yEDGSBrLY8KA+U7ECsXuK5UxB6qHa3o38h7C5i/yECkbJK8MszbMV03+g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796623540;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nj/IRLONsZYBhokaOfp+IT6cQlVsmYb/C2ZncGXmNos=;
	b=AfwE7Ey2FZn3z6fi7LQsziVGnGKgBCxLUhmex7drbJnuC+D9IMCvXvrmhDTRO9Hk25L1
	 nRyK770dEfscuo96uRJYTWKiiV+7rvASUlStQwwaXkUHKejp+DJ6NFTIo/QIpiS/tMiPa
	 3lYuFNIZWV+IWff+wYk0qLLrGBuSWkSmIvjx+4/LVXAkXhGWkyWDq6MwZ0a4kShDy4qq3
	 +/Z5GJOr2vHTjxaHZy44C0A6KufOWA4x7vqTjexl0HVB2WGI3SGB/MHG1LUrfVW3SHwZG
	 +ORa2rpBY/Sy+wBdncf8QWYQ0vP62L9TeLJYIVlRjNO0AfQ8JhAKsNHCgi6c7taYk8A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 205ED1F00A12;
	Mon,  7 Dec 2026 06:05:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796623540;
	bh=nj/IRLONsZYBhokaOfp+IT6cQlVsmYb/C2ZncGXmNos=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=TAYSNOXrxLcQs+eI7r+XZQH1XiHiTSGfQ0kNbfroISSpKuvwMe4/jfSR/PnmTES9b
	 Htco8eLrMxcxmBXVzd/eoYxbdzz/OKMr4TGyG/PaYN5PjwG0ZLcW/rN3taCKE0LL7N
	 FmloibAuDtJJhaCOEOfogFETzbSlupKDE0qqGx5EvoFKdXtBbAiprzVn/vS/tlS2fo
	 hSwrT98JFTVmnZfBJfZA8nXJVl97MxLQwMv1WEqXpk5CxTb6/PCA2hfLVT0XUp3/XH
	 QbZmyIxOuiAThnzQMrSkWrNRKxVtl5YvF69RBmHnPu0wGo5IGZmMX+Nxg/wrVBVMD6
	 LgIZEr4lSgemA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9FCFD50B14;
	Mon,  7 Dec 2026 06:05:39 +0000 (UTC)
From: Ilia Snezhkov via B4 Relay <devnull+iasnezhkov.gmail.com@kernel.org>
To: peter.wang@mediatek.com, martin.petersen@oracle.com, 
 James.Bottomley@HansenPartnership.com
Cc: chu.stanley@gmail.com, matthias.bgg@gmail.com, 
 angelogioacchino.delregno@collabora.com, louisalexis.eyraud@collabora.com, 
 linux-scsi@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 phone-devel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v4 3/3] scsi: ufs: mediatek: round scalable clock bounds to
 clk_round_rate()
Date: Mon, 07 Dec 2026 06:05:40 +0000
Message-Id: <20261207060537.91526-4-iasnezhkov@gmail.com>
In-Reply-To: <20261207060537.91526-1-iasnezhkov@gmail.com>
References: <20261207060537.91526-1-iasnezhkov@gmail.com>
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
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796623537; l=4770;
 i=iasnezhkov@gmail.com; s=mindone2026; h=from:subject:message-id;
 bh=TFNOsZDW4Rkd5p+JF6A5mrsR794uNxtR0tokv5vmt+o=;
 b=UI4yOS+bjjo4rmLh7s1fzhz0NIFheAhNOaxa1XneiVWziFYFWbWcal9U/GrtHg887zs/xJPco
 x+xIlZ+twvfCjoQAupG6IBmOnSZd7fk0Ji9gjeA1YXR/ZZitr7OOgai
X-Developer-Key: i=iasnezhkov@gmail.com; a=ed25519;
 pk=hQgXfiWi4ukk2jh4BHu1vRVhg9BUivo//AFp50AKMag=
X-Endpoint-Received: by B4 Relay for iasnezhkov@gmail.com/mindone2026 with
 auth_id=1643
X-Original-From: Ilia Snezhkov <iasnezhkov@gmail.com>
Reply-To: iasnezhkov@gmail.com
Content-Transfer-Encoding: 7bit

From: Ilia Snezhkov <iasnezhkov@gmail.com>

ufshcd_devfreq_target() determines scale_up via an exact equality check
against clki->max_freq after rounding the target frequency. When a DT
freq-table-hz lists a nominal value that a PLL-derived clock cannot hit
exactly (for example, msdcpll_d2 on MT6789 delivers 191999939 Hz for a
192000000 Hz DT maximum), clk_round_rate() produces a rate that never
equals clki->max_freq, so devfreq scales down once and can never scale
back up.

Round clki->max_freq and clki->min_freq to a fixed point of
clk_round_rate() in ufs_mtk_init_clocks() for ufs_sel (and ufs_fde when
present) before ufshcd_devfreq_init() builds the OPP table from those
bounds. Iterating up to four times verifies that the subsequent
clk_round_rate() call in ufshcd_devfreq_target() reproduces the stored
bound rather than rounding down again. Skip the adjustment when
hba->use_pm_opp is set (where devfreq uses the OPP table directly and
ufshcd_clkscale_enable_store() passes clki->max_freq to
ufshcd_opp_set_rate()), or when rounding fails, does not converge,
overflows u32, or collapses min >= max. Update clki->curr_freq once from
the pre-rounding bounds so max_rounded == orig_min cannot overwrite it
with min_rounded.

Fixes: b7dbc686f60b ("scsi: ufs: ufs-mediatek: Support clk-scaling to optimize power consumption")
Signed-off-by: Ilia Snezhkov <iasnezhkov@gmail.com>
---
Changes since v3:
- Addressed review comments from Martin K. Petersen:
  - Skip rounding when hba->use_pm_opp is set so operating-points-v2
    platforms keep their OPP table bounds intact (including in
    ufshcd_clkscale_enable_store()).
  - Add ufs_mtk_round_clk_rate_stable() to verify clk_round_rate()
    reaches a fixed point (up to 4 iterations), skipping the adjustment
    if a clock does not stabilize.
  - Snapshot orig_max, orig_min, and orig_curr before updating the
    bounds and update clki->curr_freq in a single if/else-if so
    max_rounded == orig_min cannot overwrite curr_freq with min_rounded.
- Dropped Peter Wang's Reviewed-by due to code changes.
- Rebased onto linux-next.

Changes since v2:
- Collected Reviewed-by from Peter Wang.
- Rebased onto linux-next (no code changes).

Changes since v1:
- Use IS_ERR_OR_NULL(clki->clk) and cast max_rounded to u64 before
  comparing against U32_MAX for 32-bit cleanliness.
- Found on hardware and drafted with an AI coding assistant.

 drivers/ufs/host/ufs-mediatek.c | 58 +++++++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)

diff --git a/drivers/ufs/host/ufs-mediatek.c b/drivers/ufs/host/ufs-mediatek.c
index a7981a3..97866fc 100644
--- a/drivers/ufs/host/ufs-mediatek.c
+++ b/drivers/ufs/host/ufs-mediatek.c
@@ -978,6 +978,60 @@ static u32 ufs_mtk_get_ufs_hci_version(struct ufs_hba *hba)
 	return hba->ufs_version;
 }
 
+static long ufs_mtk_round_clk_rate_stable(struct clk *clk, unsigned long rate)
+{
+	long rounded = clk_round_rate(clk, rate);
+	int i;
+
+	for (i = 0; i < 4 && rounded > 0; i++) {
+		long next = clk_round_rate(clk, rounded);
+
+		if (next == rounded)
+			return rounded;
+		rounded = next;
+	}
+
+	return -ERANGE;
+}
+
+static void ufs_mtk_round_clk_freq(struct ufs_hba *hba,
+				   struct ufs_clk_info *clki)
+{
+	long max_rounded, min_rounded;
+	u32 orig_max, orig_min, orig_curr;
+
+	if (hba->use_pm_opp || IS_ERR_OR_NULL(clki->clk) ||
+	    !clki->max_freq || !clki->min_freq)
+		return;
+
+	orig_max = clki->max_freq;
+	orig_min = clki->min_freq;
+	orig_curr = clki->curr_freq;
+
+	max_rounded = ufs_mtk_round_clk_rate_stable(clki->clk, orig_max);
+	min_rounded = ufs_mtk_round_clk_rate_stable(clki->clk, orig_min);
+	if (max_rounded <= 0 || min_rounded <= 0 ||
+	    min_rounded >= max_rounded || (u64)max_rounded > U32_MAX)
+		return;
+
+	if (max_rounded != orig_max) {
+		dev_dbg(hba->dev, "%s: max_freq %u rounds to %ld\n",
+			clki->name, orig_max, max_rounded);
+		clki->max_freq = max_rounded;
+	}
+
+	if (min_rounded != orig_min) {
+		dev_dbg(hba->dev, "%s: min_freq %u rounds to %ld\n",
+			clki->name, orig_min, min_rounded);
+		clki->min_freq = min_rounded;
+	}
+
+	if (orig_curr == orig_max)
+		clki->curr_freq = clki->max_freq;
+	else if (orig_curr == orig_min)
+		clki->curr_freq = clki->min_freq;
+}
+
 /**
  * ufs_mtk_init_clocks - Init mtk driver private clocks
  *
@@ -1033,6 +1087,10 @@ static void ufs_mtk_init_clocks(struct ufs_hba *hba)
 		return;
 	}
 
+	ufs_mtk_round_clk_freq(hba, host->mclk.ufs_sel_clki);
+	if (host->mclk.ufs_fde_clki)
+		ufs_mtk_round_clk_freq(hba, host->mclk.ufs_fde_clki);
+
 	/*
 	 * Default get vcore if dts have these settings.
 	 * No matter clock scaling support or not. (may disable by customer)
-- 
2.54.0 (Apple Git-157)



