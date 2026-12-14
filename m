Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253385;
	b=e/54asA+MywBoXTQvN2PMOyn9t1zZPltfApiOl5Yijw+yW95s7VDO6S98osk8kOP8itg
	 rbHyMCsa1A7Hk+i9c8gyOU7reMUmiD8FQXiV8bddWOsI+VTgLx1VPtbvZzAyez8JodL8J
	 R+h8Ix64BwnXyuEbvx70apbA2DNbMVVvlLRJ4jdigbEriyY4uuKiKSx/tXpq/hSOfeBd4
	 pRPzIyt+b1AJp+8sLAJe7cB0LtFOUSCFp9L8QcnnfM/eWeFpRrW8nEW0OM+eDiPll7i2V
	 zysW5d4OMyQKjXxhbd8puX2JxWGAZs6wKU83hN5WtnM6/aOLkMsv21w6bjxm1t2dhQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=m8oca88Z9NkBI+3hG8HioFNNduzny7KVpwkmb2XyUSk=;
	b=U4jVQusXCloEOw1TlA2vUM+SBY65ufV2HIlL+PMrbxbi1hatpgYl+64gkwff1G+AYWi3
	 KvmmFbqyMCIAAh/gjAypHwTAH/3SVAxl2+BirQzifVwQW+REIli6p9pdU7CQoACqGJqxV
	 2qTUwN0HjB5PJ94kASOp4Lc4d14cOPbFCxZoV/lpa05TuWNR3LfDSGgCt7PrCNRICNiQZ
	 0XoHT9Gzi4InI/1HjNz+kjETbEJ+Lc2FO9ARaD9Rn+7VRQcP247CfguK2zSXO+Fb5NckC
	 766kCsp381LvQA327hhv/XM2WY3mVXvOH7qEeXEK9/+AUMwRHd4s1pwBUmUozxF3K9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KZ4IfY2f;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C8A3606A688
	for <linux-scsi@vger.kernel.org>; Mon, 14 Dec 2026 13:03:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C8A3606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KZ4IfY2f
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8dfd285e3b9so1716532b3a.1
        for <linux-scsi@vger.kernel.org>; Mon, 14 Dec 2026 05:03:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797253384; x=1797858184; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m8oca88Z9NkBI+3hG8HioFNNduzny7KVpwkmb2XyUSk=;
        b=KZ4IfY2fX3xfd7Vh5XLoNMlGMvfq+pC27xWXiKw+eVYMozQ4z4c8FyHQOUr2kur5mc
         hvrLe8eq9MqWxCe7fSCQXxjIEmaCEonQlP0WaL5qXNBx2ZUV0kARMUJ39R1NKyzWthQr
         +nUxreJL3NmFvXyfQostox2A9ZW++DMtm3JrVXmVnQE+PclMObALPVquxPm8EvECXdJo
         jB7rF03hVGegPkSCiVWE6ecYA82BWrWsJAv4rpG6Y74Zld9CZ5yp/LxeV84GvqO6kFPC
         nvOuVi2RhyED9ZzDpSX0cABUUE8x1ICt2u/pM8JkYoNOjLxa/pX9pmM2pmqvo8aKaPin
         s0jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253384; x=1797858184;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m8oca88Z9NkBI+3hG8HioFNNduzny7KVpwkmb2XyUSk=;
        b=rwR6gwPt+PgjaRR2bBDi2O+X/kh29VTl4srW11tptJsAsLEAYoSBWhFHDSe3V96Nll
         GpaKbzReYUVGqYWxwQ7PKA9HO3CMDB5JzVyy2k6o+1nvvSoVkGIzIuz+Cydw7rcBOIXT
         IBpfGNL6e3otwto1SYYAHrG1QB83d9KabnqoY66uZ95YKe8X2WaAqhM7wEPmY8S2ED1f
         O5Y4mGnbL0waZwIYU3AyyldMOUAxijj9g+8gh5k7sUNTRbepmauJkqDpPR9z9l8TckbQ
         pHhJAaxwrJuwWzgGuFUgTxUrnZFP6dxza6emVJYUJSvq5TWeeGN8zhSRsntmn8J1W4x5
         ADkA==
