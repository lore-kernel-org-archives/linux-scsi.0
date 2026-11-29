Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795942601;
	b=DetykSBc65ZxICYMbGnnIglyp5Kehu3JgezTBjd2SvW3tAuCjrPatms8b1jdL5RYRHr2
	 0LaGLWEgb0av9WCfR59F6CTVwSyMb2FbNsIaKFd4xXBG8c943czvEuaWKHPGc3O277pmr
	 F7LmNQP96ZchR4RszY0r37kt9/1KCrUoeRwDw7q3bk+GC/RbC0LMyDiTF5l6bUuwYxZty
	 zoucVNWJvPTsrVbmXUo7EpNlGkK1AE7f3+aEkpZklpLOIPRY1NoROtI4e6ho6YnMjVjzR
	 bNPB2DT/WPDeaATr2c10jcIUOvCUtgSBl/9WxSRGlX+5fio8W8vy6T9bxQvwnBaZNWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795942601;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r189/xtudAnPcCf1aQrsjXgBOLwpJxmS0KHEPXUpSI4=;
	b=dhXtWaVrOATL/V3DOMRnvrvWt59ieb3SDCv8ohlF9pd/UD0QUnxawKCedw+rzO5f3AtM
	 soayALhEyhxPLRSD4dq0JkTHVlo15P0r+DW4MQ+Mqcwg0UHH/so66DsBlxHE0BOatwlA6
	 bS3h+DBx0lLl/Ai748kBDGBjYkVIByuy4Oft9nhga6AmAfYPRA7/DTHR/96La9ZESM/lh
	 PCsE2QtaH66I4KwLbjbQvsU76QxwRFkIkFNk9lwyCRJPfvJRR7XF0/X+oX/C6DuNglnSS
	 YK75hU+/SilHO93dN6J1SqspX/ZSIV5n4qMWDOqRqFMG2UkZpEDw6GFWxrGX4WMXn7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cODvGYgN;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3D3360A2606
	for <linux-scsi@vger.kernel.org>; Sun, 29 Nov 2026 08:56:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3D3360A2606
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cODvGYgN
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f0621eec70so67780315ad.2
        for <linux-scsi@vger.kernel.org>; Sun, 29 Nov 2026 00:56:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795942600; x=1796547400; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r189/xtudAnPcCf1aQrsjXgBOLwpJxmS0KHEPXUpSI4=;
        b=cODvGYgNj6wFqBY3Dy/ol6jmQ9KoLXgwOsxjgWU3xbmsJDVBAe/Jeicn/XdNx7tMvu
         pwn6iRWD4jXV1/GaMo4NvivAbGgvoPt7RdtUEWr6jEInWSePlTpePjL7NuXc8bsi9SKq
         uzIrHdh9ybP88RQKUQgSoLULARL0nQ7LzdESEn9Vkyp8wKGTrYZfsnLPTmcpCpThyopL
         HYdY1aBsn0no6d8hdSVoN0RGCabEQp+z7NyeULVYR6uSkI1D65QEdsocwBLL9eSAo4c4
         5jFqZsryiCVcO83GLL9or60KVvZ8e5604sfgCRwcneuoH2ciwYRh8o8/WOEsNATzBb+H
         z1FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795942600; x=1796547400;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r189/xtudAnPcCf1aQrsjXgBOLwpJxmS0KHEPXUpSI4=;
        b=uzHrP65VCcjQ+w8hvSMUqLtmTVZn1gjHGR+4rU0Vy84gU8kNlqKMc4+RLvmFtxTr+X
         Z0o084LXObYizDoNcWPDhPAnz92GqnvK6m9j5mA3I7fPxqhKjX+4qwXieuDJpAL4Tnrm
         oGqpPRLE3ccuFvr3GRyMPSV8a08jPjEVF2JiT7INePu2mtmHFLtA2EXE4YgEBjE1QoSb
         XKM2qEQBpfpLrbESDSpgEL5WWuJ3RRCO4q5aKd5tmRuhIADklZ91tE1D9tUN/5/q/5Iu
         k/ZjHKw6TiiRrOBbLaxS5zCYKscfz5yMhG61A+J3PVQhtZorSIl+d3Hp9VVQK/8u9G7l
         z+IA==
X-Forwarded-Encrypted: i=1; AL+hErG8pkwBzzbzOu7nnWNd5j2Xb0dOs4Ok/uOcVdEMX4suhK8a8K19XjcdJZ7+SplGJJT/C0pMnDhf4Do2@vger.kernel.org
X-Gm-Message-State: APuU4Z+7XSLfYPGK4sCwOI32bB0gAZATmgSXRxwDHvozCYE22aSm7AAw
	gaaqh3Wz7L6+SYIp6cQW1vGSECU+a5TfmYFD/GpjvoasQXKNAKf4oxAg
