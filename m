Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796034856;
	b=Z2B97fT8PlzK96El3ZJzb49d+08RWHdMgNYyqA4wkvKoKt93tJXRBigo8aVK5BRn3T6Z
	 hXGUHduSVknJJB3XiOZb1a9x1577lB5JjgDCO43YIZ6EjGFLXnKXeYnFx3FYlru+PCjGG
	 cWCc5ZT1CROQr5IzzOEPXapaRb2BJa1mU+JJnF8jyZRD423sEG10Mi2oIiEHlWGNyUZX5
	 l697Ss8LTYcaitiDSeiujIdzcE8BLtJn5B8B3JeIdHx27zHpnAxYWcePHdTOiPCToTGm5
	 80ROuCUBTX2FOtYoYxg2gXKBkIkFP4U1FeDdyenhongk6tWF+HRJcsluv0vbpaoUeWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796034856;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Cgun0u7EsxTDrNZIz+6GF7K5Oq9cxZLLhNpuZZD9U8k=;
	b=IQ3bgukVkaP3Ba/bQeBmz1gCdYnrWCwlVDpwErYlEu3JuzrrBuchDqWembpw4M+bDD81
	 Nif7JRM7q50XyxlRSkl5X7or1e/xLATnfXZSgN/Yq3ev75WMr1DxrVxfjMse09bfCnBsa
	 VRJrXPHMTTbzXH+lesp0ZCKvPp65JZsTHFrBiyhUcmaqV+5eKrXfcNc8LusKuH+RaP7+B
	 ZOKDZTSyByERZm0sbQ9kUyLYH+gt5bN/HEkC4Zpz5BGXTPYBgzNFLzPHwHuN0R5hbKUt+
	 mUmhwtz47C7fitGowI/vqnWncbgFARY7sVw2Cotz+AYcnq2nvwptRQ53tZCR/8i2MEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SgM0BEPB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 796E2606A320;
	Mon, 30 Nov 2026 10:34:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SgM0BEPB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796034855;
	b=iwqfe7lk4xFnPj6NwDKrfhV6moEYL3S9zM2g90D2OS/3N8AC2Wpzaj3vGWq7ZfRQsmIF
	 iIfNulOqaL+MyIa1OVviHIrQhdBp6JHbHJxADTGn14jNX65/AyAfLljByfsAXxHalDa6/
	 j/WpGdPxBp27sDxeh1+gUw5jaHWZC2gNSbvlWLDoUiAhNuwLUdcYWj1NFBS9DVdfhO2tZ
	 Zx5xYSwvpM3AO63yKnNKzVEyvKUrQGE3ZtUVzHkERFUv4bOdkOUiYlxclzZIcDkxkJM7Y
	 9jZ+/iDY4klM9UZ3HAvjb176MuAw4J00yJA+ro4to1oyIG9dcRCV7qwf1IKZr5lPcMg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796034855;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Cgun0u7EsxTDrNZIz+6GF7K5Oq9cxZLLhNpuZZD9U8k=;
	b=KW4ArCAmLd+G+1dnonu6w7W/kW8H98TuMo77JMwMm7mQ9k9vuDbtuM9aujCWXaaguKWU
	 Y44pDTxg8GobXoC89vCE2rljhn8cLq5ayr3foxtfDItMbS9AyCXrZ7QzBPDMXF8tN2pxB
	 eBIpOnPEUJj+T81rnDQdXpzTgGrSP/efUe05PZSehxf+RE3uKFTodwfgMZUS5hGaOpuOf
	 qXoD+Nxk6/+RYbYsitF4eh+X2+lBHiWBXXSmcH3liwHpoNMDso4yXj8CJpUNVXN8ryJq6
	 ne3verjro/1t4jlhnuxwff+i2cqfvUQzjT3RNn3rQbT4u+XeLVRuYLq7R+ZcmBxJjHA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 00D8C1F00898;
	Mon, 30 Nov 2026 10:34:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796034855;
	bh=Cgun0u7EsxTDrNZIz+6GF7K5Oq9cxZLLhNpuZZD9U8k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=SgM0BEPBGTlN3MET+B4mpyY7ktH61KWlHJpMuo8nvEp7frHtErLpZxbL8rEBrHueQ
	 973PLaziWJZO6muU2LAF/U78Vzxy+EBYazbYVjMG8+RdvAqX+3J9BV2SLm0FM5bnoc
	 ttnTNnGt9t9jNiZUqt3O+ofMuJyF/UZnq9t/qtGZKmWtqC91lZGvpQgtWNfSKi954A
	 11ixyqYpC6qj71foTWN452z2/2oNslQwXrIqqSIqS4EIujBcq1VadTm5QERJNz2obr
	 qv2rLTpoDc1SF69LfycOHcl/rrWOySbHLupSYlSkXjZOeLDOGsKalAsNPwxxrWporn
	 ubSQI+YifAL+w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7F7DF4E7A8;
	Mon, 30 Nov 2026 10:34:09 +0000 (UTC)
From: Ilia Snezhkov via B4 Relay <devnull+iasnezhkov.gmail.com@kernel.org>
To: peter.wang@mediatek.com, stanley.chu@mediatek.com, 
 martin.petersen@oracle.com, James.Bottomley@HansenPartnership.com
