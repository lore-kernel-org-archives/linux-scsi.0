Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627398;
	b=l+YNSnc9rbUX8QeZBq7AH0eU/R+8RzpnifHYICKJ3QZ28TdWv50NZR/TsK9yg/JDJt0x
	 gNzkzlQT0U3tj8Fe2nU0z+/jz5w0e4DS0IOrqUlsTr+XlHRejGnSjmyCd/EPw2qgyVffN
	 Rw7adduF94DJcS4DhkHQft8mlkM9UCAdhnx9Fz3XoX8mau7P9JIwoxrW3CT34DAjRZofA
	 ma45wEicTBrIU5Q7UEcCC6nKjzKOv+Ma7NQSiSfrzSj35CWPHFb3OVQtybzHFDIZSKYjB
	 XJXbyfJm6rlWWdIaqYSrK5/pr2scr7CeEiiOVKt1fwHAQwRXgsk/zxXHiq0nK+DQMMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=pItdh4OlgKkZr+DNXtpwwdI7u35EjNbdw/mXL/ox+UM=;
	b=5E5PVqTMuQRlw90vdbxY/UVH1nckbznTJ15tX4nBCfzF++lLL3b/mnuNH9KM0TzFqeNS
	 QTXWqU25JgOBIa3l/ZPdASgDM+Z4fWR4ngVENse7cMXw9YL2QySTjJ3CaIsBzWHFsuSBx
	 ZQ8Ur8U2PuTkOqr7VN/1/O6fXrcGiZ+QUqBZ3AV48Jpt/K2fY+CiUlMKkQPFH0Apy2VTo
	 w8IVHjJHxfwViHH4W7RoBdIO8m+8jk0aTnphs2V1G1w4NjvCrzFXvXFccvtZ4FJafFQNA
	 VoRH18CVQjZ6bw2dsZCW6gSAiE8Q0ToP6Z1u6VxUkzr2xETmv/0FYt6+i2jTAsm+NCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mMUPnHOW;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 816DF606A6A0
	for <linux-scsi@vger.kernel.org>; Wed, 30 Dec 2026 10:43:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 816DF606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mMUPnHOW
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c59da68672dso1128252566b.3
        for <linux-scsi@vger.kernel.org>; Wed, 30 Dec 2026 02:43:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627397; x=1799232197; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pItdh4OlgKkZr+DNXtpwwdI7u35EjNbdw/mXL/ox+UM=;
        b=mMUPnHOWxuG1dMb7l16BIXW/2DYVGBVa0VWj/ag3bNZrJKKh6GpA22Xz7ia3Jnnd2L
         JgM2MId5W0gfYeT1AGFarbyZQaoyTt/Z2pMTeuuLtD4OW4gE8CwvIbae2JpwrMvEiZm/
         bPWnAE/b5gCxeFvRjMGmC6pfy7UvNXkxDNK1xF2CEuVyxbA8zMVjUQZXITMypZbjAc59
         HDsu+Dyv06QZAzALqiGU6uA1+AFb1lMS78piZX+cC9vGJI0RdsElGDb/QN45uWOEfuN7
         QbTrAQ6cuVfoh+kS/MLzxvPZ63sKKtV2s8WRaJKTUzfb4itizYLuxJbDG9KzkqAR3mfA
         BuhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627397; x=1799232197;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pItdh4OlgKkZr+DNXtpwwdI7u35EjNbdw/mXL/ox+UM=;
        b=H/9KAMnbmWfQaLkwKU2DEY5YSSqXBN7+UIreKo9eaw5JSoR+ex390Q0BR7ms99P4XC
         NvDdyWGmiKiB7Lza6uM0JzN4Ni+ReQUd36EijExDgH5Zrs42QNNLeFNZghSasAMvRZcB
         2ZKPQH8LH7diXgbfgNeN6Mu1GnomENnmNHefRxHACVni52cy5COqk0fyuIRn3fD2hfQm
         oxupYW3LOdoSCkcHy+bKSE5uTHyAjzotf4rE1Z61/qdvOCEwnnoh5/5egsmHA75Kp6QX
         QG/K1hilSl3kzZgaRCzCiJLD1AZ6y/UL4+qE/OPwGfxudiaj+FBMdaRz/EEZrAL7T1Rv
         fGcw==
