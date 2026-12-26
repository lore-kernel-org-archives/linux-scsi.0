Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273156;
	b=QxyMh7grvcrMnPaq+UxRi0xElMn7ORVRuzPKsx3cTfPd0IzNJfuof/wNOCFoMGTFaSc1
	 nGUQYa+MUUnnfzD5d/UVCuoKqhTdHmO/VabJkjo86UJEFeFruv4xswHgS0mvHUnyklmoU
	 UIiIIS1gpFB58LzgaElwjQLq3gpy+2Zfl3IhB1yjnGnQTYTnZMmpJdsCmznpWJZPTEzKy
	 u2vTOvPvt4D75LiwpAg5R0L1GUDzQoYu2pFzjR+IANJZS61AP674BezoU8wwAhZZQ6o2+
	 KsSBRSUzfb4hDHg2mJcX2SmqGuI6YO0JTUH4GgHDf9/Re9q+R61i9EN+EKQQ+mHkhcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=0VuOQSL263VSzD+FwqMNEef4NudviaY9w4Pg9QKX6j8=;
	b=Eb3zUZS3q91ZJYBV/wUBNq7cnlBAF82cqthTcRCmSjlb5inCdKjYzrKMqABn8ApFUvoj
	 uM2KhbVcrKXmtoe3/zVMGzgRI/RwacArX5ceVis+MTeprJLtsBVXmKKczY2HR3T7e5w2G
	 9B9ZyAIB1fyHD6q52lWZU03UjbEEbYqavIFkA4OGNYqP9vES8GesoiczcEnzPEayqmarD
	 ZWDRyM7xooi9z54S0rYsT1DHaYc2MLx0eak25xGQpHi3C12vvT4xJf2rADfLdAg5hfeAs
	 cR3ru+m7ETyTnd3iCptQiJXp/zZbhegS0K+6ebItAdbzLNr1yLELNcP0DIY+1DdA7pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TLK+2I58;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88848606A329
	for <linux-scsi@vger.kernel.org>; Sat, 26 Dec 2026 08:19:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88848606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TLK+2I58
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so4369683a12.1
        for <linux-scsi@vger.kernel.org>; Sat, 26 Dec 2026 00:19:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273155; x=1798877955; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0VuOQSL263VSzD+FwqMNEef4NudviaY9w4Pg9QKX6j8=;
        b=TLK+2I58U/ss2E9kRcsL+Qq/Os7fMZicxnxEv2yqXykf64UQTEO5Kz/8Aa9xoxdF9U
         I3C0NdygvVatGOV7D2Cr0w2RRGuViU9fPgRjk0JShZcjE6MLkgYc8qM1IYH6UwEE7bbn
         Faofgjw6wKk4FieiH63ZFhf4+laLSWt3RqSOCUIW5vnfHDb3Nr7vK0wyFa/zLy0FEEgZ
         vh85wyEQ3dkAiJ9eOaunqIw5a6YLHBPlWyzhOMekjwoOJDG0p7XsXioAUkYHoDcG0rth
         R6AHCno3+5ZLFdvLjs7EtJLH9Iyi3mWJ62frq//ch94NESQUCOcjmdqOW0qQu9XPVA4M
         de+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273155; x=1798877955;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0VuOQSL263VSzD+FwqMNEef4NudviaY9w4Pg9QKX6j8=;
        b=WrnkZbgbvYqh0j45femD/0NDDcP1r1FEuENC/cyoDtccNQktdKKeHy35ifYwMmai4H
         UTtj2MXghpa6SppPI9JERGDZvQAlDOle5w5Lewm0TKeoWC6Lp3cSBYmOOOBcOXTVKBOK
         7YQOSRd5OnXjS7+D8T3jwiaCHsbl9rVuYjcOB6py0lTmx3EsOkFFSHVplZPXbIf2D7ww
         Y8uH8iYZzSiudP3cOzL1yqRKtW6iQR/QdIEPZ0NqEPvhxKARWu7LrcZ1VUbiZVyO0g8a
         6uaUEjW7Y2J8koLcgQQUpgWxBy84qVjpwA/HsnBQQuaYJCndqzda3UocJlNNT9E7zQX6
         cPTA==
X-Forwarded-Encrypted: i=1; AL+hErGM0Gd9Pd+WBSn2BoKIpPEEjRzAiHfSD4G0jtBwgpBsy1GfQTWNEJod2WMhOLyI9IVPKqjASlBVAG/7@vger.kernel.org
X-Gm-Message-State: AB4q+uGe6TpskRTtY4lFIgv2OvH/HVOcV5egoh7pMeoBoU8ejTSNnlRm
	vYBmmpCRS9vWNlEV8FO5MTdTwcUdX+U+RrLDgh3OcJa9rOL1WU45Njgy1GS0C/FlNcVBzrMVQ15
	jZyhBqsI=
