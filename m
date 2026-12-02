Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796255485;
	b=dTd2X8r0PJe8JKsbWaeBGY24Id8C/7oT9cM0v8FjlP8m8RY8lualVhTr/12Lo/2YS7ch
	 03VKLpL8zkb6fBCetBsRdWykjW2W0f9jdC2E6G1E//LeQe7MzECQVGRMQEnvKDR0E2GhA
	 L1M3UN1bgK33Ehmxpa4oIZs+TNzse9dLQCDWbea8NsqObg7/mpdIPXa79RcFOspJi50eu
	 IP3H9Wb6gVXFql/qXS5tgqv0KfQrqo9Sppl65kG80wQvSdjfyMfbnjkVwQP335f+vgGTJ
	 mwdnIxyPY4wRC1U8v8CYRiirmAVNsksrP3Modk48/+U5TxxC18FfRdn2kh6F1KwAHjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796255485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5R0XecGOcWEcsiAY0mlahi3cCKaNYsUHmKQ1gpHN3x4=;
	b=VtKpIE6z1kHrrsCm77kUrFksfs4vI9urK/euIkhDjGOD92bXLJxGuRwyAZ+CE/JRHQTI
	 pyIH6UzntWIo/2WU4jc9zX3HpHBGImfu2Yjo/gmg+P0tOxh33yi/a+oK4RTUz9mQHSi6X
	 M2w07VZAtJ6lwpCRPLTZCZnbuV8TF7YCLk/ian0c1qeDZcTgVs8RbM56B3tC/AqPoxZxL
	 VYhJBAIK5r/Gc3Y9RP76Qy0PF0yRwMq5cvC6F7L1bj5DlWEb+uR356nhCG0NPsCApaRpg
	 ZQXPTiN2ewJT9hN6poAw+dTATqVVkBoWQNC8fn9L6sji7O5i0EmQ2vEKOSVks/8mBJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wybDHAaU;
	arc=none smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C9E8606A32F
	for <linux-scsi@vger.kernel.org>; Wed,  2 Dec 2026 23:51:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C9E8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wybDHAaU
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c34ba1de84so364996e87.0
        for <linux-scsi@vger.kernel.org>; Wed, 02 Dec 2026 15:51:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796255484; x=1796860284; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5R0XecGOcWEcsiAY0mlahi3cCKaNYsUHmKQ1gpHN3x4=;
        b=wybDHAaUJiLblz+p9FUYCozYiX8V+Wo7E8et9rGQdIzsVRgNjGQiHHcMsDTSoAHam5
         TbZILHwxyHh/NkL1F5zS0s1oB+/KEE5dIfbgMza+D7x4jk0t+MGIUMOHCGBtb86yJbPi
         smtM6tKt+mRmlJF0ElYAuXxe8wDNxOyJAUT5eHCqM/Wh1ZKmI61Hyp4t7x7sfs2faHE4
         GDEOqgr8WM151r8y3EVM9lVZOcSEpezsF2OjceJli2Z636xcWK32F1aQOWdrV6vRIUiX
         pg7zxX1cRKpFhZitFVKW81XIdAiotnimIFBsddc2aW7p9qCZTeBxeYYO6+w0xrctnuLO
         jkQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796255484; x=1796860284;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5R0XecGOcWEcsiAY0mlahi3cCKaNYsUHmKQ1gpHN3x4=;
        b=hIt98BI/YIJ2dI+epsYnVfnhIPLAbJ9+B1Drrqq/buNzcbakdjBQfEh2GbdgB9zo80
         ZAeaWIdB5Ry/g4bSuqhw+g70e7HI2EEQEcRFgVRmBfV6nL/UtYwa8OKkbCNNxyfB1wXx
         F21HjRIekR4k3Jr5mJ1H6mTqHVwNbLCdicLDKm/s6yiM7/G3A8GAJzZoLAMPtU+C1uM/
         9utp2Y+5yCPVpRIyLHsKFk5i4La3tV4+vthaDWuhNzesy0yt/1I/x6J+OEIcMdy5XUkI
         XD6SYg/anglWlLJHeEiC2QAYJcK7eIzUDhmVEqQO9Ee2fZqVHiPpOUphuCA34pjdDCVa
         cj4w==
X-Forwarded-Encrypted: i=1; AL+hErGG5RHlRH+F9KBYZdV44ViwUqiBGKlQui04uunn2VE6pABvQ3PVoZfZWGhmnQJdEOJ05qC3gqz8jY+0@vger.kernel.org
X-Gm-Message-State: APuU4Z/NvxYFIXKLXIMcuJCP1wOh/D92EhwAxhTNc5VGaSgJixnm2UkY
	VoQLzDcqcVxOeJUw8F1Y+ZNN3p9GyLwrv2tOa7qKU5SRd9wYTbZ+73RFeurT+NDaM3g=
