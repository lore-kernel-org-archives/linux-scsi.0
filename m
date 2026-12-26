Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273159;
	b=qRoWT1GUr/6QRmHgLCaQe25ASN0+aN8AgiX4ezmKmHJpn1mbOhLuTvrOLT0JGckEs9hk
	 OSJyzv+Qian2wz4Uv+A5TW91kybjsBb0gH4r17gYMihuC8FMcQvE15ZJfunAllHSumqIt
	 tXCJawOTxYmjk8nomoJsq93pZ7ujbtObJKPvyv8lrGjQXIbkduSYRp0Y48iO06RSnFta8
	 YhKQbX5bXnjjn3Gs1sdYQtBTBUhQ4XfYAD5HmM8h+lNXWaTvMvzbqa2sAYQ+G7wGwdhC9
	 Jry8IMpRelgHzAuvnz/FkHxrqKFZkhlSy83i5ope+vsQlYmPHi7v99+T+3AjFY0yNXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=YsnELRTUoqm16yn+k6a455miKQIijJvbY8acBuJuwog=;
	b=srOna/2Y9vXhVANqGA2u4ryD7Dsd7Trx+u6LNcVFjQWr2Ut8COTxF/aLw7dDbx+BwYR0
	 TsBQbtGF8Q+sBZ7HiXTaU8M7xvPhtLoc20Gxy9vBRy7nWWYojcuA+TAGMRZHjwtrDyuI7
	 UQIwspyhmcGptoy0H1s+W2oLPzYJ6lwPvbunmH5cckOtdH7qGlVgfq0JqBoWChpoEVyrB
	 4Wzdkx54zSKXztOdax6CTh/Qf/Pzp+1avmyRjYCu8efbiSnYDJ75lYI2lLatt21q8G1OH
	 m5kRsKLuHlRXhs2fSTSc/S1f96fW1JdPXSXH9UPyl4eg1kE5jFkIDl7mIU+t84S61fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=E21xOxO8;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FE24606A31A
	for <linux-scsi@vger.kernel.org>; Sat, 26 Dec 2026 08:19:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FE24606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=E21xOxO8
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so4257949a12.0
        for <linux-scsi@vger.kernel.org>; Sat, 26 Dec 2026 00:19:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273157; x=1798877957; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YsnELRTUoqm16yn+k6a455miKQIijJvbY8acBuJuwog=;
        b=E21xOxO8f+lEqZ2MN5PNDnBlLeJaroxvhx7/eyXUFneK1mmX4ONKhJWt9QwPuiXRT0
         U8vAuVhGHZdSPmUbA3pAJRxUVyhMzhpOgCoCJElPjCKd9OsQ8+Sq+XVFXZQZH1cPvBJz
         Hz1JLLpgnAitQCfbEcx1DkNZ5uSddh9mEbO+C2VCvpf3C7gAELipJ+stqgnhXC1qPATX
         63Gozt9Rlj08R7O+3Ocg01NDJ6ryy5OL2Hk1kXE3Aolt/smNVomGmcIxKHPF5CJdX+qA
         5yBPKLYD4btsStcxs7ZjV4njzj8edhYAmLs8UMIe7/JieVYaLmQ3yjVsa5KrPOs6r0PH
         R/dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273157; x=1798877957;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YsnELRTUoqm16yn+k6a455miKQIijJvbY8acBuJuwog=;
        b=c600C4rJb/t+VxuMa5Q4i7mLg6F4p6n4bXwM1PwDlJMfjuGSgHpiN7ULCCNSvKKQr2
         5aZ33kC5hzTw2fIweHSOnzlr5S8t2KwT7trIkCNxv8lHb/OtSb9yBAOLPLqIPjO6Mq+y
         VokfbzgyIiAopUQAFwxMIcMuOslhX6q+mKKCYyKknRmeWhY9ii3lQngdts6kir2UF4Nl
         Q7WlzTW8alxajzMHhpSEEPdFIsc74DPDDi54d7MT+nNb/2H7rQJR8UZ++mzlk0TFUoej
         wziKGM+JftcWuPrQ+zmMEkVwGYbUrEACPQdslTGAdYtM14BNplljuBTy9TYJK34Imp5C
         tvCQ==
