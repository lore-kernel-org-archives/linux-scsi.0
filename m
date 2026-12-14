Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252870;
	b=mAddifl7ihqn+FtSlxrZpucG83TkRyDrWHlUZUY475urBDAlETgWivhuXSUexJZggoPh
	 JmrVAnqEXSKG0wEIRJo1O13Br8dVuvTTZ2G/CraI7Tu8bTUGzCElyxPPY9gQSZp0QWFby
	 mntyz9lkDBjA9IQACETdl28D/SjlQ/JxbzkDHV3Wc26f+aq0W1kRkwSocoFOPszVoyKts
	 fnQQprGR4m7HiPR8OeYmFujcijIAYtS10I8S1mT/iKW4G2Ya23fpMBR95vx7agpf+1QLn
	 XVFCZQCt8Oho/mHtaC1FXkU3m6Ci7nu+9rGXApkwHyTSghQAuAAg4CN7DS5xUcQKi+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=tS4pUmrfmQ3ip6v8PqLp9Zk/n7eoYrMYsrlRtJpL6CQ=;
	b=DIV1K4tdBUbL6G/y3xUvQDYaF3mBZJM//y85TtrOT4RLks7cuLMTUaai3sleR40SoJn9
	 l1Ksv/x5dB8V/i28slaN417gHd66T1p7eGjM8ZspXaL/FX6lmzAMF8Qw35eRK2VhmrreQ
	 syanZjM3pl9dwJedQaOf0jdnR/3vPhkGtHLqI5zeCGmanXzh9XeeZ9+XrJLdsrYL4HHAb
	 jfcsP00FV8N2DgFofi/Spq4hKCqsj+OCHXU/vKlxyXPGwpaS0XvTSA3a3P7yFtuS0/pPl
	 BCi9Qodzbjt5D+I9L2XwlPXtMSZCwDVaGCXFWu0KvX49dchJDGLKyQ+96/jMj3YfyRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uT0KOek6;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88ACC606A685
	for <linux-scsi@vger.kernel.org>; Mon, 14 Dec 2026 12:54:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88ACC606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uT0KOek6
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so1510990b3a.2
        for <linux-scsi@vger.kernel.org>; Mon, 14 Dec 2026 04:54:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797252870; x=1797857670; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tS4pUmrfmQ3ip6v8PqLp9Zk/n7eoYrMYsrlRtJpL6CQ=;
        b=uT0KOek6befcwJYM5OqGLhlNXtHLCxQYefBcRJek3/k/VOCXnZEocTSO+eDZPWOPl+
         nceUiRHIDmNU1ksw9EQ1bVcHHfWmqt3d0jR5eYeH3b/a9bCkhI5LvwtzxutB5cShvVke
         KCdz+bcxc/m4tMns7Xih2aA11lTFpEhUslhT1RdHkjyv3vH8xanMwRE9njYECXKRdYLF
         ZNkMqlP6pERD/SB8RKqDm4tSs77qdK2FCraVaFZN6X9wh3GaPxGiPqVVomqScJLci+iG
         PQ/87335jw4cdT1NydaEi5sbjaWkle0Bu4IzgwiXD2Al4IrVniYQkbdPa4+6C3/8JlkQ
         8CSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252870; x=1797857670;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tS4pUmrfmQ3ip6v8PqLp9Zk/n7eoYrMYsrlRtJpL6CQ=;
        b=UP7UwmVEIil+j3HqkT2NrPhaz/MxWFY4cSHiJPITmu/DUttGVeORW9jy2rwalkPyAG
         fCnLZNp0vD8qw1ohzkZ03KTgEmBl+fnyamMIUwjQQYMnauakpALWwWbtLJfnd3xQA+bv
         dzRXXOlMtowsobIH3tNVH/tzsQM0ScSMImPo3bjkQ+jgMgRei1zn61YXHweJ7o4ldNBn
         4muAgOjkhBaXIsETUDHnMqh1STwNoGEYnUBAdIhhMHhuHtZH/EhQMMAihdztYbuGRX2Q
         LXsN1Sgvw7LWByO7hGi8ni9bNDIotPW/3b8mKQ24WoqHy1xlusB4QoBxYEpfIJEVwhcv
         gsSA==
X-Forwarded-Encrypted: i=1; AL+hErHIRZMB75pI2EK1h/gnUvJJFop2OP1mWrOXRnhGe8aRQ9iHBVRbDpK4QTu007Wd5g0OjUydPHTpas73@vger.kernel.org
X-Gm-Message-State: AB4q+uHMAmCTA+yT3LxEspgU/nZmEtMTiVQfV2bk3FGJROUUrgvJUDeW
	V71c3nIzBxyirofhBc66dlnneCrqFZlVmuw4r/B2vjzqzjV+0RaqwZk3