X-Forwarded-Encrypted: i=1; AL+hErEwY3pe4M9/1N/ycs8uBaZSBHv2jSTbRaiwDpDVEUl38RpfQMyXIO9pov5gBDjB5NhGc/+UR0pzZ0UC@vger.kernel.org
X-Gm-Message-State: AB4q+uFb+zDibZH7UWpmHd1TVp6scgYD//mvISRYxxo0Kn1DICJV2lZ0
	tU0/rHMc+wx5MNRgYGOt+uJAvkqOr/PbtuKEv4Dty5mCf1MibSmZjiNPzTZvQhWY1PE=
X-Gm-Gg: AZFdTZc+nRwp0Px/AoKG0qn+zIe+uhnVzLl+fARd+Nfd/oqKl/rS4qsGN3mb9MX+4IN
	N6MKsplU9+ULLRdQEI0EhYmo4880ZPb8MjgCd0y7f0W7Pyio8U3lAoDaEMYAnEK9gZoLfJn7esl
	cKjM6yWcQ6tOSoBXXUYspungLJMd9aJn/PmSv+VBRT+jggA6/xBrG92q5ovrMJQA0QFx2aZHwxZ
	N4ldid5I041wap8I05GilsXrI38y/vD+51CQGQda38P5Wz+bk+uinbvw29ogar/0+DyzSK8D/E8
	rj6i7nPmxOGjxS6Qt92Lq6Lps0TAB/UCL0RXLt6OXAlEX2bwsEc8jkBbLSKLzSWxo74q65bjZRh
	aS2XeV0ZiyEJwlMrGFKAi8J/qXFVZzr7DlyI9aBFHQ+46YuUPwlYJwkJCARAU2ugWy/KDikt5ux
	DBrBQv87gDCBZQfZKkydhE4w2PGX3ls9vjFKLKeo4ZD2UwSsz3/k5ysKQS7sJQVbU1ISDAbhvAj
	lyh7wKaILfnwTY0Swq6SOkKeluEGmEOStRkPZTOJfT+gtDEZH4FQ8F41sjeSzCi046E6pRlPTaB
	huQLRjavYZVc2LlaB8gc6hVoI/MjuIc0zMmVs9Ls0qvj1seg5EIAGfqVNgu3hIWYQlnMc0DSu3G
	gfPkhYEkNiqnKvObcNpNcxRt9FA+OmIZfNu/ZW+w=
X-Received: by 2002:a17:907:c613:10b0:c5a:965e:915a with SMTP id a640c23a62f3a-c5a965e92admr14458566b.40.1798627396899;
        Wed, 30 Dec 2026 02:43:16 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376ddsm939430466b.55.2026.12.30.02.43.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:43:16 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:43:09 +0000
Subject: [PATCH v2 04/15] scsi: ufs: core: export MCQ IAG register helpers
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
Message-Id: <20261230-blazer-ufs-v2-4-e7a333deffb9@linaro.org>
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

ufshcd_mcq_read_mcqiacr() and ufshcd_mcq_write_mcqiacr() are kept
private to ufshcd-core and ufshci.h does not define the UFSHCI 4.0
CQxCFG register (offset 0x34) or its IAG assignment fields, forcing
modular host drivers that wire per-queue interrupt aggregation groups
to duplicate those definitions and MMIO helpers.

Define REG_CQCFG, CQCFG_IAG_MASK, and CQCFG_IAGVLD in ufshci.h, move
the ufshcd_mcq_read_mcqiacr() and ufshcd_mcq_write_mcqiacr()
declarations to ufshcd.h alongside the CQIS helpers, and export both
functions.

Reviewed-by: Bart Van Assche <bvanassche@acm.org>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufs-mcq.c     | 2 ++
 drivers/ufs/core/ufshcd-priv.h | 2 --
 include/ufs/ufshcd.h           | 2 ++
 include/ufs/ufshci.h           | 6 ++++++
 4 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/ufs/core/ufs-mcq.c b/drivers/ufs/core/ufs-mcq.c
