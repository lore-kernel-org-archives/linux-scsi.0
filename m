Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273164;
	b=IB/aEoH3nhanmsvT56c6AholYfYdzQRHLnt/X21rxJkZNqbHSARDGOt5B9/S5Snf3g6E
	 DokEhWF2tjko8ijs2d8gJItMgvDAuozja4R5a/OK7ERf9d4V1kwZ25Z6J6CM43o4YB2sG
	 gtP6JLw910N6J4Uie8o5iWpRONZtsJqkxKgro4q97iZQNeNqXzEsb98KmOAAIpSTrVpCF
	 Ea2VmRNLCQY9a3TlfbD4uuXbuB3L4PjkLT1BjdAjoSadrz9Qj0y4QDME9n6vTbqEudCXM
	 BOlG4kQRl0yXcU5OBNac3KMZHvgq6lv5JTkAIB7PsG5qQn59joOmf8xuWqdXCPcCRyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=pUUJrYNkIJOJ8TJUN+f7kOYVnwiiIJ5yNiUZ6tkObUk=;
	b=oR1ZuoEQvjjK9YiRqKW07p9FDXjXwhpcqQNu55Lty18PlIx24J+G0lTsyvaSAHG9xdpB
	 Jxbba+WjmwfcLQnhqXgQVpB8DFpw47jKIfZJpkgJFQQ1diXzDcnDpYo6v0o18IJgk3wU4
	 TEVDwzmbf9Xl3NKNO8rzhjnAwDWtuUIQrADfJG4UvSGsY42gwIpcG4BB1DqCZOb3ojTT3
	 L1pQiGqbHNQpISOgRlxRvye1+vED6ThR8v0BcGAmDPLveOfovXXZFiprAPAnV4HiNsgx/
	 4Gi5bl6R9wD9vNg1H/ZadVWZrkfklpBVCPV5NZpeOzqlB2sd0VWafh/Ds83i8OuoGOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=E6tRniTx;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3A79606A326
	for <linux-scsi@vger.kernel.org>; Sat, 26 Dec 2026 08:19:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3A79606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=E6tRniTx
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6ceed510723so4190840a12.0
        for <linux-scsi@vger.kernel.org>; Sat, 26 Dec 2026 00:19:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273162; x=1798877962; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pUUJrYNkIJOJ8TJUN+f7kOYVnwiiIJ5yNiUZ6tkObUk=;
        b=E6tRniTxah6YCTAh34aqWqldHUwJW8lP28WATZY8NyZa2kxtzvwuCeE0pdVPIx7S4k
         93JHe7pzkLQeuaZEgjBdbl3QC/ZA7SRAVj4tWN18vr/ZUHmtPiqIL3J+lqPQpEP7RntZ
         iagPUwvkSUk9sl7F1bQ3OpJzhm6drD4Eh3zcFxUYbhRSeZNN55vJw95BwpWmZn/uDHf+
         Q8AK3SPcKuYecrgoKv0lS559J5fKLeB7D2K134E149rirpZTifTYDQuK/ZJPDPp1uzXq
         iQr8HVk1ZuJuZWeG9VNorfRyZESBaR/uuay1/HTjXS9YJd64EAb1z00n0yIx9LqgSQwC
         lVBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273162; x=1798877962;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pUUJrYNkIJOJ8TJUN+f7kOYVnwiiIJ5yNiUZ6tkObUk=;
        b=IqJvArgzVOXM//23536u+zluuqXoSgK2ziDahnuxgrxLrUdNekHNQYqSp0pkDLkg1U
         bBb+f4qtyg4ZIXmi6GbCZ0PhcBJWq04p9U7wTpEJw39siVNXb+JAP50r+XOK+TBFPXZZ
         lCAojYyy/LqJqcBeDpk7NZ/tUFaUE4kEKM2bXdbpc5cl5O1/HuJkaoYBlqfT2bea1WJV
         VvDYYrISHwg7OLb9fa4C7TJg9Q/IX0wfXWGza9Hrdngd5eX3rqynixQETBgKY4JshvyL
         lDR7JHSCzWocadmK8Dy1a8Ow7xFMnjCKTLfShiENUkMbc/Kxxmklom29DUV6Rg7jKrcg
         OOWw==
