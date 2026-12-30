Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626700;
	b=ss7NN/PDGPQH33kK9xL6SOSgJu3hhSpQmm+aeYaG+Lnm5yMYWKpwVFTy1tr/6kNq0slu
	 +rI8FYui2QEjlfgDUWv4EjKmhi8WxIjlhKRCrGvFr6/QqVLDChtbDvB7S71DsR2PQwNaR
	 PEFWgjIq9hPlRb4OL5jkDmhsaGGndWjslUSZiGjUR1QbCQmeRtil79hec38YrQbAaZhtM
	 yDlq0U6QFBqKt94BkSGkflccH2c4jW+O3p6xv6SmAVvPsVBvkj/ocmvr9QekRNalmN0An
	 z0SQ6TrEuIvhJHinMVEQBXVN5+m2GYSRsFhBVGMj8TtFndIvCYV8EfthxPCnUdygdow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=ILzflBiGxQiHX9wB5s6SuvaKCwgNxK57uY7pH7QJ/io=;
	b=L6mojUSK26Ldv5sIVn3FKta/Bozb2mb48FzO4YdmaCdhxMAhUtOpxTegySIcZakXRaFq
	 kcxMZpuEbzne1AsdZS7rPzXpSLBs5fzf49vMqTS9QzMirBcgECT9DN9qXQNlOLekCIAL0
	 lxR+gazpw8bK2lQLJ6u3wp8m3XPp9MavHV5cuNANVmQCepYLgmCsMfAuusKiVGfz/wTvw
	 3vQ+u0DiIGwRs9BaELPHdab4ZDcgrP1EY6FB3oSyT2ESbjCe0W2Wkn0lZ2Nr+9ssnzJ31
	 sWKsEiTMgHH0KCuhAAlF1TSjXiBzj5rKIpgJsToT/FdHg+RDUEB2pK+UJOIICkXua7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LFV1r4n7;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55D90606A68D
	for <linux-scsi@vger.kernel.org>; Wed, 30 Dec 2026 10:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55D90606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=LFV1r4n7
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6d695597f12so5120702a12.2
        for <linux-scsi@vger.kernel.org>; Wed, 30 Dec 2026 02:31:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798626699; x=1799231499; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ILzflBiGxQiHX9wB5s6SuvaKCwgNxK57uY7pH7QJ/io=;
        b=LFV1r4n7ZQ6yHeg/XAASnI/qAvfU21SWZNv6kibiviO/cpTOLKd6xXqjft6Ti49SI6
         tyNl+iycY3RpPnjnu4lqBuQC/LtSpSCYjgUcOYe/GmUrczPk1Y+d/1+vQ0yYwtCvroOf
         vDdKpkYilAzpxB0FOMraaOPqQ1+rFhCpuHTcDhN6rg6S5iJV797eQu+g79eGV7oOhu/0
         EaJD4NtaAe30zgPqxMC54bFN8Stdspj5Q3Lkl3tR+43xEvafkMSa7NILbYY3dX0xAzyX
         QIWYPmv7pBax2bHc3TZvJzl8aymHW2JzBwhaAXpdthtDiSTUJ/LlnTFZ1myJq+txQNXk
         DN0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798626699; x=1799231499;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ILzflBiGxQiHX9wB5s6SuvaKCwgNxK57uY7pH7QJ/io=;
        b=MMIUer32XVPNvt4nVdHE5wzy5e9ODzotXeX70auL03idzSkvV+tivafqXggPZxNCmo
         dZdREeb4Jx7+kiPkC7fAm6ziCgKbgzZ5Og2Y6fteRs1K86sPCdHs3TOOtyjeuGWPcNk8
         B9oOAmn12TkF+nveB9WzFmmnOcRo1JTp9JcKn59h5H/BcpDjTR1J2YINhcvysPN4dKfo
         0qhkF+QEEuY+Pr9DoZbTFqb+6fhImpbK5rDy4V6yCj5tGickQ4m2uXKYAY7IMl8QDG4T
         rkimVbhe7W3WB8xrudkwWfkBvOHpodRIPFN+mFHTsSkkD/6dvOgVIdjk1BBpSngKZUXO
         y7lQ==
X-Gm-Message-State: AB4q+uHsyh9b7iX3QMYoozHYuZlYqT92fJW9vwOZDbV26hWxKTz6XosL
	SdSTD+J7QIr0FZA1S/fJhI3UDeFIuse6y2aTPFpfRWjUsKeRN64gwmlF/J8UdgsLPU0=
