Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627400;
	b=Jx1mZ1tGZSC0IQHjp7F+RHiWr6MreRJqFghgLmorGNOzzod61zdH6byeI/0yPQX35QrC
	 4ma7QtnSU6dlbAoeAYPFG0pG9IPNg0uqrLSylHlCe1z436CytB+QXlktfhXoo2nwYAUo0
	 KfSWdcdU96fB1TzVymxFZNWoAxTzLm/ai6wI5O0UQ1dHWjCGn5riZsu8Afykypa5SmLqy
	 2oxhGHRmtqTmaMcSYnnBI0gw6I44uSjW3qc6IG9RSWdbh+/tjMm4QIAACNQRbX/M0m1f6
	 F0PH8EQjBUbaSsDBfX3sE9nP8GoXiIPZ+FPQnHNrZYIDu/iiKwRMLY43XvssVSsuCsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=4Ow7bDR6BXKGgFyd1spNK1CBG/n6EnZBuyMLgMrAouQ=;
	b=CHANIXTvhMLEihNUBbHcHzOTqW02zYZaVBTKKL9Md0zfzTnbfSiZ8MktdMilAqCpfazp
	 WRfzGiarZXoDTGWo/n4iwFeFz3m361A8jmCuHqEHK2ao6A9u/ASaqn2eu3/mAgYvvUsM8
	 BglkriObD/R1lWTRtqSGdtpCZeg1aNVjz2aIb3MfbO9YGu9fcLgt4Ka1tuWtfX3SGVs58
	 ZuNUc0pUWxTISUW225sz7yorIaPXsRaDH3wTPUXeeAx1I0F1PG7hK8nTjP32+NFotUOIx
	 VoNvq9SElqdbkTHG1dRkJtPNQHltc37Nb3f66RwAhnFvhTuNpB6VAvEAtyRsLLR4zzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OirKfG4D;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAEB0606A69F
	for <linux-scsi@vger.kernel.org>; Wed, 30 Dec 2026 10:43:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAEB0606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=OirKfG4D
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c5a89895a31so92452666b.3
        for <linux-scsi@vger.kernel.org>; Wed, 30 Dec 2026 02:43:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627398; x=1799232198; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4Ow7bDR6BXKGgFyd1spNK1CBG/n6EnZBuyMLgMrAouQ=;
        b=OirKfG4D6uzZ32wOV0D6XFpoaKCwHBtxGx6jr6eq+2zVM6XTdILHlz/1LW0hTVPxk0
         QKK67AKboKtHqh+bUtsUz10QesK8NA0D+pEjaDCOV08IMZdUeu+b5JU6+C5VJBPAT6my
         rWOa8+EnFJ2qXIQvb0jdsNvnEm0DM1u7Zwg7BagdO66DxzI1icW37ARbOjMzuRqSSWe/
         Rx9CXrsUfI/X2uhzstOzFfyx2shIXEzJHkNBEOFX6ZCsrLYTGPsBwHrIJmqMrC68mgXo
         qj6TxiC1f3YvPi8L/S2weU6Nv5GfpP7wBg6Wb13F8c9R9JKeFv0j6u7lnPKQZ88fWCAN
         ux9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627398; x=1799232198;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4Ow7bDR6BXKGgFyd1spNK1CBG/n6EnZBuyMLgMrAouQ=;
        b=Hm1jNA11CSPa8XxtqD88K+KHMwvarj/vnRI51+iP0HcaCTnu805Vv05yrq5lDkV3PW
         3Lf26sFfZqBRs9qUS7qulUDsDWVcwxHAitEqNF67pTRgwljUuLJR085jVjeU/jR+A8E6
         wt80aXWy+rOQsLLuQmdh6eMvk6/xhXw1jIb3XoQkiE1Ob6BUHkpPibrvoOwLHHxu5x1k
         WGVqYxDfkRHTvQ1EZyQ0u6QY9jlGvfQLrB0GPMGHezUwMsKevE8eoV5yVnEcsiKmcmSb
         1ThgSQsER04B2I8xTw380l7rperPuESs/6WyL1pMzKwnopwORLNt2vBlXpQfPMDZNDgR
         O8Pg==
