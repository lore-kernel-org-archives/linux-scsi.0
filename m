Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796034863;
	b=BiiR4cnb0Y6nyOT4SYCPj4QRa/KTAozN2i2K3CAg/9Ow/zBbNf6JCgKFq7Pofdyh9zlI
	 aWY+51tadK+PM+u0mDW8no5wxT1KP+NFqbIldpSgTn8wLeAf6lnWvjbE7gDs5nutEJeAB
	 6iuojtg1groas3HCap8sK8Aj9SJF63PKAegyKbHp6axwhyUwn8BOBw0coYVEsxLjeuilQ
	 lQD0o5PRV2iY9qQ1CxFotSMoyzbaOdkPdV1Zxq1HwtG3xjEyDH9eztdpKVL8I7U99pdHZ
	 e4kZNWCFgPkWE7eodk9O20wCgPUICOHW4ZQwBGQJEBM41xrspaE+qRSmS9xWJB/FHXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796034863;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XuC6GDhBBTLKG5sFBEwYu+vRyEh0pEAsab8ITs0DS58=;
	b=uF+t1/SqupmgJoGP6NYoGj+euPCq1f23c+APU74OfDCdzVqYMt0qNVDdxGsWngNIe85H
	 6NMuBlN+qvH1yUqfm0IH86bvwa5o/2GlWxCRV61V/lZG5yZR9FwJFZRhybOvmabj+7aUA
	 6P5yCs3XZdWDhUhJt++bITUD+8K+vacD9fTNIQA6JFg1q4SmbSWbCyhSQZfM/mGZTIkVL
	 pWrUnoq7DRZUuUSV9dtYACMV3NnP5Ogtgzt0beEnE1OnQNKziRfi01R7cHi8us5rmp03G
	 4i8rVGV7T+Amr49y+IzJ1p8QhZu14+SfMbo/V/vlFK/bN33uKWtuu9wltOXmzl4kQQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mN7lI63g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37F9E606A320;
	Mon, 30 Nov 2026 10:34:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mN7lI63g
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796034862;
	b=C8Kpta7q3R5COk10/OOteEKq/6IkuqJ3egxPuIoaEFUQLh5i6tHr0ep83uqg667aeRfO
	 KV0QjLuW4AV4z0412RSGGG1deO1gjpfrth660w2UgA4/1L1M7m/rhkh6y9eAwtlyXEHXU
	 l6gV92nx6OY0r8/rLXve4xz5I/1+4KCFBEPdcbXRGQyoYi51+8BvYqx4VPzv6CTVGPAkl
	 mdGFNsPCykdcgXGfuRFY9X1Y0D42qZJvmKKYX2O3Tzfe1bgqB7yclwvlMM+gAygZboabG
	 M/Zi5pQFxxp9R+f+A1mbT9cS+S9TvYSbrvD5AwMiJK8frpAwlV+rHMcbMB1GicMiQDQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796034862;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XuC6GDhBBTLKG5sFBEwYu+vRyEh0pEAsab8ITs0DS58=;
	b=dNI0r8P10pXewoIqGJazyFIltSvKZi+Iq86tWo2BzJk5VFD8hQDlQeuyoxUSgnI+Ocn3
	 MKbj47V5THYzZAtsub3qUzNbxs1FybU+NfifC03UdQ1hvcii9CL+G3kqJ6QG/GzzWhQS7
	 A+ulqvWx4Ek1/GgoSTBNF9toMCyswWlrBod0bHFLbz772SdNCTnXyZ7e/sRsvXsinUMwW
	 TwxfQmVIUvjMHuIJho88j3EJD9SHZkDRevUjjsGT1jeGPTfHLG2yjl9xlHZbY0x7d/XPD
	 dwaNWVZMZPZonWOwhedl/1b0aB72d3XEGDYQ7Wln1nNwezI7XaG6HoahCznvLoluFSQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 462881F0089A;
	Mon, 30 Nov 2026 10:34:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796034862;
	bh=XuC6GDhBBTLKG5sFBEwYu+vRyEh0pEAsab8ITs0DS58=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=mN7lI63gWGzSfkj4Dw7O39Hklaw6iov5GhERgzuiD1EIpeBDJXk3r98jxa4VxGvnp
	 m2QBxTvWDO4G7XunXs1hHvioZ/Z8qFdQzXYqBTyBu5JjCxJT++WBD5bnPx15gXOQT7
	 4qUp7/gHHO2Ay8SJvH7v8tMc9ql5NJ/bbGTKlsj+cjE1NeFKb2mgBWv75gWZFyC7Wc
	 Cq56Zi1YTnXElbl9GoWG4LXEK3bYivkEp+zODI9QAEUYoAhdtO26Nf8PT9lSFQlD1+
	 FtQC7t3znsSqsUuKhWkY2rE7QIxpQgE7io8NaTtcuo9/ZPcLHuVvfPBWXcUbsxO0kM
	 UkbOZ9d0IpVzQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C349D4E7C5;
	Mon, 30 Nov 2026 10:34:09 +0000 (UTC)