X-Gm-Gg: AZFdTZf+tsyxB1gGR4ovWSYyIVULPQmc8CnvQAoY+jgZL/n5IEOthO6+fIYGO/SMckU
	X8hmEPvTYno1sJy5sdxFPRsYpt+qRDiCRlMLpXwbbIXNCq0CO0STUQfaA5auYo1w3dLgJof0VIS
	/+FeY2wKuWI3Z38VF8ppcl/0UirVMMyHSvt0DKmu1U3SbCgGSftdh/WGGi0yh/coo6oo74+P7fq
	BPO105GaEsKbJtafa8l1BORsCxxYLiHc9Vr/Mww4K+dSNnXB6gM1ITCMTxvCqbLSu5qvtxnKOBR
	DKk+TyXaUljI9+ug5W9YJL0zV3J/ut6HBpdLxUJqWrZguHEQEDgKb1bH6THqTIpWERvTinXbIyi
	cyc77xbg1cGPqSbXrlfQPhygw5he8gWoTs+Dja8jDyl6hTyTeWIxjm0LAKrHM3d2/a2Cb0SeJ2P
	MfHG29hmskwuuAlHN71YPa/+HEH2CAx2JB3RtsBicLFjlkT6AIH/2Gi36MAetAKOquzSAC7Y1oS
	PiDk2UGPtMNSOff0dBmIPbyM70yws6blRzCtgEbMr98PG2wYlYpsedb96wu4K0sxtwwVrHXHTyz
	m0bLBhUhwCfUOl8adIdv4wNOD2RCrNl8WC3CQCoH/J+i7uUM
X-Received: by 2002:a05:6a00:2e25:b0:8e2:3d05:bc21 with SMTP id d2e1a72fcca58-8e984bdcfb1mr4962198b3a.10.1797252869921;
        Mon, 14 Dec 2026 04:54:29 -0800 (PST)
Received: from [127.0.1.1] ([182.220.65.167])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea44c9e5adsm3555794b3a.26.2026.12.14.04.54.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:54:29 -0800 (PST)
From: Chanho Park <parkch98@gmail.com>
Date: Mon, 14 Dec 2026 21:54:12 +0900
Subject: [PATCH 3/3] phy: samsung-ufs: Simplify calibration state
 transitions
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
Message-Id: <20261214-samsung-ufs-phy-v1-3-2a61ef0a9cf8@gmail.com>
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

The PHY validates the calibration state on entry and the enum lists
the stages in the order in which they run. Advance to the next enum
value and wrap to CFG_PRE_INIT after the last stage.

Keep the early return on initial calibration failure. A stage without
configuration still advances, as does the final stage on a CDR lock
failure. In the latter case, return the error after wrapping the state.

Signed-off-by: Chanho Park <parkch98@gmail.com>
---
 drivers/phy/samsung/phy-samsung-ufs.c | 33 +++++----------------------------
 1 file changed, 5 insertions(+), 28 deletions(-)

diff --git a/drivers/phy/samsung/phy-samsung-ufs.c b/drivers/phy/samsung/phy-samsung-ufs.c
index d67a114f36b9..e50d685bdf68 100644
--- a/drivers/phy/samsung/phy-samsung-ufs.c
+++ b/drivers/phy/samsung/phy-samsung-ufs.c
@@ -89,7 +89,7 @@ static int samsung_ufs_phy_calibrate(struct phy *phy)
 
 	cfg = cfgs[ufs_phy->ufs_phy_state];
 	if (!cfg)
-		goto out;
+		goto next_state;
 
 	for_each_phy_cfg(cfg) {
 		for_each_phy_lane(ufs_phy, i) {
@@ -109,37 +109,14 @@ static int samsung_ufs_phy_calibrate(struct phy *phy)
 		    ufs_phy->drvdata->wait_for_cdr) {
 			err = ufs_phy->drvdata->wait_for_cdr(phy, i);
 			if (err)
-				goto out;
+				goto next_state;
 		}
 	}
 
-	/**
-	 * In Samsung ufshci, PHY need to be calibrated at different
-	 * stages / state mainly before Linkstartup, after Linkstartup,
-	 * before power mode change and after power mode change.
-	 * Below state machine to make sure to calibrate PHY in each
-	 * state. Here after configuring PHY in a given state, will
-	 * change the state to next state so that next state phy
-	 * calibration value can be programed
-	 */
-out:
-	switch (ufs_phy->ufs_phy_state) {
-	case CFG_PRE_INIT:
-		ufs_phy->ufs_phy_state = CFG_POST_INIT;
-		break;
-	case CFG_POST_INIT:
-		ufs_phy->ufs_phy_state = CFG_PRE_PWR_HS;
-		break;
-	case CFG_PRE_PWR_HS:
-		ufs_phy->ufs_phy_state = CFG_POST_PWR_HS;
-		break;
-	case CFG_POST_PWR_HS:
-		/* Change back to INIT state */
+next_state:
+	ufs_phy->ufs_phy_state++;
+	if (ufs_phy->ufs_phy_state == CFG_TAG_MAX)
 		ufs_phy->ufs_phy_state = CFG_PRE_INIT;
-		break;
-	default:
-		dev_err(ufs_phy->dev, "wrong state for phy calibration\n");
-	}
 
 	return err;
 }

-- 
2.43.0

