Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252868;
	b=huzLMWPYqaW/uvBE/dEo2vZu4trBHx+WAa3QkbnPnKpzbPS1+iJDZlUk9VaXY8v/YFZd
	 pDR4yWJMj3Y0PfqXXmG5Ytxv+zgzgh8DbcyjwD4OktcNXAcA91tmpyxpnViCJoAl37oUN
	 FV0Tk1yGax/TKc7fUoM+yGWH68k2B33QAumLWbQFRxOegJ9YyDoBL2QvZAJUHNrhGWOdW
	 s7wbm/THUzbpYOev7vtx6L6dfPXEirqsO0bQKw0cQhEa047RnK0/rBpfAJ/um4oOOMkqs
	 THzTlrXfGfrCo4UwoTMR/eG4rglpWhvJvKXIodweLN1YVBqq1csdy6IaLztBKJGWuwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=3mPK+2cpVuG1p+P7FMjD8NzO0wOKAavBUB1Pcgf0Ciw=;
	b=I8g+x3zeki2iLEUTRWtKiCBz0LWRhnw/r9omUzGTXVB00Dm4OYMnraXEsN4noY4V7/Bu
	 PkROSDhvFr/kt7H9XGbDaNvEvBP1Fb2VfiCvp/YGJZRXNKgW8CsR4nwQqDJj8o5C4QVH+
	 z1D/VfYuXQKCud1zeJDRDGyvCHQbEFmVeDOImUL5aknGpa8LjYImUraKUl3aLqZlkXi/d
	 mMRtgfiWWa2WTmTkwCTa38ukGiuklK0gC+CVektMA/t5RXpWtkvgawOx1zB6SiVEO2omf
	 tMa3dxseAKPyAVORtf4G/5nRw57CkVx4fbqcvKaCcH+DUrQL4HsMxdEXl98ztpJ+Q4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NNww0k6C;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54668606A686
	for <linux-scsi@vger.kernel.org>; Mon, 14 Dec 2026 12:54:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54668606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NNww0k6C
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso2183395b3a.2
        for <linux-scsi@vger.kernel.org>; Mon, 14 Dec 2026 04:54:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797252867; x=1797857667; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3mPK+2cpVuG1p+P7FMjD8NzO0wOKAavBUB1Pcgf0Ciw=;
        b=NNww0k6CaNv0BhLO3FnlG3g5hbbIRzzT/mK4pQy5iySuXBc3YcDSoCqHCVIb7sXbWa
         wm2A4IjdfARCAJ+K3Cu5HaKQqvxvxWaSh2UqdIbWEoh/SYiKr/1jIRpQopzPDCx5FV/p
         TrgIZK8zdoUAC5QIMqPpWysuISUJ2wzT2En8OcLE3sNydmApeU18NNntmhYbJndipMT2
         BLtjNhCtm8/O2evsVRP2fzx+VlzDWrgXX42ts28c3UtJLd2L1GUSmiLjRj8WE968zbng
         hNhHXntD1ixTwH51AJhWYHdLN2yKs2LyQjVQNXtjqYN1r37drk2Js77YuKGu3C2sKVMm
         FtAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252867; x=1797857667;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3mPK+2cpVuG1p+P7FMjD8NzO0wOKAavBUB1Pcgf0Ciw=;
        b=B8KVjnSZjYhP3MAkeVwp80JuCml/IZBM8LTAsmSIkbHyur/HOayokq0RyeA+nDefan
         37hriwR7rpU+en2yjfza7NqqQJbE94u2z9AbVdel0CyVbDYlh8jUY4FN5lMsObgwnTLJ
         dptvYtQxu9JfF6PYPtSlx55hHiRKqY5PXnBr1MNUUUKYIXehrJMFVx1hdyVsaMZlF5ry
         rRRLtRPS3b7ela2GHDmMuNf27rP8mlOK9yN5XSHkcUwMxrzrGIfP8ACsG6hrkPm/AGAg
         OUDdirZfmY3HL6AjwGBt05tFpUksDa3XK56EhC4rlk5hth56FOxvdRiy7ZKIZ7zwx6H3
         5DYw==