X-Forwarded-Encrypted: i=1; AL+hErE2qKgNxYqt4AIbvG54CkMg12S+YQod6XsDvA7Ih5nFjTah6nkdjV2QjjV8q3IuWgPH1CpIzUvyHW9u@vger.kernel.org
X-Gm-Message-State: AB4q+uF4G54qgjwML8kIbfQE9bz5pyYllT0PPiSU0AFH4vPgfIglit5t
	CI2XUi998J94iUcKoj9wsakaDWTAe9QyDyImhVNKZFeFm9d8kYiURmVJ4gE3cJKHG8k=
X-Gm-Gg: AZFdTZd8vZEdFH015x4g+3cLYu+46Z6BHcGWshmf7J5yMHF3Rge1e+0tFby+PyaOT7J
	FGw9gA6XcOTQR6JN/0D/mgeBIKkRvNORDq+usuhFaaSsYTQmfCnD9CWWwKHLj4vOCgHIi8tqPCg
	HSpqo4w+nnAGtsmMnz7OoNDJLHPc+YEuj+ZwkSaWfDgxyyT5vmMMk7Sg27lIlsRFN5KeQjnHt0N
	lS6Yb8TYqWubRgSO29oH3UUW43cPXbrrK9PbfW7qQ6DvEfj0rR14KDFc/FBt7UY0GzcSfc9MAlX
	+7lH/sSEz8OUcYJAbsaKuQzl3ttgke0OkFXx6A5FEXsujol8zeE/lwwxJmIXHemwjQzm23Wgltm
	ybm6V5wLWKoIbwlRNJGMZvJhbbtItTxDB3iaMy6Y2R5gbA/3C7rFX/xZdTkWy2RRjx37HMx1sro
	pnXN3NGSJUFVtoy3+W8uZMJHQA54I190POZidQMnh9f/CKLFZ8b6awpFqFUGkFJaq8Ra9r7OO8o
	ljTHcJEsiX3pZct7JAdj9zUASHEDuC5WatbMBUh8fJ5tRzwkQHN9w5LK6dXKYz0P+vaZg7+LoTy
	lK/tvQaHa3WDlTw49LAtV1OWjpkkLZMmgRrPkz4y1R4TFm00zo3QJBzvRMra1fNEX5LaTsyzK/R
	KwyPU/DglhR3Fwl/2IZXfqm0O2j+5e5vzZFL/JHXa
X-Received: by 2002:a17:907:3e9a:b0:c59:e0a0:54dd with SMTP id a640c23a62f3a-c59ea5e30cfmr1574136366b.7.1798627398359;
        Wed, 30 Dec 2026 02:43:18 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376ddsm939430466b.55.2026.12.30.02.43.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:43:18 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:43:12 +0000
Subject: [PATCH v2 07/15] scsi: ufs: core: add UFSHCD_QUIRK_AH8_BREAKS_DME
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
Message-Id: <20261230-blazer-ufs-v2-7-e7a333deffb9@linaro.org>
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
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Bart Van Assche <bvanassche@google.com>
X-Mailer: b4 0.15.2

From: Bart Van Assche <bvanassche@google.com>

When Auto-Hibern8 is enabled on affected controllers such as the Google
Tensor G5 UFS host controller, interrupting the sequence of UIC command
register writes can break the UIC (DME) command.

Add UFSHCD_QUIRK_AH8_BREAKS_DME and extract the four register writes in
ufshcd_dispatch_uic_cmd() into ufshcd_write_uic_cmd(), running them
inside scoped_guard(irqsave) when the quirk is set. Move
ufshcd_add_uic_command_trace() ahead of the register writes for all
hosts so tracing stays outside the interrupt-disabled section.

