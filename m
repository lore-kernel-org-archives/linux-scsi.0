Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.195.24.126
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619699;
	b=FVY9ptIJ5642eDeA9E0i+3PvJd7WjsUUVz9tL4O0RI8n2/XlkJPfxsykfmYzQCE9Xf0V
	 PdUqHuMqE/nWpBhLNdIjTbPwpNASTciwuPrRz0eBD7Xh5vmcRPrgkOXHUkbM+E40E3+bj
	 n3MZPtyH91aWpRy3jzFvM+JZI//fL7KZh5cfK7fx2KIvqn9B5e6cPDacYVncKWXrX8Ruz
	 BlJ2p9oVROKu3TuPIVg4GjXl+qyEAefrTo7loeE4G43bRZ7lyvY061zvnRkV4gckYt9uT
	 H54mILF8ax02sVTMQih2BElT0Z3jZLS/6Etd25K+mnKJmjVYxjQZMEsLrcH1O7Jpjbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619699;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=hHoftQr2EFp8BZBShTZSg9X0RJHEd8OmaAX7zMGJGeI=;
	b=4RzzpYlcp2ajEwMj/DgwN+h6m35I4sr7Q783RbCMnEDhICcs+tgzKhmHrLmv5JEBWi5c
	 LeZhkUyZEf8hP/TU2OOrRwklFR/n/4JIq1D+8TTUeRlS7lqGolICfJCbXRF70J/diUvY8
	 L4Zq6sJcFjtPGu3F2FKQ6ux0bQtuIFdHrBkUKJkBOc+iqJ/B9gC++a4IVFloKcdYN+D+o
	 y+Lk58/Hx3KLbeA1meyZOMwRJnrBSyX+kc0Sb88O25VIfXzHlM8p8zjXqCprRCSFDn52H
	 tLxW4RBW+a9K5npXGkyMRF79m8Fbz26On2dCcYufBcZiH2fKo4D0ka7Cv/1/L8elDiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leap-io-kernel.com;
	spf=pass smtp.mailfrom=leap-io-kernel.com;
	dkim=pass header.d=leap-io-kernel.com header.i=@leap-io-kernel.com header.a=rsa-sha256 header.s=default header.b=Mj6ENSi+;
	arc=none smtp.remote-ip=45.195.24.126
Received: from mail-m24126.xmail.ntesmail.com (mail-m24126.xmail.ntesmail.com [45.195.24.126])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EBF7606A68E;
	Wed, 30 Dec 2026 08:34:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EBF7606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leap-io-kernel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leap-io-kernel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=leap-io-kernel.com header.i=@leap-io-kernel.com header.a=rsa-sha256 header.s=default header.b=Mj6ENSi+
Received: from localhost.localdomain (unknown [222.130.22.242])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72b8edd1f;
	Wed, 30 Dec 2026 16:34:47 +0800 (GMT+08:00)
From: Dongdong Hao <doubled@leap-io-kernel.com>
To: James.Bottomley@HansenPartnership.com,
	mkp@kernel.org
Cc: dlemoal@kernel.org,
	hare@kernel.org,
	doubled@leap-io-kernel.com,
	yjzhang@leap-io-kernel.com,
	kezijie@leap-io-kernel.com,
	baikefan@leap-io-kernel.com,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 5/5] scsi: leapraid: Reduce SCSI I/O log verbosity
Date: Wed, 30 Dec 2026 16:34:43 +0800
Message-Id: <20261230083443.464248-6-doubled@leap-io-kernel.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261230083443.464248-1-doubled@leap-io-kernel.com>
References: <20261230083443.464248-1-doubled@leap-io-kernel.com>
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
X-HM-Tid: 0aa2c61669e003aekunm37e18f50a679c
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCSk9NVh5IHUpPQh0YSEkZQ1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUlVSkhLVUlJVUlPSVlXWRYaDxIVHRRZQVlPS0hVSk
	tISkpCTVVKS0tVSkJZBg++