X-Gm-Gg: AZFdTZdLcAxpfM23MUqvKKyDcctu+wdriiuDjhOFnkf8v6b4JbovrSXN421W8UTL9/F
	ToGGebGYjIidiDUpDEXJ30tKHEObro48VJWFtFTW0S4Pc4r1seuepUzvOY698uW4viK+4+KzfxB
	7s+9srylt/LUjuW9FKVvIdA1nsECy2gmh4pMSgao5R7TDvgNwtHoRQyHONvPjyXy6PU5LFIXiIj
	eSiGnLxUgndRncD4UgtEgYkIF8VRi/iGdYFmDb0rDpV+7eSId5myf2IphnhLbcSaj1JWjf7hQ8P
	+AVfGam/Hy76d8QrYS2lvtx216P5y53efXRR/E7P6d9GbfYpChSW9tNkcGL/qEmAZ5A1AikT8zy
	2coEmKur5HwCSy3pEmULzjtD2LGU+wKCKTNjfPlHEeiNdFaqIh4ExXyz7TqyaLMECGhlbQkJun7
	kJemEBZCdVf45iRvlbO9pWpXqlMDjrRL/NKQfXq9FZBgm6VPUS3FMXTHFfNjhmWFrgB6rppF+CA
	trdOVuxd/fJa2fYb4VFZ3pgYuMLOhHN38TUl6vLH+fH4Cvn9Ueyv/yVZEQHWpy/QDNw9igfcfse
	RDk9WOj9GrBskBAt/LggGQZodGZ/fW69bR9fY0dB+QXkcrxO9dBVTKb2Lro/7r5TWrBydgd66un
	E4aTsMoWW7H0/JA+4hQ7ZN6+QJMpaUgTmlHRdYN4=
X-Received: by 2002:a05:6402:a552:20b0:6d3:78fb:1967 with SMTP id 4fb4d7f45d1cf-6d378fb1ed3mr5560664a12.2.1798273154965;
        Sat, 26 Dec 2026 00:19:14 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm3257975a12.22.2026.12.26.00.19.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:13 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:19:01 +0000
Subject: [PATCH 03/15] scsi: ufs: core: mask MCQ IAG interrupt with quirk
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
Message-Id: <20261226-blazer-ufs-v1-3-b40144510d55@linaro.org>
References: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
In-Reply-To: <20261226-blazer-ufs-v1-0-b40144510d55@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Pedro Sousa <pedrom.sousa@synopsys.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 google-soc@lists.linux.dev, linux-scsi@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

ufshcd_mcq_make_queues_operational() masks only MCQ_CQ_EVENT_STATUS when
UFSHCD_QUIRK_MCQ_BROKEN_INTR is set, leaving MCQ_IAG_EVENT_STATUS
enabled on the legacy UFSHCI interrupt line.

Commit 98eff361647e ("scsi: ufs: core: Handle MCQ IAG events") added
MCQ_IAG_EVENT_STATUS to UFSHCD_ENABLE_MCQ_INTRS without updating the
UFSHCD_QUIRK_MCQ_BROKEN_INTR mask. Because ufshcd_config_mcq() calls
ufshcd_mcq_make_queues_operational() after vops->config_esi(), hosts
that route completions to dedicated per-queue wired IAG interrupts have
IAGES re-enabled on the main interrupt line, causing duplicate handling
on both lines.

Mask MCQ_IAG_EVENT_STATUS alongside MCQ_CQ_EVENT_STATUS when
UFSHCD_QUIRK_MCQ_BROKEN_INTR is set, and update the quirk comment.

Fixes: 98eff361647e ("scsi: ufs: core: Handle MCQ IAG events")
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufs-mcq.c | 2 +-
 include/ufs/ufshcd.h       | 5 +++--
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/ufs/core/ufs-mcq.c b/drivers/ufs/core/ufs-mcq.c
index 5d3b30a30b6d..0cabb07a1259 100644
--- a/drivers/ufs/core/ufs-mcq.c
+++ b/drivers/ufs/core/ufs-mcq.c
@@ -384,7 +384,7 @@ void ufshcd_mcq_make_queues_operational(struct ufs_hba *hba)
 	/* Enable required interrupts */
 	intrs = UFSHCD_ENABLE_MCQ_INTRS;
 	if (hba->quirks & UFSHCD_QUIRK_MCQ_BROKEN_INTR)
-		intrs &= ~MCQ_CQ_EVENT_STATUS;
+		intrs &= ~(MCQ_CQ_EVENT_STATUS | MCQ_IAG_EVENT_STATUS);
 	ufshcd_enable_intr(hba, intrs);
 
 	for (i = 0; i < hba->nr_hw_queues; i++) {
diff --git a/include/ufs/ufshcd.h b/include/ufs/ufshcd.h
index fda437491eaa..c0f99c08e072 100644
--- a/include/ufs/ufshcd.h
+++ b/include/ufs/ufshcd.h
@@ -764,8 +764,9 @@ enum ufshcd_quirks {
 
 	/*
 	 * Some host raises interrupt (per queue) in addition to
-	 * CQES (traditional) when ESI is disabled.
-	 * Enable this quirk will disable CQES and use per queue interrupt.
+	 * CQES/IAGES (traditional) when ESI is disabled.
+	 * Enabling this quirk disables CQES and IAGES and uses per-queue
+	 * interrupts.
 	 */
 	UFSHCD_QUIRK_MCQ_BROKEN_INTR			= 1 << 20,
 

-- 
2.98.0.rc2.307.g244b56dba8-goog

