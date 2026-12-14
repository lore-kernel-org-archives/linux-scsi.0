Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252864;
	b=qzHOHD/p+tN+n7PI+qAbbWMKe9JHrzsAq9Yy+2QosfF4CoYGUfslcf5BEIQ4Ky7IyS4T
	 9bgiXy/vJBtjLHomvQAc1G/fM8F44tossNyluKMBCbIEbP7nE17q36Kb9+xNMjFFIjOLe
	 uucHTpNcnYXioigWrJ5agk+hAnnh4mW52xAx0Fv1LCMwaXqttoyhhtzXAYPVtYe3u2hG2
	 hZEyAANBXzKx8tL3Nby0ZDzkY73z0dgo3RPbeWiz6U5K7tnz3fL2qMkDHNbCzVOD9Uuoe
	 H26/8lpv4bsqdThii5iSQECARLuahm8I6IH910G+2YrDmLWcrtrIxaSjH9mC/iucTGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=t+OyuJ67LIEyq2Q2oXhaPmz3qyWMKxwhnpMCPB8d4Gk=;
	b=x7BFyqEk0wSFbZyZ5FfbbpXJDwDvfN9oUy+jmwB1HfZ96am8HSAt6jkPGj78eZQC4MWa
	 Z5KET8UOXxLhysm5T8/uJ5V6sOifTpHWoLQKou4OWToONu/HJ73vWAjbXTu2YG+QzqEjS
	 8+9uk+yEKAcNsxRctNGH5c8RFGJl92WA4Yukd5BglDoYB1hCUOU55dzMf9ta4tl0uxBGg
	 l+t39oNzZ7zznr7G5z7zbYT2k+WJP/U1JNhbYWZh/SxnCPCJe5k5iuM94AoJv8m+ylyiO
	 rz3R5IRdcFLaDa2AarLJqIWQACaOz4sWqiWOGciFg6U1O6cks6X0CJNauZ9p/hmR4Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TyIO6eKe;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3DAF606A689
	for <linux-scsi@vger.kernel.org>; Mon, 14 Dec 2026 12:54:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3DAF606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TyIO6eKe
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-89d6bd67045so1473668b3a.0
        for <linux-scsi@vger.kernel.org>; Mon, 14 Dec 2026 04:54:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797252863; x=1797857663; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t+OyuJ67LIEyq2Q2oXhaPmz3qyWMKxwhnpMCPB8d4Gk=;
        b=TyIO6eKebShjk89djoscT0y4v4RTkG1ujBQtX8OWLtiuyCppHM0+mKJxRDKlhF55go
         NcAW5sUDmXW0Mp6mWAi3lMsD09Rey3Kz+7kTF2TWEXQHONLzE0oUOo3VEnrJrhjUdm2Y
         5D3XwutQA3eR1ibG0NPs7X5xVPITgsLml/a2Pe/+7wapARrl5koOH9jWpq3qo2MIvXY1
         +dcs/HZAN9zy2zEVtEj7gNA0yedTTC8ln7s3UzlpWVzHOg+K0psdYF5xinWlJxzc2NIn
         mQ0QSmhiPr3hoLSeo2fuCth57xROscMTfhJHKtiIx5THkfp05Hgi59xEvg2CpId+87gF
         tS+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252863; x=1797857663;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=t+OyuJ67LIEyq2Q2oXhaPmz3qyWMKxwhnpMCPB8d4Gk=;
        b=JKpF6wd976TkI7u/4WADKNZG2pzaQD00+kyBCwXWfGj2E7xThNIaDYGF2VgpikR7SX
         32APRFpHvwGW8qisJGXF/6oZt5s/3zUWL3af9uUojkNlEeiUX243XeoTC0q0gupmKPv5
         RXV0RkH2dkossDWI6yG1rOGtOnkAD3soOa3Qmb2QxcvlwFnYJlvx/EvrX3QFJw6gu4uh
         iUX7Dd52G26NfI1oUmHfA491imaj8So2jcil4CIIPpYkYIwh5QhiMkAKkv0G5g7lTSIZ
         wjofdgBk14VND5egt84dJ8rQPcrRjZFYziF/nawQFm0Y2Nu5K4I8/7D+5QSe1cSKphbM
         nRpQ==
X-Forwarded-Encrypted: i=1; AL+hErFQnqHq/ksEUWt7hLdFavPCtctZk4EhkbPUEor2U3RlTN0SOhG9wMEpdxK5dHvoejPPhODa3M3Q1ots@vger.kernel.org
X-Gm-Message-State: AB4q+uGYwyZT5NUbjzipmYs3YuI3HV7+AKGHLwe53nQqbjw//AoN5gcs
	AfgF1nzvlaoK4cxjtGPPD8VViyiHm//+aOiDobC+9qxEhfMyNrzhpxpr
