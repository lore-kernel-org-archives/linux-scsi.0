Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273177;
	b=mq3TWDlWVv4Dpe1AetOPH5PaDKdOtgI66YKWkfRUP0oaXetzvnZMpWBnQZ42m4LSPouD
	 4uv4+MDjxhFzvyVSwInswSTanwBPK7ALEC6GynTqvYc3u7TkUZr0BQs0gTlfc3zscuC99
	 vIoesNZbJYAmW80axnArMDC1t/psPi0HZsdQZW5fQ/u+/UyvVWKcK71AIDoyHdxbboDJs
	 Bxdka8XsZ16KyqxUFu4dynInne1/NIgovKjbcex9fAbADhWJCConmc/3rneOg2qW49IG9
	 H6PaqnBgH/6wfUF1dw4TcphM5TTZ56TnZlsVFe5UiLH3tCOd4aFMbvYhrOHnNtvkxSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273177;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=WJXmEgZjg/wjH2efgUlBpH2Bh/pxZ/vvNrCq7CvMyb0=;
	b=Ea9RhHgifL/kZRqArtE+ZzI+209Yrs+Fa+n4oKGW/FT8LUxkcNLXXZ2BVhYVNp5dQV/g
	 Tt2bXBaZ1sx+Ce4QlVO13PF0/q7n9W64KSCMzqx4yBlOXWT6xP1lasiJqlydEsg2IPvxl
	 SQeKMhfYdqYMt13bwvNafIAFh8LfcFhsx+sMbZQzihXZ0fYnMoLMq87kBvqNcgQrpPjZ6
	 IIIaYp2BYTz5/33vWtrUt2lBpCru3V5s0YZ3qTCsVuQWnpHSX0fdQfbBq+BNrd7SIRnKP
	 FaWN0p94B4YD+HMIfHi8IH6K2B52sH0hK+tZeGgOZTdopQnZFkXtulU6pvkW9lIrGvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BxWSjrSz;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CCE0606A320
	for <linux-scsi@vger.kernel.org>; Sat, 26 Dec 2026 08:19:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CCE0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BxWSjrSz
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b4bd3d98bfso4231021a12.1
        for <linux-scsi@vger.kernel.org>; Sat, 26 Dec 2026 00:19:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273176; x=1798877976; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WJXmEgZjg/wjH2efgUlBpH2Bh/pxZ/vvNrCq7CvMyb0=;
        b=BxWSjrSzWJKGrHrZHJH6jA6iKe8//lL6s9Yjj7CGdg67zO6hGEn8fAVFlX2rYGGCYB
         W4NrP0XJkiYNJPNIBfkS1ByxEbJe5q0evYg19/MfaFXbvar6fhUIMBxNLi2+kcOR9b80
         RKIg1QAkUJLJBg59vfKuZ9ctovgV7t2Q8xydY/VXoWN3cNCaAdxkjjLQO/Y6gNjR0cnM
         1lc/Qp8vLy6M5pbxKv6GPT7xHTV5uhueL62bnD0KInzEZR48qiJMUhJv5kxA56Py5b6L
         WsljzLjHQ2pxX1iED8zeLV9NmjO9Ey9d4EDUYEZjWj7WEsZOAyiSBjh+FVbFGXuy9zxE
         13Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273176; x=1798877976;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WJXmEgZjg/wjH2efgUlBpH2Bh/pxZ/vvNrCq7CvMyb0=;
        b=Y8n7+dHF207Th2m9buNyFSL7HB9syICA+WmEJ7p6nrB3NN572L5d5sUg33wjyCFZfc
         xYccCDaanXsFmB27d86nJoh+T4CCfUfCv+ALg+UilDUKPZWcsADCvVRpC5p9mJ22fGnO
         iSK5UsHHXBXmWgf03nTqeHN3DeuMTPnCLzX1EvJ3fNUzodzkdA8IBwHHS7FpWLQyRrgu
         ADULvcYYpktCp/6xrKSZlP8eaIz+910X5fItOmJLUMkYFR2mv+4IwKUAMAI4hA3Md7tF
         82u1OMDAXZIbIASb1aai9M8QnIa02L8KW7CAqw+CWQPDrSbyEkt+Ly0t9D22/2l9qlX5
         wYMw==
