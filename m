Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796623540;
	b=QN2EX615sYoCQDPDF7Y9IVqCX4HZv44LY/hrj+gXWGkL3oE5BXJXVbyueYM0Qe3+2zDZ
	 2ayBhFqLet+zn1zE6ofMk7REkrgtFefWvxzbe0bl3CrIPMrgpDAMgdVg1kEiF9cLMJ5YC
	 kEqaEbskPfhkBm42KTgF8XbpCVryXOpyN6xzvSWtnanZbknppJMlb3FSH8cPfjuJJPO/4
	 XmrSFzK9EdS9bEshRGyp0CSr+SHb5gCQ8y5OlyjXGxqy0afUIWyCvkZSJ+D9XAO+fQQ1j
	 MpLUA5QYHaHaNWQ3e6Lfwrd5Hr2+yyPOImKvrvzrpIuJLV8gQU+Q8F6g9mBu6YRigdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796623540;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vrc3CEKeoxKIYH8opcu+4fEeCKZvWbXsIOprDDDznsM=;
	b=kY5G9RHAB9vei7AcNWBNshCfT8xTWlwHMs2ZdVC8bLCLCFzHYG5mnKtxU6CSm5W0xESs
	 skoFDhdMAtPcDcUjhdnu/dvJGjNEzr81EfNIS80DebC75HM8TW6nsW72VjQIA62RA41rc
	 /Lcx7RTMff0lyWVwP+qbzqFFDJXzvRMDuJ/XpHDDSAYTZjHn0Bh+SBe1oo9rT425gJQa0
	 XrdLsjidQRqfqwnFjRmU4yayjtiGqNH+9J5ryO59Vusnhm1h2QXpB3tYoV7+Ydn6vM8lS
	 bGL5WW1MAE1JUYBXVnakk6Tmpv+Ax6/55AqMJjCX5bp8cbvfyi3FbewlPNt5nuIz+rA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="RZ/irpIN";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9543B606A321;
	Mon,  7 Dec 2026 06:05:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RZ/irpIN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796623540;
	b=lmovDfSE/+MicmJLpbgK1JTm6J9xAgKKCKfR1kbjM35lzka0wC2BjpY403JHYaMCEgfD
	 fodzF4hN6WS1Dh+Aehb10NsJnWXoD+/n3PuoGk0a40kM/J8j41Q6SRBwZWZ1OgdIYkP7G
	 kNqagPv+VHzNVUTiyv8v2k3iBM6rPd1M92V92U1OH7xPDsFYwOnQoUb5pzgNh+NDpWjOi
	 zxhw1euts+Z5O0s/ieYUqIRiIf1LsYWjc+LMpz0F2KR2kAqLqU/5+ZdWTAUY70cZTqTH1
	 SMeBl9FxqMBiSXmZ2ucEhQe7JJXi0efHykEHCPr0qDRmYje3jkFbuPrOGo1tIoUWf2Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796623540;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vrc3CEKeoxKIYH8opcu+4fEeCKZvWbXsIOprDDDznsM=;
	b=T7G8tyGS9uMfUCiOw9GVQHif4INX6Tu+4KRfYRz5VUURxfNQo1pNrKNltj6bb3aJi1qf
	 yKyAH1jd+/yVkimQT8hEldfSoyFsIx6NkGEXJvLZ/vfbD2piwWZ437eeEgsQmmFJKSW8s
	 ZNE7eREABBB0tfFypuZQs4R+eXNdKfK4wdFQarXhGVzN25rUGKofnXNIQsgP/XJtARXIr
	 0PyizMsb5Ms1QkgamFmwKg1Bw6axz+WdTS8iegeSW2/+m4ggygaFSuPlHNStLpm7N3D+a
	 bCrF5TqYZS/orhYgbPUNLDbcpPnee7b+QaILzdjCkd1IvkzImL97FFdeiO15S/GOBsA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EAA811F00A11;
	Mon,  7 Dec 2026 06:05:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796623540;
	bh=vrc3CEKeoxKIYH8opcu+4fEeCKZvWbXsIOprDDDznsM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=RZ/irpINrJo/ZdnBbCE+Gj2mwUEmBHnZEUyFUjNOBp0kezKl9cRFek9Rrz3ipDIh1
	 JZXvnFrDOormySzJ4haJXs0hlGFeCIql37oZxo6tsSQoX8O5M2s3gRBRd3f2uGweT7
	 DyHEaEuKXX/Pi+RLh4ljC/e7Zb0y7DxxdRQk7KWtyGmVKKCmRGfI5Lo/eg9qA693Rn
	 3cLjQZcC33rBBJQZdcH2OB2fMaawW5kAYIhhg5nmCB6jJObCxQCmrtmTCfkc+VgE2f
	 4CeGBQBWCf4bbmHIjpA4g+mozVAwOzPEWZpo3jWA7CrwnG29Smba5KcWB6vWccxjGu
	 eGrxnLkt/efTg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7570E50B10;
	Mon,  7 Dec 2026 06:05:39 +0000 (UTC)