X-Gm-Gg: AZFdTZegWRLGrNy5Whc3MJ1oKwXan3I3QS7siQ/uU8lQZU30xaYplF86M4Yo5zm4aQL
	0QwBPjceYm7EHXdwByCtX8FaYrbQGAJakXw34sC4T951tLkjkwXC+EqgfQmElmv0A7+/KzG7+l9
	slGbbVtSpHEq62u1aB5bnwK/D0bCuRNmjb3DOG64RdRJd9EMAEfm+K8R8xemsrPDU9lRMsyAQaR
	Mj6eM452TeRwGwOt+o/eGCoYdP5KUklTk+X/7WWudgZV8NNhShowV3z+GDrZ8rscaWNokjRRelK
	7ikbvow+invsaD++HajEarbCp+a+I+un03e/Hmsbz2hamfKa8zRCWhBeFQhLGhOhwprJAyn5Gxr
	1L3FI5O2aOshCXesD5g+bBEvg5DNYi1jnc9gdvxGidbrOfaCpfS5ThxGKzMamRYHb7WF+6LdU/l
	5JnPm07Rg6QARaWv+W5dQUDmssGrbJPgmOcKJ7LvSzavFr50FFUGY9eyP3nez+4fEQmgreko+D9
	9ItEKt1fLFzebu43Vds+e87Aj8Ef4+ypSs/Lbw8cuN/Tbz8wMYjPFCv8bZSPpY/3f2WnYgI5Ubj
	YL9dPh3cHp1+Y3T1wlXqfggxuGU=
X-Received: by 2002:a05:6a00:3319:b0:8e1:1eeb:fe94 with SMTP id d2e1a72fcca58-8e944d238cbmr4051885b3a.7.1797252863111;
        Mon, 14 Dec 2026 04:54:23 -0800 (PST)
Received: from [127.0.1.1] ([182.220.65.167])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea44c9e5adsm3555794b3a.26.2026.12.14.04.54.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:54:22 -0800 (PST)
From: Chanho Park <parkch98@gmail.com>
Date: Mon, 14 Dec 2026 21:54:10 +0900
Subject: [PATCH 1/3] phy: samsung-ufs: Unwind failed PHY power-on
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
Message-Id: <20261214-samsung-ufs-phy-v1-1-2a61ef0a9cf8@gmail.com>
References: <20261214-samsung-ufs-phy-v1-0-2a61ef0a9cf8@gmail.com>
In-Reply-To: <20261214-samsung-ufs-phy-v1-0-2a61ef0a9cf8@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, linux-phy@lists.infradead.org, 
 linux-scsi@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Chanho Park <parkch98@gmail.com>
X-Mailer: b4 0.16.0

The driver deasserts isolation before enabling the PHY clocks. If clock
enable fails, the PHY stays out of isolation. If initial calibration
fails, the clocks also stay enabled. The PHY core takes a power
reference only on success, so no matching power-off will undo either
operation.

Restore isolation on both error paths and disable the clocks if
calibration fails after they have been enabled.

Fixes: 4e123efa4567 ("phy: samsung-ufs: ufs: change phy on/off control")
Signed-off-by: Chanho Park <parkch98@gmail.com>
---
 drivers/phy/samsung/phy-samsung-ufs.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/phy/samsung/phy-samsung-ufs.c b/drivers/phy/samsung/phy-samsung-ufs.c
index ee665f26c236..98cc0b8a65ec 100644
--- a/drivers/phy/samsung/phy-samsung-ufs.c
+++ b/drivers/phy/samsung/phy-samsung-ufs.c
@@ -181,15 +181,22 @@ static int samsung_ufs_phy_power_on(struct phy *phy)
 	ret = clk_bulk_prepare_enable(ss_phy->drvdata->num_clks, ss_phy->clks);
 	if (ret) {
 		dev_err(ss_phy->dev, "failed to enable ufs phy clocks\n");
-		return ret;
+		goto isolate;
 	}
 
 	if (ss_phy->ufs_phy_state == CFG_PRE_INIT) {
 		ret = samsung_ufs_phy_calibrate(phy);
-		if (ret)
+		if (ret) {
 			dev_err(ss_phy->dev, "ufs phy calibration failed\n");
+			clk_bulk_disable_unprepare(ss_phy->drvdata->num_clks, ss_phy->clks);
+			goto isolate;
+		}
 	}
 
+	return 0;
+
+isolate:
+	samsung_ufs_phy_ctrl_isol(ss_phy, true);
 	return ret;
 }
 

-- 
2.43.0