X-Forwarded-Encrypted: i=1; AL+hErGuIoA72m1exVRTSGnKm/OwnkBozJtYecwF+EHzRgZ5QLZh+lu74eYo8HbZ3teVXhexzXOSDXgZGRX6@vger.kernel.org
X-Gm-Message-State: AB4q+uGEnnK/iozUFqEHzwB8bLQBJwZalOCAlsY17zJfkXp8D+jv9N4D
	kZb6sYpEter57JCYR854z/cPJv0l1t0IAN1/NCRBPTG3lbK5tMxiR523ZEt+sd3iQ3iMRjWidsX
	2VS6b91E=
X-Gm-Gg: AZFdTZfVTWuw4rKPpHg1UMpq6dbG/WS84HdiDYchvkhQmKlwT72Wg4n5y0ACJ+z0N9w
	dGNAnKZb109dd+dZ4oexVtF680xwpFEd9pNrGpYOz10iMUAN+jrHPayiWCws6ilNxisNL6U9bBS
	IwtD9gD1GWHzAMndr2Gm/kWlmgRKWHu1xHOjLPSDpCQaYNGoluJf0C+0tbdytOwsGXeQveSjNsd
	aCDyhF7SyrhDWWC94ZNoGxXxHa5FW9j/34IKt0raRK4DVSWb9EvJnpJEJ39D9CNCCtsqWyh4MVx
	UKA8JYf00k+I4QLe/cdFO/qxBt/0vZKoPrCZOnT6CXTizM2gbqsnhIDbcDC0LGf7dtuQA+rMx1q
	GqgjFQT0/SgEbsem4W6TtfxeL6KLRutG2Y5sfT7QLLJ2dViQx3SBQbRJ0IC2f+exMicB7Ajh45E
	ynrlQZzkxiPuFA/frhXo1MLjXI4fU0Thp9xFDgjDv+cs8BcySAr5oCBtslN+91SRUZyTKHEopJS
	3YreZUKkyCiXtszOZlPJK1Dmtl+ta4OWda6OT2z7SLPWHRv1O76spi0B26Vb2J0FGFp69611GnY
	7j3MgzkpbC34gizF42InzQLTUu33WQKBrrwrl5O1OTU8oTyAyCDs+pJoBfrtUVV3nVEjCDxHo4t
	2TI4kWl5EMewfyo13PEvt0DCgK7CEMUMnF94WOTE=
X-Received: by 2002:a05:6402:c9f0:b0:6cf:bb9b:a1ad with SMTP id 4fb4d7f45d1cf-6d2fce4bda5mr7962377a12.6.1798273175768;
        Sat, 26 Dec 2026 00:19:35 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm3257975a12.22.2026.12.26.00.19.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:34 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:19:13 +0000
Subject: [PATCH 15/15] scsi: ufs: dwc-google: enable AH8 controller power
 gating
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
Message-Id: <20261226-blazer-ufs-v1-15-b40144510d55@linaro.org>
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

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/host/ufs-dwc-google.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/ufs/host/ufs-dwc-google.c b/drivers/ufs/host/ufs-dwc-google.c
index f706427fa373..d13d7948ae73 100644
--- a/drivers/ufs/host/ufs-dwc-google.c
+++ b/drivers/ufs/host/ufs-dwc-google.c
@@ -413,8 +413,14 @@ static int ufs_dwc_google_link_startup_post(struct ufs_hba *hba)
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
 
 	return 0;

-- 
2.98.0.rc2.307.g244b56dba8-goog