Cc: matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
 louisalexis.eyraud@collabora.com, linux-scsi@vger.kernel.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org
Subject: [PATCH v3 1/3] scsi: ufs: mediatek: skip PA_TXHSADAPTTYPE on
 pre-UniPro-1.8 hosts
Date: Mon, 30 Nov 2026 10:34:07 +0000
Message-Id: <20261130103406.96018-2-iasnezhkov@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796034847; l=2703;
 i=iasnezhkov@gmail.com; s=mindone2026; h=from:subject:message-id;
 bh=1or1bAXcxKPp0VXzvKknbZWk8ZblkXdiVsnwjxe9C2I=;
 b=g50lfYg5dF3IjHrD0DBdBgMy9KrMflZAiaQUw+tISsaCzR9ZyGNIdfR75DWWEZjh7c7ITurNM
 +DZomKS+cvFBlF1GmRQEBuzcKj6oIAhBtHruoGccClfR5WC2zgZaDYN
X-Developer-Key: i=iasnezhkov@gmail.com; a=ed25519;
 pk=hQgXfiWi4ukk2jh4BHu1vRVhg9BUivo//AFp50AKMag=
X-Endpoint-Received: by B4 Relay for iasnezhkov@gmail.com/mindone2026 with
 auth_id=1643
X-Original-From: Ilia Snezhkov <iasnezhkov@gmail.com>
Reply-To: iasnezhkov@gmail.com
Content-Transfer-Encoding: 7bit

From: Ilia Snezhkov <iasnezhkov@gmail.com>

ufs_mtk_pre_pwr_change() calls ufshcd_dme_configure_adapt() on every
power mode change, which writes PA_TXHSADAPTTYPE (0x15d4) even when
passing PA_NO_ADAPT. PA_TXHSADAPTTYPE was introduced in UniPro 1.8, and
ufs_mtk_get_controller_version() sets host->hw_ver.major = 3 only when
PA_LOCALVERINFO >= UFS_UNIPRO_VER_1_8 (leaving older hosts at major = 2).

On pre-UniPro-1.8 MediaTek hosts such as MT6789 (UFS 2.2, HS-G3 rate B),
the DME write fails on every gear change with
"dme-set: attr-id 0x15d4 val 0x3 failed 0 retries". While mainline
ufshcd_change_power_mode() ignores the PRE_CHANGE return value after
commit d3eba21c7170 ("scsi: ufs: core: Introduce a new ufshcd vops
negotiate_pwr_mode()"), older stable kernels still discard the
negotiated parameters on PRE_CHANGE failure, and mainline still emits
spurious DME-SET errors on every power-mode transition.

Return early from ufs_mtk_pre_pwr_change() when host->hw_ver.major < 3
so pre-UniPro-1.8 hosts do not write PA_TXHSADAPTTYPE, and simplify the
remaining major >= 3 branch.

Fixes: 7212d624f863 ("scsi: ufs: host: mediatek: Fix PWM mode switch issue")
Signed-off-by: Ilia Snezhkov <iasnezhkov@gmail.com>
Reviewed-by: Peter Wang <peter.wang@mediatek.com>
---
Changes since v2:
- Collected Reviewed-by from Peter Wang.
- Rebased onto linux-next (no code changes).

Changes since v1:
- Corrected Fixes tag from e1e25d1b8996 to 7212d624f863.
- Updated commit description for mainline post-d3eba21c7170 behavior.
- Found on hardware and drafted with an AI coding assistant.

 drivers/ufs/host/ufs-mediatek.c | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/drivers/ufs/host/ufs-mediatek.c b/drivers/ufs/host/ufs-mediatek.c
index 338a1cc..4ba071e 100644
--- a/drivers/ufs/host/ufs-mediatek.c
+++ b/drivers/ufs/host/ufs-mediatek.c
@@ -1486,21 +1486,18 @@ static int ufs_mtk_pre_pwr_change(struct ufs_hba *hba,
 		return ret;
 	}
 
+	if (host->hw_ver.major < 3)
+		return ret;
+
 	if (dev_req_params->pwr_rx == FAST_MODE ||
 	    dev_req_params->pwr_rx == FASTAUTO_MODE) {
-		if (host->hw_ver.major >= 3) {
-			ret = ufshcd_dme_configure_adapt(hba,
-						   dev_req_params->gear_tx,
-						   PA_INITIAL_ADAPT);
-		} else {
-			ret = ufshcd_dme_configure_adapt(hba,
-				   dev_req_params->gear_tx,
-				   PA_NO_ADAPT);
-		}
+		ret = ufshcd_dme_configure_adapt(hba,
+						 dev_req_params->gear_tx,
+						 PA_INITIAL_ADAPT);
 	} else {
 		ret = ufshcd_dme_configure_adapt(hba,
-			   dev_req_params->gear_tx,
-			   PA_NO_ADAPT);
+						 dev_req_params->gear_tx,
+						 PA_NO_ADAPT);
 	}
 
 	return ret;
-- 
2.54.0 (Apple Git-157)