X-Forwarded-Encrypted: i=1; AL+hErE+3E0N58ssUL6hg86Lo+4iqI0myXBYYDWAYoVfwr5LmPKEs3GgxGpxvoUKnCnn24WSEBUkUL3D7atE@vger.kernel.org
X-Gm-Message-State: AB4q+uEFdGciS3dCkHtztmJfSeZnDAgjtimzDSKKuClCYEiPoKh9kBLV
	w13A3Cjz5UmuGnaH76j+ECW7w2ug2ToIncR6pM7F0PWeoes6aNXG/zeUQYe9tkMd9mst3G37tb6
	fqbppwiw=
X-Gm-Gg: AZFdTZfVpSIUpYLFiXnnLHm45ZdZxK7pZU000oHlFOBUDZcibGEJq74jq5hfJTqV+HN
	YL0qxK7ZcNHvD4/9IgB6MK1ghY+XARySbvcQgWtOb2jbQ525C8By/mYYc1wFKbx75Uf0n9PRmtT
	jAzn7wdKKbJn9vcec5qOEGl+XB+hHQarsVnAQtXGv8njUnQdsfVo5HwIAunG8zRwQx8VRSythrn
	t8YsiSkvn3sn2crtHwyerAudZj5S2uRo/ISs374oKhlp5Yt5Sa0XQp3bnJXUzpzN6xUDJBXlqN/
	HlgCp5PQu6XOPnN+SfPLQovWK1KM/aFSMCfbrs7HaX2dZBwQv7ECAdkywgcHXSytYO8h5LHQdgX
	okI4au7MzLJkILR+q9XGTyYfaQ7sWyDYH0pOTF2ar/4oIZcLaiJOxhj+VBVofrUlAC61yP0Sbjl
	pnijTWHtIcnsidGhIDcPejjYZO/mFNOC4VRgiX5RgDxbe9z2gH1hy/WDRWMu6wA5yqOlucpiDnH
	Yp4oN8AxgYM20/qYzBtqnksbDkWEd9fkGreh77yPDsrO1xoEp/JGaT4yv04WzW83nX19GIi1L+Q
	iAqdqS+d5A7tfgVuQJMEvSokV49QxAoVJJjZGsCz+t0OE5ntlaM/HykS1wvZbC5DxdOriAsGaKJ
	Ia8XgIYkI17raW3qUh3j2uWofu1Amzz8CfiyM6Gg=
X-Received: by 2002:a05:6402:5c9:b0:6d0:2a4c:e56a with SMTP id 4fb4d7f45d1cf-6d2ffabbd2amr7391237a12.26.1798273162125;
        Sat, 26 Dec 2026 00:19:22 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm3257975a12.22.2026.12.26.00.19.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:21 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:19:05 +0000
Subject: [PATCH 07/15] scsi: ufs: core: add UFSHCD_QUIRK_AH8_BREAKS_DME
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
Message-Id: <20261226-blazer-ufs-v1-7-b40144510d55@linaro.org>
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

When Auto-Hibern8 is enabled on affected controllers such as the Google
Tensor G5 UFS host controller, interrupting the sequence of UIC command
register writes can break the UIC (DME) command.

Add UFSHCD_QUIRK_AH8_BREAKS_DME and extract the four register writes in
ufshcd_dispatch_uic_cmd() into ufshcd_write_uic_cmd(), running them
inside scoped_guard(irqsave) when the quirk is set. Move
ufshcd_add_uic_command_trace() ahead of the register writes for all
hosts so tracing stays outside the interrupt-disabled section.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufshcd.c | 28 ++++++++++++++++++++--------
 include/ufs/ufshcd.h      |  7 +++++++
 2 files changed, 27 insertions(+), 8 deletions(-)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index 0278d1f4de5a..fdf81a921e00 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -21,6 +21,7 @@
 #include <linux/delay.h>
 #include <linux/hex.h>
 #include <linux/interrupt.h>
+#include <linux/irqflags.h>
 #include <linux/module.h>
 #include <linux/pm_opp.h>
 #include <linux/regulator/consumer.h>
@@ -2595,6 +2596,19 @@ static inline u8 ufshcd_get_upmcrs(struct ufs_hba *hba)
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
@@ -2612,16 +2626,14 @@ ufshcd_dispatch_uic_cmd(struct ufs_hba *hba, struct uic_command *uic_cmd)
 		hba->active_uic_cmd = uic_cmd;
 	}
 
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