X-Forwarded-Encrypted: i=1; AL+hErHXAqozxHWzvJsC4HoY5pCn1ioBQVRzGoxV8jV94VY8EM7iYkizptKi3M6CaHp6SpJJXpHjf91rsQ1n@vger.kernel.org
X-Gm-Message-State: AB4q+uGaNURSkDOGkcBtN5YZ7Z0PwW+AdkdTl/dI/J/k0lu8LRTo6ZwT
	KKlMxV/WtlvoDxGdiRsNAwcHaHe+qad1aYr2GDPlUF0IvKmfiaZ7EVR/
X-Gm-Gg: AZFdTZfokzUtlCtTxVdYiTBU3SZBerh9m/x6bkBfDPjw9u1tbCQkAlQBxhtQ6isaCHY
	H/nZ/6TaeMVNPpu2baRYPDLU3+LKu2FfKszHMe3CvEJHLQFiYuWz0F6iEpCfpNBg6gEAYYsfg/Q
	KaJp4CwZRkku0mG/YjnDhBQAsidrQnGpPveaNOwxx8BkN7M9fVMRAK4arNUE391+/L6Ddp7qNEY
	n+zHOE+4sj2ApmvbqWshmNDkGZa1x7e3fr64ZlS00gF+Qov/APyshYBh9q3Y8NIkbfeytOrp6xG
	Wi3SInzrUGUlzHEbw9Txg2klKiv7lQQOU9FCRi59cOmCHo6EjyJEB6XL3JOguXbwEEEQ2j5LokE
	zJDXUoZS0Pt0ySvwFUuhqWS7mzzPgHOTXAwvD7X11N+Sa8oOp7KtKRbLnbyVJy25huClnWWTdgb
	3CrSW35eLlykrXO9TwJoOp3+FAgk5EiOVrTc1OYrMYZ5uxmnML7DNBeFqPh5uHLGDrKedKXA9/o
	xJ7ezF/t8zZ3wDGxbJ56ATyyJwdsR7Fb6IEEFR0Bgghiy+8ZW4bIsiEY4X26hq751iQAS9Hp1C0
	qiZ/IbyR/GT8wwsHY+lptAuTuj8=
X-Received: by 2002:a17:90b:54d0:b0:3b5:5c8a:985e with SMTP id 98e67ed59e1d1-3b8e07529b4mr5561158a91.63.1797253383404;
        Mon, 14 Dec 2026 05:03:03 -0800 (PST)
Received: from [127.0.1.1] ([182.220.65.167])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307863fsm43667745ad.18.2026.12.14.05.03.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:03:02 -0800 (PST)
From: Chanho Park <parkch98@gmail.com>
Date: Mon, 14 Dec 2026 22:02:47 +0900
Subject: [PATCH 2/6] scsi: ufs: exynos: Read lane counts before Auto v9 PCS
 setup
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-exynosautov9-ufs-host-v1-2-e191348a384b@gmail.com>
References: <20261214-exynosautov9-ufs-host-v1-0-e191348a384b@gmail.com>
In-Reply-To: <20261214-exynosautov9-ufs-host-v1-0-e191348a384b@gmail.com>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, Bart Van Assche <bvanassche@acm.org>, 
 linux-scsi@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Chanho Park <parkch98@gmail.com>
X-Mailer: b4 0.16.0

The v9 pre-link callback now runs before PHY initialization. On the
first link startup both cached lane counts are still zero, so PCS
programming skips every lane.

Read the available RX and TX counts before the v9 lane loops and
reuse them when setting the PHY bus width. Publish both counts only
after both reads succeed and the values fit the UniPro lane range.