X-Forwarded-Encrypted: i=1; AL+hErHWt2adudNKclQR398YzxSDjKahAuLFoV2yYo3J3g/kjLg2LGpeFD9MJC9YOBHPEotn2QwB7mnMluim@vger.kernel.org
X-Gm-Message-State: AB4q+uEpb+h9RlAnpGqWnJ75Q48XRXJ0uau/sFtxkBno2I7aXo6ToB5g
	dMNg67pKoq+r3MHxWbnKp1lU0ZDXbpSsmV62tlqJD3VAW51SZd2zmuh2
X-Gm-Gg: AZFdTZdwxuQccDzd7AJtpE13bK7wDzQJkmddGSlNU6yz8Klus6f9OSu8P51aU9Yy+oR
	vSkLF1AGp8TqODkqVcT+AbRk6IpTLnhnEZnOx90yv39D+dxYtQBl/M0vwT54ORfCymexITwnNas
	8s4/u5TMAIxF0ZhoSXIkADfHrfCLNGAJ2JolN6pXuOB8SszrB/fETdOtMb+8eNbVTeBJDOLryno
	gN2BLDTNigKe6MgU6PLgHtXaube/FSfPHqVH7tooxufBeXZCooTvIyPdROC0+clBPEIAV3dk8Rv
	gkMyJeInYQJ4hIzzLepPXMsO7c9HhNv/KnQe07lzTqCPBTBw+XBYPxCBSE1wrUwNbfO81RxodSE
	HUyO9MpW28aW4O99YXqP9S+Gq60oG3rdVz36jGn+e2usaAC13/aFYxaQ3cklHOIIVcBZwJmVQNJ
	lrXbdvgHVtUMafTYqqYuTv7LZfdLxfuDl7k5V/xBXFUor7RdSO5EMrExhm5K84kvUDa6Jp6eUmv
	I3al1niRZPHNfwvUMheEhPKyHs1zgEg+vsE1JoFBAyc3NuWrIVYLHpFz8jxFjVd/PWyhDjgnnzQ
	5cHBlX4FkBk1C/bVZrKLPb56E7M=
X-Received: by 2002:a05:6a00:440a:b0:8e0:8606:43d0 with SMTP id d2e1a72fcca58-8e984bd9cc7mr4728789b3a.47.1797252866558;
        Mon, 14 Dec 2026 04:54:26 -0800 (PST)
Received: from [127.0.1.1] ([182.220.65.167])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea44c9e5adsm3555794b3a.26.2026.12.14.04.54.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:54:26 -0800 (PST)
From: Chanho Park <parkch98@gmail.com>
Date: Mon, 14 Dec 2026 21:54:11 +0900
Subject: [PATCH 2/3] phy: samsung-ufs: Keep the initial calibration state
 on failure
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
Message-Id: <20261214-samsung-ufs-phy-v1-2-2a61ef0a9cf8@gmail.com>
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

If a lane times out during initial calibration, the PHY advances to
CFG_POST_INIT even though power-on fails. A subsequent power-on
without an intervening phy_init() skips calibration because it only
runs in CFG_PRE_INIT.

Return the error from wait_for_cal() before advancing the state so
the next power-on retries initial calibration on all lanes.

Keep the existing state transition on CDR lock failure. The host
does not retry post-HS calibration, so the next power-on must still
start in CFG_PRE_INIT.

Fixes: a4de58a9096b ("phy: samsung-ufs: ufs: Add SoC callbacks for calibration and clk data recovery")
Signed-off-by: Chanho Park <parkch98@gmail.com>
---
 drivers/phy/samsung/phy-samsung-ufs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/phy/samsung/phy-samsung-ufs.c b/drivers/phy/samsung/phy-samsung-ufs.c
index 98cc0b8a65ec..d67a114f36b9 100644
--- a/drivers/phy/samsung/phy-samsung-ufs.c
+++ b/drivers/phy/samsung/phy-samsung-ufs.c
@@ -102,7 +102,7 @@ static int samsung_ufs_phy_calibrate(struct phy *phy)
 		    ufs_phy->drvdata->wait_for_cal) {
 			err = ufs_phy->drvdata->wait_for_cal(phy, i);
 			if (err)
-				goto out;
+				return err;
 		}
 
 		if (ufs_phy->ufs_phy_state == CFG_POST_PWR_HS &&

-- 
2.43.0

