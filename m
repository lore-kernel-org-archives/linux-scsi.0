Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627404;
	b=ooIS2NZCCuhXNMH4fwy3IbECUmsuH36Gbd9OCqP5yaJWIckdCeVgBhqBbM5L4P0y05Dh
	 nSI9TQ5LKxXoJMknOKk+Faj6ueePlc7oW24OVFeqB/NljWi/HrF1qBlr28mg8ImFxNgJU
	 rpsybtiVRZVvrCbX+coYH/rCP+yTfT6/sEC+UK6M3A/38+7QLo526jyoRaZfNMDyD4At9
	 KQFvBF3SBAuxJgGNWByFw1eU0NAgVQl+IRYSPR2cDmI3ksLNBhVyBZBAF8lqlSdQmOJ67
	 1B9kj3s0UUmgWyKkNFV2vWSq7RUVwG8UCgO1vDDo238AN77qBW6xyKIkzmW/ZD22g2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=aLFEs54rY8aS9Q09l4f+zyuSHQ8G8NxIxq114sTNVS8=;
	b=zuVC0ghW7NLF37ntQt3BzDv1uYT7WMh8hktIUcqcr7wobOso5UE5e8zMmgVzd+q5lwGv
	 rgO2zhF89EKv7YV9hOswN4yUxyR5K6rs5sruRunLW5UoBxm485xTrOjmsz0sdNs33VSNF
	 TQEJZN0XGvpFsTMqNa+93Y8BtLnovRsLrjaN3CodFi3AyEjucLmbM2v48DXcSxf4F7H9k
	 WOLzcjyBs1iPFfVGqGqq7lm+u7LCC4qHqKfh9CD8kl3Kdi5RlZfF8ICfyrZzP5GBql104
	 iErAnWgsGCXsM+rjtZDkqTisvy9xmZL4m/fBxnAkjd8/ULUzVo5ajUc6tQrHAzUtmXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JLQlCGJ9;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7DCA606A69F
	for <linux-scsi@vger.kernel.org>; Wed, 30 Dec 2026 10:43:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7DCA606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=JLQlCGJ9
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c598e30a5a8so1003912466b.2
        for <linux-scsi@vger.kernel.org>; Wed, 30 Dec 2026 02:43:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627402; x=1799232202; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aLFEs54rY8aS9Q09l4f+zyuSHQ8G8NxIxq114sTNVS8=;
        b=JLQlCGJ9Xp8RytBqoWyLU1GoOJF6h4bVA0N8c9/fJ5iC6fqK8/l1cmmPWAmHOZBLWF
         SVWTiUqdUqKlEy42UVC/eCPw0BRa+9y2JT38CVghu6iJ0CD03MlOmD9geYxC43haCrA5
         9B/3AjwQJKOdgLHF+q6dL2Mb8rcZfHLgzqtNe+sq8Vk6qksbrLL6ilZKn77Z3amXv0tR
         gghXeZ8bjSkqYHV/nxx/e2e92Dc//BaE0E7Sj7PccN0Bh51EUkgNOVFXX88B1QRrf0Ew
         MGae5Ghbq0qMHzLsQi9io4hejcCUVeDY1oijVH3/G1FMUMo0hPbMElhbjPqum7fB7NVG
         Y7nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627402; x=1799232202;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aLFEs54rY8aS9Q09l4f+zyuSHQ8G8NxIxq114sTNVS8=;
        b=tqc1Ke01gCPz0wUg5L1ro5T4dwqPfE1u/NeD2pmjKrz/SM4KTnEmtxjwL10uDwKB9L
         UpTIGvwc729E63hojW3ffWOpV3Nh8oTwxZwEkm21BytimckEeuUmtxW5kLO/VFw3Y0zG
         vFZAtpkGc7b+DLfj3AVlurBdQ2jfRxrHNwYHM2vcvT+Ch8rZTbqQBVAE9Ew7xI0gqwQg
         BTVRWP5YHCq8W1+KMhWsoca7IbJ5AN657rf5+RRkbKAM7rgjHsL9QKjLNLZ9IZXlcWvO
         gDVYciB8A9DkYidXLUnmugpHw2XBnA1Pw/q14DpfPtV5475GMxN/K/4/2+NRszAYwXnM
         Lv6g==
X-Forwarded-Encrypted: i=1; AL+hErG8mpB9yyi9JvEqL+qGFRKNz1qhZl95NSohtb59fT0Xxa/dFiijyw9ED1OqCa2ljB0xzN9AGexGHPHr@vger.kernel.org
X-Gm-Message-State: AB4q+uHDu4AW1EyRlGgs4xMV8PoA/lHDkac6FEY1o8raDFjt9dAnP5vc
	oQc2vkURHshYMskM+YFmCzzMJz29ZbaECYgreKN4T0d/444ilzWrRdszeuSkowSX1Vo=
