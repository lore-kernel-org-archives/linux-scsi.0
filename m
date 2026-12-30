Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627398;
	b=txxnJXvOfJWUdt/lyAgi/RIuv94WP5u/f6CyiSA9qHOeL5NSQJYgF/Sx+UwYa7lmr2iX
	 6gva8v15vaSM4W0Fjoggjp6xSERqqvp3aOzFISauEqbJo5YCA1Q3Hx0/Tlsw7lnRYrvv7
	 L5pnMeE+LuyM6vXeu6R6sEM0/PG36u3HKaslkZY7/qo/HxDWob9SOpJxyhNs91Hw/w8Gz
	 d2ULJ7zIpNhW1djN83PdtJrbjltpo1b899btAP6s8h1jMJKUCZmy+dR3Y6Q9/o+Kbz3sT
	 M5dt2VAwVndi8Op0HqvFDzkXkYrEFB+TlNaw+nf+HOB5FhaUgztisseEuXTJDGP1pMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=zjMQdUW4Uh3XZk68E3qhVt8wlEpHoXLP0m/HjDLXq7A=;
	b=E2gCr40oO5eXXXoW1bHCjYRAWFmJCmBM4YPBuGqrmVoYVmaDbXoYW/DjUYiit6d0Ngmd
	 dwHRxOxhI1wWYnH2tkt0pvtSc3zyA17YCd5vlUrfPXRjSqJrtiOPuWy3eZtpk/v3W8hVq
	 AyI4rl4oGn5+NlehbrBW39sDiiqsso6a9VoR4mv5SFkX0Ta5v+9TH7fuyr+ZtD2B5f68w
	 L9sHJTNF4JhdtZK+Lwo0XdfS63SsjjrO5LoXe+eWpiWkHMHgSDbCbF2TaNFtDIB+/CAIF
	 xglP7EipGIJJNJE+mKCsLOJZe9uJG+C216vF8iQil03N4NQ1YTAE37Q8zijC7Nvw+FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jDallYPV;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3A0A606A697
	for <linux-scsi@vger.kernel.org>; Wed, 30 Dec 2026 10:43:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3A0A606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jDallYPV
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c598e30a5a8so1003903066b.2
        for <linux-scsi@vger.kernel.org>; Wed, 30 Dec 2026 02:43:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627396; x=1799232196; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zjMQdUW4Uh3XZk68E3qhVt8wlEpHoXLP0m/HjDLXq7A=;
        b=jDallYPVBRDl+FyylFALsw9+dt5rQ/FQdf13AXaF8xA6P2v5KI1r3CMD95OB7RFTsY
         E4n8kVFbpB086B05DLL+TrVyU+OmHgywsR/yM7RnFxZHd6ljOcNHnOwOEls3W9t63uI8
         Spv8iJo8ojxJKzix/De8Y+E97MeYXmVfaImnWiJnSIR+fbe/LaLIrRn9KrWPAJSvRmT1
         Xbf/Rb5FPmufLSEUMuZK70SozZ2LwNJkOZBAC4H21YCS9jAmxEqQoUPxJpWC8TLUmnBK
         2JB7/FMEINyXxNvVaJYefljmpQO7tSlkkAPw/KE9RFgmeEaBmQ/IVYXZlRH/eoQYMzdN
         YoMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627396; x=1799232196;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zjMQdUW4Uh3XZk68E3qhVt8wlEpHoXLP0m/HjDLXq7A=;
        b=esU4ZOgKVfbsE0Egbj1fZ2nfs+m59BpOL9gHEfC/SEvhJVDDN9W49rIobN4+yWqTVK
         zC6PPtxdPE7KeaenrxCEEOfEgGARoQf/hAtKYm9IPD5ue/vOEg/LQmLFq+cg3hg1u1mA
         zknoIMzbVDs7kJde+5lWVHI42t5eVmYLulEjwBA6SGewnxnPv3XTvT/F0OCT9RNMjN0G
         opAinfWk918lDHhYFF+FvqyYCZ63Y1vLvpsKsPpUofOtj2kUIz3pFaoK3qhBGHclHMwW
         gzBCXmK0RspGpbN1KpN5q/7mJqQOYjiJJ2phVxbTTf4koLsU786wxFjgR5aVFJiZz/Rq
         OCVg==
X-Forwarded-Encrypted: i=1; AL+hErF1nLc0KISDZaJzAtboIVJ5FTu+3QE9GXnSVqDiGY7tVrigixp3yHNXqsLrD7dZlLXdkPiyf+HNJJS2@vger.kernel.org
X-Gm-Message-State: AB4q+uEbplgF/4STAbAgK/z/ymy9ZNNzm8AJCeBRMrIoexueUJb2aLdh
	rULHjMgmDM6TtXYVtIOJ3lvYa+bnVvV9lneb2XvGvkrDHqNPgsikfJoJO1YIaEQZS8I=
X-Gm-Gg: AZFdTZf1aBJKbhj5/4TfbKVTf4ggQIeVRFu5EPlH9BdlaRFtSFiXf5Io9Fp6J6rx+mu
	O6e991oMCE/d8inJ/NLZ/JbnyUYTTO8pICzbNbUPFnRU6PXYYtSFegBVPlC+ES2tsOmXTziIf56
	I2POFHe1mXOAGmTCoDzxEdElLYOjwYNAU8TwIFaFblRIPg7ykrIfagwzO9xRqrglfqurOlI5Jm2
	h25PhcC2VsAafAT4bF+9Seg9Kp7dYkhfKEKMDd6mp6+80cXULP7ZOYU22c4tnaymzkGPF3xi6b6
	z04WCa4ptzqMu3ImHL95laCS4eiRdCKryX/6r1XhJaXD6I3638ygql9FRLApaP2c3eC50wofEGu
	bCCmc3HxULyBQDhgy0tci3MEemEoBcl6c6lhlUpNh82bjV/DjjscwbGsCmey745V4liSwxTnj3L
	ZcE8cXTsUR1X3Vzo3CwtnHjOh+2A0Igpp/XxyEOzMqzhV+qGdge9PJSEh/zfoUflmOG2C0MAj7b
	26iozTmnnWzkWt3h5K8ROTukGHwbykS0wxPOQ7W73DPFc8yVsmKlwfPMSUa73X0u+dXtVLiXSDP
	dYPbl2Xaoqm8RmXC1pjGTvR9yPwPS0Wd599VxDpW2qdQKIF7fXPkzWfGM39bF8x9VT0IM/vlzFx
	Fn8nAGmUQZp0mUle8Reo7tqcA2si/eVWvZj1cFZms
X-Received: by 2002:a17:907:940f:b0:c58:f229:4522 with SMTP id a640c23a62f3a-c59ea81d0e7mr1553972866b.35.1798627396431;
        Wed, 30 Dec 2026 02:43:16 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376ddsm939430466b.55.2026.12.30.02.43.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:43:16 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:43:08 +0000
Subject: [PATCH v2 03/15] scsi: ufs: core: mask MCQ IAG interrupt with
 quirk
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
Message-Id: <20261230-blazer-ufs-v2-3-e7a333deffb9@linaro.org>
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
Reviewed-by: Bart Van Assche <bvanassche@acm.org>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufs-mcq.c | 2 +-
 include/ufs/ufshcd.h       | 5 +++--
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/ufs/core/ufs-mcq.c b/drivers/ufs/core/ufs-mcq.c
index 2b3de774474b..fe203a948bd2 100644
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