DKIM-Signature: a=rsa-sha256;
	b=Mj6ENSi+n+q6quPo0t/FT2tT0I8w6Tc9wEr33bqqWVDdWQisXbVfLXirpsn/p33VT0lQRBO+LLXy1i7+JJ+FxX+3659Fjw7FOSCkEYKZmPsdyAkRXSeXR0NXl5XGAGdSDwGkEqpAc+AE2PJ0U9p2X2kkqozVX9WI64wiADJ3OZrnilnr/TD8U/pBS/IGWStWpW9DQ4y7jbp70z6rc6Vx/u+uzc+Byg/ghEOanrwOH8OwGqHs8xj6Lglx7uM5mgA05fGyrQDfRfbr2ZpZRiYn5Kl/dDmR5YGXsptbrpsmZivKMeE9wPHp88zTHKWfsYag8vOtCiqxNoZpANIX6gJlNQ==; c=relaxed/relaxed; s=default; d=leap-io-kernel.com; v=1;
	bh=hHoftQr2EFp8BZBShTZSg9X0RJHEd8OmaAX7zMGJGeI=;
	h=date:mime-version:subject:message-id:from;

Logging unsuccessful SCSI I/O completions at warning level
can flood the kernel log during error recovery.

Use dev_dbg() for SCSI I/O completion details and sense data.
Include the CDB in the debug message instead of printing it
separately with scsi_print_command().

Signed-off-by: Dongdong Hao <doubled@leap-io-kernel.com>
---
 drivers/scsi/leapraid/leapraid_os.c | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/drivers/scsi/leapraid/leapraid_os.c b/drivers/scsi/leapraid/leapraid_os.c
index 749e50366dbc..c4e3de66aca7 100644
--- a/drivers/scsi/leapraid/leapraid_os.c
+++ b/drivers/scsi/leapraid/leapraid_os.c
@@ -499,11 +499,11 @@ static void leapraid_scsiio_done_dispatch(
 	if (!scmd->result)
 		return;
 
-	scsi_print_command(scmd);
-	dev_warn(&adapter->pdev->dev,
-		 "SCSI I/O: hdl=0x%x, status: 0x%x, 0x%x, 0x%x\n",
-		 le16_to_cpu(scsiio_rep->dev_hdl), adapter_status,
-		 scsi_status, scsi_state);
+	dev_dbg(&adapter->pdev->dev,
+		"SCSI I/O: CDB=%*ph, hdl=0x%x, status: 0x%x, 0x%x, 0x%x\n",
+		scmd->cmd_len, scmd->cmnd,
+		le16_to_cpu(scsiio_rep->dev_hdl), adapter_status,
+		scsi_status, scsi_state);
 
 	if (scsi_state & LEAPRAID_SCSI_STATE_AUTOSENSE_VALID) {
 		struct scsi_sense_hdr sshdr;
@@ -512,14 +512,14 @@ static void leapraid_scsiio_done_dispatch(
 			   le32_to_cpu(scsiio_rep->sense_count));
 		if (scsi_normalize_sense(scmd->sense_buffer, sz,
 					 &sshdr))
-			dev_warn(&adapter->pdev->dev,
-				 "Sense: key=0x%x asc=0x%x ascq=0x%x\n",
-				 sshdr.sense_key,
-				 scsi_sense_asc(&sshdr),
-				 scsi_sense_ascq(&sshdr));
+			dev_dbg(&adapter->pdev->dev,
+				"Sense: key=0x%x asc=0x%x ascq=0x%x\n",
+				sshdr.sense_key,
+				scsi_sense_asc(&sshdr),
+				scsi_sense_ascq(&sshdr));
 		else
-			dev_warn(&adapter->pdev->dev,
-				 "Sense: Invalid sense data\n");
+			dev_dbg(&adapter->pdev->dev,
+				"Sense: Invalid sense data\n");
 	}
 }
 
-- 
2.25.1

