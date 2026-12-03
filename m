Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306137;
	b=YX9GT8pDA8vDxjfDNWW1UVwgv77TmYo2oTG9QTxbQhDpOXX2w2dDzd73Cxs/Yt/JeVwJ
	 4V+aTbZhI4+/z7Abu7JNzH9DfxrI1ccxPF1nSPKcCqsximh1/GpQywZSCAQuUPLTNI8a2
	 WAW3ezLhWqMCbrNHmM0WYSx5ShnvhdBhdOE8UZB3btiXLl8UHCvExZoh5QNr9gORNG44j
	 YD+9gG6sOLAHE6XIs7st8pyHx+V+J46FMQwudlHx4QLWgwNBzXoymJ1eZGQ1bwTrBS19X
	 MmwgiAd12w8dhQhbB7/MJI8AKkLzh5Zo13g8J5jK8xfsJEMLbP2k0qv3bqP67DWC0QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0hbH/EujRFIITEXdcbEyi8mlbHG7q1cGfTJDmzhiOv0=;
	b=h2T/TcLl6/7+xeYakRfAGWhb7W2J8m5MJLXFezsoy4W2yKJ33aT4bDfFvGklTDounskd
	 Pg1PFZAU+xk/f4ctoOapNXl0yXDFjpyRY15eKozO6iSHOjTutktirjEJm4OwYIEgtxMuA
	 63GES4WdYEXBnmUQB9SGr4Ebw10ICjx4HM+vL+FaGbSk9ctkQGDsCXMxNtreRGhdNtAGM
	 tkXVpu18OPzaoHaYsxWElel3VzpABkfurYbyzPMXnkbriohFaQU9+sk8yyu0eOzw3rraP
	 k4Fw5vwxy3nuKbRNeWwhGRQj5jkcCWfAbjWKDZ2ZO5qehNtEbn5VJdry/OkJ35flJOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="N4lVTe/l";
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80A21606A699
	for <linux-scsi@vger.kernel.org>; Thu,  3 Dec 2026 13:55:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80A21606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N4lVTe/l
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cdb2e0062bbso5305837a12.1
        for <linux-scsi@vger.kernel.org>; Thu, 03 Dec 2026 05:55:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796306136; x=1796910936; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0hbH/EujRFIITEXdcbEyi8mlbHG7q1cGfTJDmzhiOv0=;
        b=N4lVTe/lAr8gJn90NoS5R258j2DILQ8bM57MwHMJ7uU1o+pdEj45I+fFYL8lOQ/T4U
         KMQufShazoBAJc5oS7VO21oVqeXtRlGZ/veaS7FRulKIoJEQJCDbjUHsAbbSgDyc3F3Z
         7IQCZMOUQsjYISeXlSmEeXVtqa/GoEQaFuIa2AEhDnG75RYedJr3FDjt0rxxBfhgHJki
         t7y/uxz7fzC2bPrf9Po5TGGbCTFZP+L7XvW6YC9dD5qyLEbdsPS1rDvl3WYmjeqeRIjr
         ur0q8LLpHFWxI8LZkSpRO4nyixlAs2aMm16VZa2sNnHFMcEB4hn/Rh5PkLQER5ilzPhR
         RFQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306136; x=1796910936;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0hbH/EujRFIITEXdcbEyi8mlbHG7q1cGfTJDmzhiOv0=;
        b=sbdLcKvy6CZoNzwrQd2BoZNfIalFPXIFsKV+Jq3I5gn3mO2dHfaRX2nBmWQ0fJ7K2m
         WzLCk9ugdgqE4BfLOM0frOmQRyJyFwFARuoG077Eqce7Q5jqaIsu15f1vqXv4YokRIg5
         U4t6x8hXSd4Qe5B3zO9VUfml4u7zuKoABhWrTyydb97mgwLNFI2AAfRI0RMOZYNRPEj4
         6auz8OR8kGio3NX1Og0yU+YucAybdK+q+BE0vqnGGB5+D9II5RzOd8mLV2LFjBEjRhbf
         TVLITzB+UEKk2Zc+w2aAW2Xo6DUD+1l+giOirUxBOkV9KEZio2uvKKSNAsKmu6PW1Ie3
         ciRw==
X-Forwarded-Encrypted: i=1; AL+hErH7gMC4/Euq5K/JiQ5t69/0RQ88BmNYjUxLwwKteC17hCz4cq3CY6vjIcCBtPelD3fkJ4ntGLg4InI+@vger.kernel.org
X-Gm-Message-State: APuU4Z9D7uzkmhk7i98j0TP1JRij/F/LtTkzQMSUSLMJnERuFUP0I5Xd
	3QbyMWJ6CzDW3a+Yel+qkAAVX4SiYVVGniAsPLWYBmsE9s4LmoFpbLAU