From: Ilia Snezhkov via B4 Relay <devnull+iasnezhkov.gmail.com@kernel.org>
To: peter.wang@mediatek.com, stanley.chu@mediatek.com, 
 martin.petersen@oracle.com, James.Bottomley@HansenPartnership.com
Cc: matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
 louisalexis.eyraud@collabora.com, linux-scsi@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org
Subject: [PATCH v3 3/3] scsi: ufs: mediatek: round scalable clock bounds to
 clk_round_rate()
Date: Mon, 30 Nov 2026 10:34:09 +0000
Message-Id: <20261130103406.96018-4-iasnezhkov@gmail.com>
In-Reply-To: <20261130103406.96018-1-iasnezhkov@gmail.com>
References: <20261130103406.96018-1-iasnezhkov@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796034847; l=3209;
 i=iasnezhkov@gmail.com; s=mindone2026; h=from:subject:message-id;
 bh=RnYZcPy1Vhk80QlhoFdFrleyuqUkpY98lbNNvstEQc0=;
 b=IgQTUDCa2lIpdsvN7xDTGm2rIQsypG0+4PJW0I0owxeb12cdv6Q4gSOocVb6/qzRfRRIo6jQL
 T/QjytungDkBsba02iglqLfFMmZMBnO9ByLIWHcHPtKB95xw3yl4its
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

Round clki->max_freq and clki->min_freq with clk_round_rate() in
ufs_mtk_init_clocks() for ufs_sel (and ufs_fde when present) before
ufshcd_devfreq_init() builds the OPP table from those bounds, keeping
clki->curr_freq synchronized with the rounded bound and skipping the
adjustment if rounding fails, overflows u32, or collapses min >= max.

Fixes: b7dbc686f60b ("scsi: ufs: ufs-mediatek: Support clk-scaling to optimize power consumption")
Signed-off-by: Ilia Snezhkov <iasnezhkov@gmail.com>
Reviewed-by: Peter Wang <peter.wang@mediatek.com>
---
Changes since v2:
- Collected Reviewed-by from Peter Wang.
- Rebased onto linux-next (no code changes).

Changes since v1:
- Use IS_ERR_OR_NULL(clki->clk) and cast max_rounded to u64 before
  comparing against U32_MAX for 32-bit cleanliness.
- Found on hardware and drafted with an AI coding assistant.

 drivers/ufs/host/ufs-mediatek.c | 35 +++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/drivers/ufs/host/ufs-mediatek.c b/drivers/ufs/host/ufs-mediatek.c
index a7981a3..ff00db7 100644
--- a/drivers/ufs/host/ufs-mediatek.c
+++ b/drivers/ufs/host/ufs-mediatek.c
@@ -978,6 +978,37 @@ static u32 ufs_mtk_get_ufs_hci_version(struct ufs_hba *hba)
 	return hba->ufs_version;
 }
 
+static void ufs_mtk_round_clk_freq(struct ufs_hba *hba,
+				   struct ufs_clk_info *clki)
+{
+	long max_rounded, min_rounded;
+
+	if (IS_ERR_OR_NULL(clki->clk) || !clki->max_freq || !clki->min_freq)
+		return;
+
+	max_rounded = clk_round_rate(clki->clk, clki->max_freq);
+	min_rounded = clk_round_rate(clki->clk, clki->min_freq);
+	if (max_rounded <= 0 || min_rounded <= 0 ||
+	    min_rounded >= max_rounded || (u64)max_rounded > U32_MAX)
+		return;
+
+	if (max_rounded != clki->max_freq) {
+		dev_dbg(hba->dev, "%s: max_freq %u rounds to %ld\n",
+			clki->name, clki->max_freq, max_rounded);
+		if (clki->curr_freq == clki->max_freq)
+			clki->curr_freq = max_rounded;
+		clki->max_freq = max_rounded;
+	}
+
+	if (min_rounded != clki->min_freq) {
+		dev_dbg(hba->dev, "%s: min_freq %u rounds to %ld\n",
+			clki->name, clki->min_freq, min_rounded);
+		if (clki->curr_freq == clki->min_freq)
+			clki->curr_freq = min_rounded;
+		clki->min_freq = min_rounded;
+	}
+}
+
 /**
  * ufs_mtk_init_clocks - Init mtk driver private clocks
  *
@@ -1033,6 +1064,10 @@ static void ufs_mtk_init_clocks(struct ufs_hba *hba)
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