From: Ilia Snezhkov via B4 Relay <devnull+iasnezhkov.gmail.com@kernel.org>
To: peter.wang@mediatek.com, martin.petersen@oracle.com, 
 James.Bottomley@HansenPartnership.com
Cc: chu.stanley@gmail.com, matthias.bgg@gmail.com, 
 angelogioacchino.delregno@collabora.com, louisalexis.eyraud@collabora.com, 
 linux-scsi@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 phone-devel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v4 2/3] scsi: ufs: mediatek: allow clock scaling when
 ufs_fde is absent
Date: Mon, 07 Dec 2026 06:05:39 +0000
Message-Id: <20261207060537.91526-3-iasnezhkov@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796623537; l=2557;
 i=iasnezhkov@gmail.com; s=mindone2026; h=from:subject:message-id;
 bh=nbHZYCMmpWz+4JP9G9c/wUvwr+bUtV7jhmWJsw35D0c=;
 b=YldKbp3Jph9DGFgryNFV1rBMv5T7DH0ddsU7MF8BIepOQJKjTjI2foVRijI1eNS88SBRLQo2u
 GJFYLT51ETMCGlDGnkdxl5UMSPJipmqtXlDUzqAvammhlIdidVWMbOH
X-Developer-Key: i=iasnezhkov@gmail.com; a=ed25519;
 pk=hQgXfiWi4ukk2jh4BHu1vRVhg9BUivo//AFp50AKMag=
X-Endpoint-Received: by B4 Relay for iasnezhkov@gmail.com/mindone2026 with
 auth_id=1643
X-Original-From: Ilia Snezhkov <iasnezhkov@gmail.com>
Reply-To: iasnezhkov@gmail.com
Content-Transfer-Encoding: 7bit

From: Ilia Snezhkov <iasnezhkov@gmail.com>

ufs_mtk_is_clk_scale_ready() only requires ufs_sel, ufs_sel_max_src, and
ufs_sel_min_src, and _ufs_mtk_clk_scale() already gates FDE clock
scaling behind clk_fde_scale (mclk->ufs_fde_max_clki &&
mclk->ufs_fde_min_clki). However, _ufs_mtk_clk_scale() still returns
early on !fde_clki.

Because of that check, platforms without FDE clock scaling currently
have to provide dummy ufs_fde entries in DT (pointing ufs_fde_min_src
and ufs_fde_max_src to the same clock); otherwise _ufs_mtk_clk_scale()
silently becomes a no-op and neither switches ufs_sel nor updates
dvfsrc-vcore when called from devfreq scaling, suspend/resume, or
ufs_mtk_fix_clock_scaling().

Only require clki (ufs_sel) in _ufs_mtk_clk_scale(), and gate
clk_fde_scale on fde_clki being non-NULL alongside its min/max parents
so platforms that do not use FDE scaling can omit the ufs_fde clock
settings.

Fixes: 5e5976f5242d ("scsi: ufs: host: mediatek: Support FDE (AES) clock scaling")
Signed-off-by: Ilia Snezhkov <iasnezhkov@gmail.com>
Reviewed-by: Peter Wang <peter.wang@mediatek.com>
---
Changes since v3:
- Collected Reviewed-by from Peter Wang.
- Rebased onto linux-next (no code changes).

Changes since v2:
- Rewrote the commit message per Peter Wang's review: dropped the MT6789
  DT example (mainline ufs_mtk_fix_clock_scaling() disables clock scaling
  below UFS 4.0) and explained that omitting ufs_fde removes the need for
  dummy identical ufs_fde_min_src/ufs_fde_max_src DT entries.
- Rebased onto linux-next (no code changes).

Changes since v1:
- Moved AI coding assistant note below ---.
- Found on hardware and drafted with an AI coding assistant.

 drivers/ufs/host/ufs-mediatek.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/ufs/host/ufs-mediatek.c b/drivers/ufs/host/ufs-mediatek.c
index 4ba071e..a7981a3 100644
--- a/drivers/ufs/host/ufs-mediatek.c
+++ b/drivers/ufs/host/ufs-mediatek.c
@@ -2077,7 +2077,7 @@ static void _ufs_mtk_clk_scale(struct ufs_hba *hba, bool scale_up)
 	if (!hba->clk_scaling.is_initialized)
 		return;
 
-	if (!clki || !fde_clki)
+	if (!clki)
 		return;
 
 	reg = host->mclk.reg_vcore;
@@ -2085,7 +2085,7 @@ static void _ufs_mtk_clk_scale(struct ufs_hba *hba, bool scale_up)
 	if (reg && volt != 0)
 		clk_bind_vcore = true;
 
-	if (mclk->ufs_fde_max_clki && mclk->ufs_fde_min_clki)
+	if (fde_clki && mclk->ufs_fde_max_clki && mclk->ufs_fde_min_clki)
 		clk_fde_scale = true;
 
 	ret = clk_prepare_enable(clki->clk);
-- 
2.54.0 (Apple Git-157)