index fe203a948bd2..7b9cf420a6b9 100644
--- a/drivers/ufs/core/ufs-mcq.c
+++ b/drivers/ufs/core/ufs-mcq.c
@@ -277,11 +277,13 @@ u32 ufshcd_mcq_read_mcqiacr(struct ufs_hba *hba, int i)
 {
 	return readl(mcq_opr_base(hba, OPR_CQIS, i) + REG_MCQIACR);
 }
+EXPORT_SYMBOL_GPL(ufshcd_mcq_read_mcqiacr);
 
 void ufshcd_mcq_write_mcqiacr(struct ufs_hba *hba, u32 val, int i)
 {
 	writel(val, mcq_opr_base(hba, OPR_CQIS, i) + REG_MCQIACR);
 }
+EXPORT_SYMBOL_GPL(ufshcd_mcq_write_mcqiacr);
 
 /*
  * UFSHCI 4.0 MCQ specification doesn't provide a Task Tag or its equivalent in
diff --git a/drivers/ufs/core/ufshcd-priv.h b/drivers/ufs/core/ufshcd-priv.h
index 99f654b79035..f94084f7c118 100644
--- a/drivers/ufs/core/ufshcd-priv.h
+++ b/drivers/ufs/core/ufshcd-priv.h
@@ -78,8 +78,6 @@ void ufshcd_mcq_compl_all_cqes_lock(struct ufs_hba *hba,
 bool ufshcd_cmd_inflight(struct scsi_cmnd *cmd);
 int ufshcd_mcq_sq_cleanup(struct ufs_hba *hba, int task_tag);
 int ufshcd_mcq_abort(struct scsi_cmnd *cmd);
-u32 ufshcd_mcq_read_mcqiacr(struct ufs_hba *hba, int i);
-void ufshcd_mcq_write_mcqiacr(struct ufs_hba *hba, u32 val, int i);
 int ufshcd_try_to_abort_task(struct ufs_hba *hba, int tag);
 void ufshcd_release_scsi_cmd(struct ufs_hba *hba, struct scsi_cmnd *cmd);
 int ufshcd_pause_command_processing(struct ufs_hba *hba, u64 timeout_us);
diff --git a/include/ufs/ufshcd.h b/include/ufs/ufshcd.h
index c0f99c08e072..41431b4c690e 100644
--- a/include/ufs/ufshcd.h
+++ b/include/ufs/ufshcd.h
@@ -1524,6 +1524,8 @@ void ufshcd_mcq_config_mac(struct ufs_hba *hba, u32 max_active_cmds);
 unsigned int ufshcd_mcq_queue_cfg_addr(struct ufs_hba *hba);
 u32 ufshcd_mcq_read_cqis(struct ufs_hba *hba, int i);
 void ufshcd_mcq_write_cqis(struct ufs_hba *hba, u32 val, int i);
+u32 ufshcd_mcq_read_mcqiacr(struct ufs_hba *hba, int i);
+void ufshcd_mcq_write_mcqiacr(struct ufs_hba *hba, u32 val, int i);
 unsigned long ufshcd_mcq_poll_cqe_lock(struct ufs_hba *hba,
 					 struct ufs_hw_queue *hwq);
 void ufshcd_mcq_make_queues_operational(struct ufs_hba *hba);
diff --git a/include/ufs/ufshci.h b/include/ufs/ufshci.h
index c3537bb544ae..c3d6c3961e61 100644
--- a/include/ufs/ufshci.h
+++ b/include/ufs/ufshci.h
@@ -11,6 +11,7 @@
 #ifndef _UFSHCI_H
 #define _UFSHCI_H
 
+#include <linux/bits.h>
 #include <linux/types.h>
 #include <ufs/ufs.h>
 
@@ -98,8 +99,13 @@ enum {
 	REG_CQUBA		= 0x28,
 	REG_CQDAO		= 0x2C,
 	REG_CQISAO		= 0x30,
+	REG_CQCFG		= 0x34,
 };
 
+/* CQxCFG - Completion Queue Configuration Register */
+#define CQCFG_IAG_MASK		GENMASK(4, 0)
+#define CQCFG_IAGVLD		BIT(8)
+
 /* Operation and Runtime Registers - Submission Queues and Completion Queues */
 enum {
 	REG_SQHP		= 0x0,

-- 
2.98.0.rc2.307.g244b56dba8-goog