Fixes: 3d101165e723 ("scsi: ufs: exynos: Ensure pre_link() executes before exynos_ufs_phy_init()")
Signed-off-by: Chanho Park <parkch98@gmail.com>
---
 drivers/ufs/host/ufs-exynos.c | 48 +++++++++++++++++++++++++++++++++----------
 1 file changed, 37 insertions(+), 11 deletions(-)

diff --git a/drivers/ufs/host/ufs-exynos.c b/drivers/ufs/host/ufs-exynos.c
index 3c2ed9b67e80..8883dab17a7a 100644
--- a/drivers/ufs/host/ufs-exynos.c
+++ b/drivers/ufs/host/ufs-exynos.c
@@ -267,12 +267,44 @@ static u32 get_mclk_period_unipro_18(struct exynos_ufs *ufs)
 	return div_u64(16ULL * NSEC_PER_SEC, ufs->mclk_rate);
 }
 
+static int exynos_ufs_get_available_lanes(struct exynos_ufs *ufs)
+{
+	struct ufs_hba *hba = ufs->hba;
+	u32 rx, tx;
+	int ret;
+
+	if (ufs->avail_ln_rx && ufs->avail_ln_tx)
+		return 0;
+
+	ret = ufshcd_dme_get(hba, UIC_ARG_MIB(PA_AVAILRXDATALANES), &rx);
+	if (ret)
+		return ret;
+
+	ret = ufshcd_dme_get(hba, UIC_ARG_MIB(PA_AVAILTXDATALANES), &tx);
+	if (ret)
+		return ret;
+
+	if (!rx || rx > PA_MAXDATALANES || !tx || tx > PA_MAXDATALANES) {
+		dev_err(hba->dev, "invalid available lanes (rx:%u, tx:%u)\n", rx, tx);
+		return -EINVAL;
+	}
+
+	WARN(rx != tx, "available data lane is not equal(rx:%u, tx:%u)\n", rx, tx);
+	ufs->avail_ln_rx = rx;
+	ufs->avail_ln_tx = tx;
+	return 0;
+}
+
 static int exynosauto_ufs_pre_link(struct exynos_ufs *ufs)
 {
 	struct ufs_hba *hba = ufs->hba;
-	int i;
+	int i, ret;
 	u32 tx_line_reset_period, rx_line_reset_period;
 
+	ret = exynos_ufs_get_available_lanes(ufs);
+	if (ret)
+		return ret;
+
 	rx_line_reset_period = (RX_LINE_RESET_TIME * ufs->mclk_rate) / NSEC_PER_MSEC;
 	tx_line_reset_period = (TX_LINE_RESET_TIME * ufs->mclk_rate) / NSEC_PER_MSEC;
 
@@ -1035,17 +1067,11 @@ static int exynos_ufs_phy_init(struct exynos_ufs *ufs)
 {
 	struct ufs_hba *hba = ufs->hba;
 	struct phy *generic_phy = ufs->phy;
-	int ret = 0;
+	int ret;
 
-	if (ufs->avail_ln_rx == 0 || ufs->avail_ln_tx == 0) {
-		ufshcd_dme_get(hba, UIC_ARG_MIB(PA_AVAILRXDATALANES),
-			&ufs->avail_ln_rx);
-		ufshcd_dme_get(hba, UIC_ARG_MIB(PA_AVAILTXDATALANES),
-			&ufs->avail_ln_tx);
-		WARN(ufs->avail_ln_rx != ufs->avail_ln_tx,
-			"available data lane is not equal(rx:%d, tx:%d)\n",
-			ufs->avail_ln_rx, ufs->avail_ln_tx);
-	}
+	ret = exynos_ufs_get_available_lanes(ufs);
+	if (ret)
+		return ret;
 
 	phy_set_bus_width(generic_phy, ufs->avail_ln_rx);
 

-- 
2.43.0