X-Forwarded-Encrypted: i=1; AL+hErFgTQcrWrOCtM5KiSSe4ZXg06w7UJaF4M5k27Z1BqcrHhrM6Knk3GqllEhAQFHWspUINyYo0kepGQlA@vger.kernel.org
X-Gm-Message-State: AB4q+uGn5extkOnhGLPwdxECJqVBYuWwOnruUb0eSW7IneTHoZKi2RrN
	Bfk0qfsOQhNtavEFzwnAH1yewxh+ln+2tol7ZD3Fz/3TH+2oL3/TdjpLExZrgdBZB/163V7qQW9
	Z8rV/pjs=
X-Gm-Gg: AZFdTZdILPGmSI0lHSG9mVhyia4dQ4b87tlolHb/41OLekOOM5K92Skx/dciFfOP2MM
	gDGk1smgnfY5H1F+qwFdVSGYS571kcOGSn8HNdrf+HHBscnzjelrGPiLFh8C35iSt9/ANiHdMVD
	Twll/46IAZno6+3vtVHPAEuw3j8PZ+j09+c2qAcqztOdvaLdJRxH6kbJeWHtw0n4y0OKyXiFWDU
	SGxwxu+HJnp8NIVVoIH64xo6918F2nukczogKr5CcMeiDZpaW5sdozNso5OpbQjX+503A5WQXC+
	H6YdnoIxODHBgmPgWNJB4bz9XwCICzmDDcWtLqC2RpPadvfcZVmLzcPYEKB/v8IZ7MYjcFD0Q05
	ODcFzDu607/vlSvwlEL2KqcOJggECc96NGDpv8vtaiSLIhjwNInZiN8k6ZOVtOlFEWCAacuT9Sg
	r1q9p2ucOjL6IYQJtB07hnwymyrUP77Fe3LeIUbeJWiED7uG5jYF7/1YhE6HeaOACMjoAWjn7yu
	raVnwNP2yFiswjCkrzHs+X3tJbkk4J8aS/NwiQfdNJ9Fz6dg4fP3cG/ISKVTi1lL7OcNNwVmFB5
	ulbsLzfPHXHp82ZN3XMqDLQrf5iH4ZYw3NwQbea29Jh1yPtFKWScOoElqLCoR8JV3fL1eiQvA03
	W9yFlWI8liH1U8/iPBgp5p/+HUyIkTNcLuop/nMQ=
X-Received: by 2002:a05:6402:4518:b0:6c6:2dec:7017 with SMTP id 4fb4d7f45d1cf-6d2ff20be1emr7236061a12.14.1798273156790;
        Sat, 26 Dec 2026 00:19:16 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d47381a24fsm3257975a12.22.2026.12.26.00.19.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:19:15 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:19:02 +0000
Subject: [PATCH 04/15] scsi: ufs: core: export MCQ IAG register helpers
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
Message-Id: <20261226-blazer-ufs-v1-4-b40144510d55@linaro.org>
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

ufshcd_mcq_read_mcqiacr() and ufshcd_mcq_write_mcqiacr() are kept
private to ufshcd-core and ufshci.h does not define the UFSHCI 4.0
CQxCFG register (offset 0x34) or its IAG assignment fields, forcing
modular host drivers that wire per-queue interrupt aggregation groups
to duplicate those definitions and MMIO helpers.

Define REG_CQCFG, CQCFG_IAG_MASK, and CQCFG_IAGVLD in ufshci.h, move
the ufshcd_mcq_read_mcqiacr() and ufshcd_mcq_write_mcqiacr()
declarations to ufshcd.h alongside the CQIS helpers, and export both
functions.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufs-mcq.c     | 2 ++
 drivers/ufs/core/ufshcd-priv.h | 2 --
 include/ufs/ufshcd.h           | 2 ++
 include/ufs/ufshci.h           | 6 ++++++
 4 files changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/ufs/core/ufs-mcq.c b/drivers/ufs/core/ufs-mcq.c
index 0cabb07a1259..9cc8664baf42 100644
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