X-Gm-Gg: AZFdTZe3V/Rd454+NRv0Jg8TN11liacAT6B9IjqODDHFh7P16xWnFS6aomI3+5x2WTj
	R/XjuReUSAa8n5JItJ8Z9JrfiddAQ8fndZTY5DaZorg3O5XY4ZFaGWOPSL+dqBy7ugurfULF536
	PaEByovAJmzxbZAYH5f/1SF7e1IcTILUbi9rD5PB3DzaiuvRMpooEy2tJjdFBx/iWOLA7g9JAkv
	bAn/7dqaSYKFptPwBbA14wzByHDEXWATQGCNtaqGitKrUdgu0L4kCh0yPcxm2fKTnyHC21wM/5F
	4Z9ZgCefPeP+Wi0T5xYxcB9IPD+PTWd3L8BfdZ3YO2cHgIa8iuyHS+3IO/DRoHrBMFvSggWNWS0
	Jo2FjCYBQahfZhknJLtixssed8T6lTEI4IsI66LlVil69dxmLLL/OFT9qKmV3S24T8tAMCpj5fp
	ZkepkSrVKZCjuHqfyHC5Xf3T0/tNP44NjDpTStjPzBw6w28/V6AvC6f5ToJXCC5lAzdM4+iTFWJ
	QvKZHj378gLi3sRiH35wmSmaYI0dMje1xkpM5l/qebeNqb/eel7XF1ufydhEOQrqll9KrgRtSgG
	rPIm/aRZIBF59iay8M7hffsDBbGncY9X81SBgidOO8T8Y138yA==
X-Received: by 2002:a05:6a20:c791:b0:3e2:7c10:d47a with SMTP id adf61e73a8af0-4014c7554b8mr44956811637.15.1796306135804;
        Thu, 03 Dec 2026 05:55:35 -0800 (PST)
Received: from localhost.localdomain ([112.170.44.210])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873b27900sm24044794b3a.47.2026.12.03.05.55.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:55:35 -0800 (PST)
From: Junyoung Jang <graypanda.inzag@gmail.com>
To: Bradley Grove <linuxdrivers@attotech.com>
Cc: Junyoung Jang <graypanda.inzag@gmail.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	Gwanhyun Lee <gwanhyunlee@gmail.com>,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] scsi: esas2r: bound owner-only binary sysfs reads
Date: Thu,  3 Dec 2026 22:55:24 +0900
Message-ID: <20261203135526.1026638-3-graypanda.inzag@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203135526.1026638-1-graypanda.inzag@gmail.com>
References: <20261203135526.1026638-1-graypanda.inzag@gmail.com>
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

The live_nvram and hw binary sysfs attributes have mode 0600. Their
read callbacks ignore count and copy a fixed amount into the kernfs
buffer. A short read allocates a smaller buffer, so either copy can
write past it when the callback succeeds.

Bound both copies by count. Because both attributes declare size 0 and
have always ignored off, keep ignoring off so write-then-read exchanges
on the same fd, such as hw commands, continue to work without a seek,
and leave read_hw()'s per-read HBA command execution unchanged.

An in-house LLM-based agent assisted with discovery and patch
preparation.

Fixes: 26780d9e12ed ("[SCSI] esas2r: ATTO Technology ExpressSAS 6G SAS/SATA RAID Adapter Driver")
Cc: stable@vger.kernel.org
Co-developed-by: Gwanhyun Lee <gwanhyunlee@gmail.com>
Signed-off-by: Gwanhyun Lee <gwanhyunlee@gmail.com>
Signed-off-by: Junyoung Jang <graypanda.inzag@gmail.com>
---
 drivers/scsi/esas2r/esas2r_main.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/scsi/esas2r/esas2r_main.c b/drivers/scsi/esas2r/esas2r_main.c
index ad5de07d1e14..d462b2fde10e 100644
--- a/drivers/scsi/esas2r/esas2r_main.c
+++ b/drivers/scsi/esas2r/esas2r_main.c
@@ -133,7 +133,7 @@ static ssize_t read_live_nvram(struct file *file, struct kobject *kobj,
 			       char *buf, loff_t off, size_t count)
 {
 	struct esas2r_adapter *a = esas2r_adapter_from_kobj(kobj);
-	int length = min_t(size_t, sizeof(struct esas2r_sas_nvram), PAGE_SIZE);
+	size_t length = min(sizeof(*a->nvram), count);
 
 	memcpy(buf, a->nvram, length);
 	return length;
@@ -176,7 +176,7 @@ static ssize_t read_hw(struct file *file, struct kobject *kobj,
 		       char *buf, loff_t off, size_t count)
 {
 	struct esas2r_adapter *a = esas2r_adapter_from_kobj(kobj);
-	int length = min_t(size_t, sizeof(struct atto_ioctl), PAGE_SIZE);
+	size_t length = min_t(size_t, sizeof(struct atto_ioctl), PAGE_SIZE);
 
 	if (!a->local_atto_ioctl)
 		return -ENOMEM;
@@ -184,8 +184,8 @@ static ssize_t read_hw(struct file *file, struct kobject *kobj,
 	if (handle_hba_ioctl(a, a->local_atto_ioctl) != IOCTL_SUCCESS)
 		return -ENOMEM;
 
+	length = min(length, count);
 	memcpy(buf, a->local_atto_ioctl, length);
-
 	return length;
 }
 
-- 
2.43.0