Signed-off-by: Bart Van Assche <bvanassche@google.com>
Co-developed-by: André Draszik <andre.draszik@linaro.org>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufshcd.c | 29 +++++++++++++++++++++--------
 include/ufs/ufshcd.h      |  7 +++++++
 2 files changed, 28 insertions(+), 8 deletions(-)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index 8a145c14a08e..cb4c114ae8b0 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -16,10 +16,12 @@
 #include <linux/bitfield.h>
 #include <linux/blk-pm.h>
 #include <linux/blkdev.h>
+#include <linux/cleanup.h>
 #include <linux/clk.h>
 #include <linux/delay.h>
 #include <linux/hex.h>
 #include <linux/interrupt.h>
+#include <linux/irqflags.h>
 #include <linux/module.h>
 #include <linux/pm_opp.h>
 #include <linux/regulator/consumer.h>
@@ -2594,6 +2596,19 @@ static inline u8 ufshcd_get_upmcrs(struct ufs_hba *hba)
 	return (ufshcd_readl(hba, REG_CONTROLLER_STATUS) >> 8) & 0x7;
 }
 
+static void ufshcd_write_uic_cmd(struct ufs_hba *hba,
+				 const struct uic_command *uic_cmd)
+{
+	/* Write Args */
+	ufshcd_writel(hba, uic_cmd->argument1, REG_UIC_COMMAND_ARG_1);
+	ufshcd_writel(hba, uic_cmd->argument2, REG_UIC_COMMAND_ARG_2);
+	ufshcd_writel(hba, uic_cmd->argument3, REG_UIC_COMMAND_ARG_3);
+
+	/* Write UIC Cmd */
+	ufshcd_writel(hba, uic_cmd->command & COMMAND_OPCODE_MASK,
+		      REG_UIC_COMMAND);
+}
+
 /**
  * ufshcd_dispatch_uic_cmd - Dispatch an UIC command to the Unipro layer
  * @hba: per adapter instance
@@ -2609,16 +2624,14 @@ ufshcd_dispatch_uic_cmd(struct ufs_hba *hba, struct uic_command *uic_cmd)
 
 	hba->active_uic_cmd = uic_cmd;
 
-	/* Write Args */
-	ufshcd_writel(hba, uic_cmd->argument1, REG_UIC_COMMAND_ARG_1);
-	ufshcd_writel(hba, uic_cmd->argument2, REG_UIC_COMMAND_ARG_2);
-	ufshcd_writel(hba, uic_cmd->argument3, REG_UIC_COMMAND_ARG_3);
-
 	ufshcd_add_uic_command_trace(hba, uic_cmd, UFS_CMD_SEND);
 
-	/* Write UIC Cmd */
-	ufshcd_writel(hba, uic_cmd->command & COMMAND_OPCODE_MASK,
-		      REG_UIC_COMMAND);
+	if (hba->quirks & UFSHCD_QUIRK_AH8_BREAKS_DME) {
+		scoped_guard(irqsave)
+			ufshcd_write_uic_cmd(hba, uic_cmd);
+	} else {
+		ufshcd_write_uic_cmd(hba, uic_cmd);
+	}
 }
 
 /**
diff --git a/include/ufs/ufshcd.h b/include/ufs/ufshcd.h
index 63b79ebd1ea1..e10f671811cd 100644
--- a/include/ufs/ufshcd.h
+++ b/include/ufs/ufshcd.h
@@ -836,6 +836,13 @@ enum ufshcd_quirks {
 	 * be zero.
 	 */
 	UFSHCD_QUIRK_SET_IID_TO_ONE			= BIT_ULL(29),
+
+	/*
+	 * With Auto-Hibern8 enabled, the controller can break a UIC (DME)
+	 * command unless the UIC command registers are written without
+	 * interruption, so write them with local interrupts disabled.
+	 */
+	UFSHCD_QUIRK_AH8_BREAKS_DME			= BIT_ULL(30),
 };
 
 enum ufshcd_caps {

-- 
2.98.0.rc2.307.g244b56dba8-goog

