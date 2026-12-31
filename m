Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.236.53.40
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717351;
	b=kSM9oRvnUP6WB77G7S6RxVQIiBuRpppSJn26Hv4GOCnXjmO2OoJoQgxfa9bCoE/tCWco
	 mf75CjuZUMBlL4kLIKiZ+snjlacSmPzBqFYsA9n9MdSr4Ezec/mTXY+d3dMIc8ltCn28v
	 FY/YjlNVjNnoikyvONlFq44jgegII/i4l0w9GPs9GmAiB5ShbbNviH7suB8vJwao22epx
	 O2E1Gqzpxzd6eJswQ2w8mPGPiMYGZaGhg8JC41CohPWMQHh5/BIp+ag75I7NuRlu81H0/
	 CIThXrP01YkZozvOlAPLW74WV8oaJKGgtaxlAMxOksTUfN99dJ1rFif9zTl7HU5MXfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717351;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=JgVapiFhlUwu1MuUK8RND/ZR6jg+wnBung/yMgqYNKE=;
	b=qEU3WWU8yJa0BFe7Ec79rNWN0AZw4IGRTKkSUswThGVuXJFk0gjr/vE/jQ86ck5Eyqcy
	 77YNUMxLpJElWJnSGE4p+qxADYRwk9WpsoWUFEsYPzAJdWdklq+JdZGSaLZGNzfcxUobS
	 FGazRn/U8Qq6kbEXp9IfK1Z6//OWcVPZhBSefISpYSlXE3HIas6joCCv5cILNWzMzgyou
	 h+EzDVCzEvhKfXhjhrTqPPlU4FSRCpZ1zePuJ9VtDOKAkDTjhUpJQDRF8LN13MdP+UMWH
	 UxkXzb0SVm31vKldBbTQBDaAngCKPBV/mYl3AN7i73/r8wu781gDzwTdupGoYbfm+7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leap-io-kernel.com;
	spf=pass smtp.mailfrom=leap-io-kernel.com;
	dkim=pass header.d=leap-io-kernel.com header.i=@leap-io-kernel.com header.a=rsa-sha256 header.s=default header.b="LO+uCJ//";
	arc=none smtp.remote-ip=160.236.53.40
Received: from mail-m1602365340.xmail.ntesmail.com (mail-m1602365340.xmail.ntesmail.com [160.236.53.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88DB4606A69B;
	Thu, 31 Dec 2026 11:42:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88DB4606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leap-io-kernel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leap-io-kernel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=leap-io-kernel.com header.i=@leap-io-kernel.com header.a=rsa-sha256 header.s=default header.b=LO+uCJ//
Received: from localhost.localdomain (unknown [222.130.22.242])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72df61436;
	Thu, 31 Dec 2026 19:42:19 +0800 (GMT+08:00)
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
Subject: [PATCH v2 5/5] scsi: leapraid: Reduce SCSI I/O log verbosity
Date: Thu, 31 Dec 2026 19:42:11 +0800
Message-Id: <20261231114211.602265-6-doubled@leap-io-kernel.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261231114211.602265-1-doubled@leap-io-kernel.com>
References: <20261231114211.602265-1-doubled@leap-io-kernel.com>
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
X-HM-Tid: 0aa2cbe8763403aekunmfec901ef188ab3
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaGUsfVkNLQ0hMSE0fQh1PQ1YVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUlVSkhLVUlJVUlPSVlXWRYaDxIVHRRZQVlPS0hVSk
	tISkpCTVVKS0tVSkJZBg++
DKIM-Signature: a=rsa-sha256;
	b=LO+uCJ//yD/hp2qjKnfhZdMkYocc/rkJwKaDsC9szSoktaWhnLxjXnMA2ByFCAlGD60g/WbA1p343FDdqOq6g79dcYHzp0DApVj9MczPeHqRdCF27V9kugSJxSWxtNKbaExnTJNwpRKqt10lTmxsYfhFhyc34I9+w9L+OVlYQwmkT+hXqZB2j9vFHD/3BQaWT8+ELwfsHK/4vbo536OIHxqjf99JnfoHkQ+EaN6Mx9Sub3hVtK4qE8AHv5e8jsWKsn+2vmWyRbfSEL4CHLr2YOl/hfs3NgW0w/3yd6QNTBdkjwl7p4zhjE/e84PsXGKzTTw4gTEGO4fP012lEP1FzA==; c=relaxed/relaxed; s=default; d=leap-io-kernel.com; v=1;
	bh=JgVapiFhlUwu1MuUK8RND/ZR6jg+wnBung/yMgqYNKE=;
	h=date:mime-version:subject:message-id:from;

Logging unsuccessful SCSI I/O completions at warning level
can flood the kernel log during error recovery.

Use dev_dbg() for SCSI I/O completion details and sense data.
Include the CDB in the debug message instead of printing it
separately with scsi_print_command().

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>
Signed-off-by: Dongdong Hao <doubled@leap-io-kernel.com>
---
 drivers/scsi/leapraid/leapraid_os.c | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/drivers/scsi/leapraid/leapraid_os.c b/drivers/scsi/leapraid/leapraid_os.c
index c548c5806622..20af8dc21502 100644
--- a/drivers/scsi/leapraid/leapraid_os.c
+++ b/drivers/scsi/leapraid/leapraid_os.c
@@ -501,11 +501,11 @@ static void leapraid_scsiio_done_dispatch(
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
@@ -514,14 +514,14 @@ static void leapraid_scsiio_done_dispatch(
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