X-Gm-Gg: AZFdTZcAY7HmgPxkRFVyyjEEIbiujXNVAIS+X3RyO4PRGFILm+u7LlSGWhr4qLExTcd
	7taYF/d7p5EikIBzo4zpbdMGjsI9PPGCl51Ky7T4qL84VD8CSR2aEv3oato8L7LwkCYFgbCjJNH
	bEavfOGhWY3EOUol/F03YdrQEdzvblLSEplJlXfdBMucc6RCfYx3HrDLP9mp3Po1Sxd/EXIH1YY
	Ke68z9HXa8pog+iKiQD2Qot/8cjIOjNUJdDbmTVEBBptEjFoUAXBVZmRcBf1ji/YDuktEQ3Ok1H
	jfWtzguaM3RMDtkO9AvB1pUUJQ6lIFRniMcrWC7IfQnyAx5KvDhcmjvHBCPtKTP3tBnZ+PzYzeb
	7hCP1dmwO1Nr0SOfT1c/GpA5lG/HxuQTn0OgEM5abk/0CKjyvfn9uEbie5FSR0I8Wler6W+VoeI
	UMK7vd8uP7Rx/AuHbcOQCqYl/E2QXMD5bsUv2U3t6W0ecbAFBvitf0j22RTUiEkbILh4vhwPGPK
	HbE/lTz82O7wfMU0TPJNcfuDzGFb6xTCwd1PW0SIQaT7OF1YmkfI7DbAWhPRR3nb71lKhuIPblv
	6WSsDjUOaHpwsQ/2gK8qURPRowsk5JSWLgrDXKJsq16Xfda3fWomWV9Hx683CqUYQHSi2g==
X-Received: by 2002:a05:6512:3d1e:b0:5c1:7a17:6f69 with SMTP id 2adb3069b0e04-5c37b6a6b4dmr6806e87.6.1796255483550;
        Wed, 02 Dec 2026 15:51:23 -0800 (PST)
Received: from thyme (91-159-24-186.elisa-laajakaista.fi. [91.159.24.186])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bcf332c9sm10148888e87.7.2026.12.02.15.51.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:51:23 -0800 (PST)
From: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Bart Van Assche <bvanassche@acm.org>
Cc: Alim Akhtar <alim.akhtar@samsung.com>,
	Bean Huo <beanhuo@micron.com>,
	Stanley Jhu <stanleyjhu@google.com>,
	linux-scsi@vger.kernel.org
Subject: [PATCH 1/3] scsi: ufs: core: Set CLKS_ON when ufshcd_gate_work() keeps clocks on
Date: Thu,  3 Dec 2026 01:51:11 +0200
Message-ID: <20261202235113.1632498-2-vladimir.zapolskiy@linaro.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202235113.1632498-1-vladimir.zapolskiy@linaro.org>
References: <20261202235113.1632498-1-vladimir.zapolskiy@linaro.org>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

ufshcd_gate_work() returns without gating when a request is active,
the device is busy or the host is not operational, but leaves the state
at REQ_CLKS_OFF. ufshcd_hold() then queues the ungate work, which
enables the clocks a second time. This powers the PHY on twice, and
the next host reset powers it off only once, so the PHY is never power
cycled and its calibration fails with "Failed to calibrate PHY: -110".

Set CLKS_ON on these returns, as the is_suspended return already does.
Check the device and host state under clk_gating.lock as well, in the
lock order of __ufshcd_release(), so that no ufshcd_hold() or release
runs between the check and the state update.

Fixes: 1ab27c9cf8b6 ("ufs: Add support for clock gating")
Signed-off-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
---
 drivers/ufs/core/ufshcd.c | 21 ++++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index 7d0e60e07302..3ec8e27df554 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -2056,6 +2056,7 @@ static void ufshcd_gate_work(struct work_struct *work)
 {
 	struct ufs_hba *hba = container_of(work, struct ufs_hba,
 			clk_gating.gate_work.work);
+	bool keep_on;
 	int ret;
 
 	scoped_guard(spinlock_irqsave, &hba->clk_gating.lock) {
@@ -2073,14 +2074,20 @@ static void ufshcd_gate_work(struct work_struct *work)
 			return;
 		}
 
-		if (hba->clk_gating.active_reqs)
-			return;
-	}
-
-	scoped_guard(spinlock_irqsave, &hba->host->host_lock) {
-		if (ufshcd_is_ufs_dev_busy(hba) ||
-		    hba->ufshcd_state != UFSHCD_STATE_OPERATIONAL)
+		/*
+		 * The clocks stay on. Do not leave the state at REQ_CLKS_OFF:
+		 * ufshcd_hold() would take that for "gating done or running"
+		 * and switch the clocks on a second time.
+		 */
+		scoped_guard(spinlock_irqsave, &hba->host->host_lock)
+			keep_on = ufshcd_is_ufs_dev_busy(hba) ||
+				  hba->ufshcd_state != UFSHCD_STATE_OPERATIONAL;
+		if (hba->clk_gating.active_reqs || keep_on) {
+			hba->clk_gating.state = CLKS_ON;
+			trace_ufshcd_clk_gating(hba,
+						hba->clk_gating.state);
 			return;
+		}
 	}
 
 	/* put the link into hibern8 mode before turning off clocks */
-- 
2.53.0