X-Gm-Gg: AZFdTZfjo2/F+moGs5BZPfmIzkl8VDk7DvWaZVvBAgzNoU+/gB6eotgnXHsIfKvRL7q
	oplHyN0toRO9EulvI1Tffn7H+lwPGPP7wTdoMx0D1jtvMeG1dVNwsQnexK9emer6R6lDiD508Rm
	xrfmHmrEE21S20oIBDk02xaQ3jkBBmr4/F3j0oI17aC2q+tQ0Ee2zsZinDlq6JaTokAexz/x1ML
	3rKAjymv5+e0slNDLY+I9939bovxInbo0yBO66bYNWaRAnZjF48b35UPslEfXszsaWqIKOKYEFn
	3e5iGvhd0YI6FyzOYqfE5FTAGncj+WN6k9tgoFNP1BYqHSBEAOvw+LvxauQZ7kBoT52iP+hiBrw
	HrT6b+MxysvZxO2ED2OP0wCdL7LdpWrYjRwb57uMDmfraczgYVb1SbxeTB9CF1uMP4T/zgQnk/E
	ROI/GKr45oiUctfLkrop1+xcD0EgO/Dk3TTihmFMVLxPs6tov7qSb2xjdPdiLeaSTUh9XiQELyk
	FmYNnwiJn85JdAKZCSpPIgFLGGgSG6jUQcp1HwSLq+YFjW2geVHA2hgFMvMf8Kkf6NXbw9y4n7O
	ipvcUHB/WQ85QvjBxhIAAbLJix34YZtMpZ92pMR4x8ip3Xyewi0B7CJJEWtExW6UujzGqeOQYxa
	pu2X7RzR6BKaSlu4VUM2KBu3B/ltyXR9Y4T9Kswg=
X-Received: by 2002:a17:907:72d6:b0:c55:92bb:2368 with SMTP id a640c23a62f3a-c59ea5e3040mr1464697666b.1.1798626698678;
        Wed, 30 Dec 2026 02:31:38 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb191sm975822366b.30.2026.12.30.02.31.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:31:38 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:26:34 +0000
Subject: [PATCH v2 4/4] scsi: ufs: core: enable clocks before IRQ in EH
 prepare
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
Message-Id: <20261230-b4-ufs-core-fixes-v2-4-7be11f7743e8@linaro.org>
References: <20261230-b4-ufs-core-fixes-v2-0-7be11f7743e8@linaro.org>
In-Reply-To: <20261230-b4-ufs-core-fixes-v2-0-7be11f7743e8@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Kiwoong Kim <kwmad.kim@samsung.com>, 
 Chanwoo Lee <cw9316.lee@samsung.com>, 
 Sahitya Tummala <quic_stummala@quicinc.com>, 
 Stanley Chu <stanley.chu@mediatek.com>, Can Guo <quic_cang@quicinc.com>, 
 "Bao D. Nguyen" <quic_nguyenb@quicinc.com>
Cc: linux-scsi@vger.kernel.org, Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2

On hosts with a shared hba->irq, ufshcd_err_handling_prepare() can
trigger unclocked controller MMIO reads in ufshcd_intr() while host
clocks are still gated.

This happens because ufshcd_err_handling_prepare() calls
ufshcd_enable_irq(hba) before sleeping regulator calls and before
ufshcd_hold() and ufshcd_setup_clocks(hba, true), allowing a shared
interrupt to read REG_INTERRUPT_STATUS before the controller clocks are
ungated.

Move ufshcd_enable_irq(hba) to right after ufshcd_setup_clocks(hba,
true), matching ufshcd_resume(), and skip enabling the IRQ if
ufshcd_setup_clocks(hba, true) fails and rolls clocks back, while
keeping it ahead of ufshcd_vops_resume() (which ufs_intel_resume() needs
for ufshcd_uic_hibern8_exit()).

Fixes: c72e79c0ad2b ("scsi: ufs: Recover HBA runtime PM error in error handler")
Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufshcd.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/ufs/core/ufshcd.c b/drivers/ufs/core/ufshcd.c
index 98fdf072d76f..24a2b8f14ccf 100644
--- a/drivers/ufs/core/ufshcd.c
+++ b/drivers/ufs/core/ufshcd.c
@@ -6870,6 +6870,7 @@ static void ufshcd_err_handling_prepare(struct ufs_hba *hba)
 	if (pm_runtime_status_suspended(&hba->ufs_device_wlun->sdev_gendev) ||
 	    hba->is_sys_suspended) {
 		enum ufs_pm_op pm_op;
+		int err = 0;
 
 		/*
 		 * Don't assume anything of resume, if
@@ -6877,13 +6878,14 @@ static void ufshcd_err_handling_prepare(struct ufs_hba *hba)
 		 * can be OFF or in LPM.
 		 */
 		ufshcd_setup_hba_vreg(hba, true);
-		ufshcd_enable_irq(hba);
 		ufshcd_setup_vreg(hba, true);
 		ufshcd_config_vreg_hpm(hba, hba->vreg_info.vccq);
 		ufshcd_config_vreg_hpm(hba, hba->vreg_info.vccq2);
 		ufshcd_hold(hba);
 		if (!ufshcd_is_clkgating_allowed(hba))
-			ufshcd_setup_clocks(hba, true);
+			err = ufshcd_setup_clocks(hba, true);
+		if (!err)
+			ufshcd_enable_irq(hba);
 		pm_op = hba->is_sys_suspended ? UFS_SYSTEM_PM : UFS_RUNTIME_PM;
 		ufshcd_vops_resume(hba, pm_op);
 	} else {

-- 
2.98.0.rc2.307.g244b56dba8-goog