X-Gm-Gg: AZFdTZdnkNdesIXEDOrZ4gesFqT3Kjn/GfynfiM7HkgSU1J/sRtAx8TVgvkAPo3MZAV
	rgKvttqFRLdAK/Z0EN+rQRa4sfFvme6Q6c4D3Dm18On5jiZ+nMvv6c5q+JTQmQMDLFbhpZoo3PB
	fjasq3s4pR61dXT/XMguzCTQ75lR2TvB4RGcTWgnIBd2pTqEwySNwPs9HdYNFrt9z7yQlHnPBHm
	SFwdMbw09xvrnQd8x147z+HnlA6bPL6+85EoPFeWe+CEITRQDtjBhkOroAWfXqw+Vvox3ZyD+ox
	dBH2ZuhrkFarYSp++uWmyBAx5WCVOS5OvZWQ2mqG5WsZEfAcm8bqxiFTeQVc8571XH5xyXWL9Vm
	JW/Z8UAhs5/QbK8euxfe9lT5JUUWo9XEn8BT2IfxTGWQ7HG047YDsCqNky6Zl+eu7C5cZR8G12a
	0saw858oZkgyRGOrhtQloxWLf/eFAed+TkLkTMtwmzH+GdSujUfxsnNeTvPD1XXyTWwGokjgeND
	o8dJ5x8mGUUlLk2PBL305bPRKKdKEMt3FCApzEijKCoNSn99AvoXAY4HRVCWGL9Pi3LjCGFLE57
	tiutpW2NjZ/SeyhmwvPUw8BezPif5oFVQKiEPzvzmyc6KhYIw2XUsAejFAFwa4feLGHuL6MYrxX
	jCkcTZEPsZzWbuxV2zd1MPYNMyXGPp35ypVBUnWA=
X-Received: by 2002:a17:906:c10b:b0:c55:ce7f:e2f7 with SMTP id a640c23a62f3a-c59ea7ef541mr1582266966b.13.1798627402204;
        Wed, 30 Dec 2026 02:43:22 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376ddsm939430466b.55.2026.12.30.02.43.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:43:21 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:43:20 +0000
Subject: [PATCH v2 15/15] scsi: ufs: dwc-google: enable AH8 controller
 power gating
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261230-blazer-ufs-v2-15-e7a333deffb9@linaro.org>
References: <20261230-blazer-ufs-v2-0-e7a333deffb9@linaro.org>
In-Reply-To: <20261230-blazer-ufs-v2-0-e7a333deffb9@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 google-soc@lists.linux.dev, linux-scsi@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

Enable host controller power gating during Auto-Hibern8 on Tensor G5 by
setting LP_AH8_POWER_GATING_EN in REG_BUSTHRTL.

Because controller power gating in Hibern8 loses submission queue
runtime state, Auto-Hibern8 must stay disabled while stopping a
submission queue to abort a command. UFSHCD_QUIRK_AH8_BREAKS_SQ_ABORT
is already set.

Keep LP_POWER_GATING_EN cleared, as controller power gating during
software-initiated Hibern8 can cause controller register reads to time
out on the interconnect.

Keep M-PHY power gating (MPHY_CBULPH8) cleared as well. M-PHY power
gating discards bootloader CDR gain settings and this driver does not
redo M-PHY initialization yet, so enabling it can stall subsequent power
mode changes on host reset or error recovery.

Reviewed-by: Bart Van Assche <bvanassche@acm.org>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/host/ufs-dwc-google.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/ufs/host/ufs-dwc-google.c b/drivers/ufs/host/ufs-dwc-google.c
index bba31304ff62..c91279a1b07f 100644
--- a/drivers/ufs/host/ufs-dwc-google.c
+++ b/drivers/ufs/host/ufs-dwc-google.c
@@ -432,8 +432,14 @@ static int ufs_dwc_google_link_startup_post(struct ufs_hba *hba)
 	if (ret)
 		return ret;
 
+	/*
+	 * Power gate the controller in Auto-Hibern8 only. Power gating during
+	 * software-initiated Hibern8 can cause controller register reads to
+	 * time out on the interconnect.
+	 */
 	val = ufshcd_readl(hba, REG_BUSTHRTL);
-	val &= ~(LP_AH8_POWER_GATING_EN | LP_POWER_GATING_EN);
+	val |= LP_AH8_POWER_GATING_EN;
+	val &= ~LP_POWER_GATING_EN;
 	ufshcd_writel(hba, val, REG_BUSTHRTL);
 
 	/*

-- 
2.98.0.rc2.307.g244b56dba8-goog