X-Gm-Gg: AZFdTZehXVMB41qigr3KJw6Yk54QE5q8zZNf9bhRIhOph8PPxzNyaqWgoZfYdMv3y+l
	iW7v90Pm813CXduhFO3URNWDoOuVG8W9rRm/rGKcMYDAtR+GCdOwF811IeSSzl5cEYtNLJXqf9e
	QvoWJVlwyH0j9eAVjvGATDWgbHhj1S/2XVf37nfHWtb+nC063UqXKOB0RlQLsludHSNZQL5kka9
	siepb2A34aLd6bprCe8SKnJ6s9fUyjdIGhQH6hg5xGtjFtAOI4ngZ/scwkBX8zShn3veq3PRW+7
	PRhPbnT4ySKCFPNnttXpt2/c7L8I/a/EcCNXwhDEMkaIYQc5+LHxlaBZmulKhSFLRY4U06Q238U
	vIwL87GdX1MZkixAOgn/N6KyQuXtVRhUDzv88tCprGtxZN+p48Wc8w1CEPtcIP7Yb9JzOQ8iqzC
	haab33Z7OJH6Zqb4liVnqwevvR81FnvQxijSlASLfijAjiSvJHh80Hh2VmzD1IAvlNmN3pjf79p
	6Yw+DdBL/TgHltFUI4OWPieeuEsEsaAPP3pcsimn37hn9gokmT2mihZQ2579jKbj93Bda3Z7BLQ
	Xal/ncFbnJKWgsrbVZAzXzInWbfI0Wdg0h2oqpaiSVXSE2xi5vtrhLhxYyFfkI4x19L21Ej+82Z
	drnlfuYqrER4BngMSrzptOpGaIil4zJAqArGQ+d9g5aGyiyZyikF4TY4DCkGWLCWoKXo+kzDrXB
	Zt4qB0
X-Received: by 2002:a17:902:d4c2:b0:2f0:8799:415f with SMTP id d9443c01a7336-2f087995606mr250011155ad.44.1795942600273;
        Sun, 29 Nov 2026 00:56:40 -0800 (PST)
Received: from localhost.localdomain ([2601:1c2:4100:453:29cf:2f71:51d4:4a57])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c2091sm144767735ad.20.2026.11.29.00.56.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 00:56:39 -0800 (PST)
From: Jack Wallner <jackwallner@gmail.com>
To: Kees Cook <kees@kernel.org>
Cc: linux-hardening@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ketan Mukadam <ketan.mukadam@broadcom.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>,
	linux-scsi@vger.kernel.org
Subject: [PATCH 6/8] scsi: be2iscsi: Use ALIGN() on a DMA address
Date: Sun, 29 Nov 2026 00:56:08 -0800
Message-ID: <20261129085612.22266-7-jackwallner@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261129085612.22266-1-jackwallner@gmail.com>
References: <20261129085612.22266-1-jackwallner@gmail.com>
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

PTR_ALIGN() is meant for pointers. be_ctrl_init() passes it the DMA
address of the mailbox, a dma_addr_t. That compiles because PTR_ALIGN()
casts its argument to unsigned long and back.

A later patch in this series makes PTR_ALIGN() do pointer arithmetic on
its argument so that the compiler can keep track of the object size.
With that change this line gets -Wint-to-pointer-cast and
-Wpointer-to-int-cast warnings on 32-bit kernels with a 64-bit
dma_addr_t (x86 with PAE, for example).

Use ALIGN(), which works in the type of its argument. There is no change
on 64-bit kernels. On a 32-bit kernel with a 64-bit dma_addr_t the old
form would drop the upper 32 bits of the address. I have not seen that
happen and did not try to trigger it: this is a cleanup and a
prerequisite for the PTR_ALIGN() change, not a fix for a reported
problem.

Compile tested only, including i386 allmodconfig, which has a 64-bit
dma_addr_t.

The change and this changelog were written by an AI coding assistant
(Claude, run in Claude Code) at my direction. See the cover letter for
how it was used and tested.

Signed-off-by: Jack Wallner <jackwallner@gmail.com>
---
 drivers/scsi/be2iscsi/be_main.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/scsi/be2iscsi/be_main.c b/drivers/scsi/be2iscsi/be_main.c
index cadcaefaa..4e1387a39 100644
--- a/drivers/scsi/be2iscsi/be_main.c
+++ b/drivers/scsi/be2iscsi/be_main.c
@@ -561,7 +561,7 @@ static int be_ctrl_init(struct beiscsi_hba *phba, struct pci_dev *pdev)
 
 	mbox_mem_align->size = sizeof(struct be_mcc_mailbox);
 	mbox_mem_align->va = PTR_ALIGN(mbox_mem_alloc->va, 16);
-	mbox_mem_align->dma = PTR_ALIGN(mbox_mem_alloc->dma, 16);
+	mbox_mem_align->dma = ALIGN(mbox_mem_alloc->dma, 16);
 	memset(mbox_mem_align->va, 0, sizeof(struct be_mcc_mailbox));
 	mutex_init(&ctrl->mbox_lock);
 	spin_lock_init(&phba->ctrl.mcc_lock);
-- 
2.43.0

