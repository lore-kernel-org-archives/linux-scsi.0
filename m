Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662089;
	b=5aRqNFxg+3aMM0mOxa+L5x1K8NNf68bje6rkwOw07ZOIM1pxrtcmN+SU/RXWaK6Vq4rl
	 wnAFF6D81g+q0hsNKUOl3pVqTjG3GNnlVTnbW2rztS6HHTYi+v5PLbtiR+vOT1LLk6XvL
	 PawegZ16RztGv4EJFoucI8dihYl+piZykP7iPaHX45V7JZ83/v1htxfYtNTBYAxjqcsQQ
	 pN7fhUrO17iNCHVGwQKaKZKl8GH9Ykj4jXhwFlT1ksCZW8bNuoZpDTo2uA7tJIS51lPYD
	 6v2mAWMIzMWkvdj0IUvfo2dn7bXvmcbSd1YeYzBQg96ByQk3/9ronpCKFZdv0LOHd3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:In-Reply-To:References:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=sckGlS8pAFvguaBA3rFG783ypdmW9SM/wBneOxkH5VU=;
	b=WqMH31W1zu2jTI7LDQ+HUFt4l3uJTm9hLyH+Hqy/httrgcPQoFKcWCeAiOaIIWKK4Rpx
	 EMyG7DKGZhXXMMBKxpLcjmIThJq9h92n/gBEl/BQk8/e6TMxHyKbh0JlC/WsIo7FwjPBz
	 /TQkyeOb2ImPN9dyEKAYq3VuB2RR9QI6cnNXXBKZFNPEg5QzjUF1feTDtHsW2quYfqPs4
	 rl1MGKFZN07IkFWqfMB5oArtgI6x00uhi/t5apjqfr2byTbJwdkg2bEiliYOHlVdxy/+F
	 EO21MkEEDTuYUwJFRjK5h/ND1urj5I48fZY0CX0JiEnXWQPrB/U0VA101CUcBeT6y8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LlAD6Jmg;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52853606A31F
	for <linux-scsi@vger.kernel.org>; Mon,  7 Dec 2026 16:48:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52853606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LlAD6Jmg
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b402824d07so2291876a91.1
        for <linux-scsi@vger.kernel.org>; Mon, 07 Dec 2026 08:48:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662088; x=1797266888; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:references:in-reply-to:cc:to:from:sender:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sckGlS8pAFvguaBA3rFG783ypdmW9SM/wBneOxkH5VU=;
        b=LlAD6Jmgi/ggi5u7oIkU7Ql4++Q1OgaA5k5mbr4h4AcRWTwZAthT8K83u/ybvit/CM
         /LKwClbu4+yRTNdtP0+yU99Equ0DtGTc2zaqsWsswKmPGpE05t8nazICoXezSYtdX2Fv
         U2lqtIR6dAeVlPuYfCJkzMSX1iTM20Jby/GreE+0lqzznDeM1XBXI+RtO5Kzk+IkfLGo
         J4LfcqwHcvYpPtzeAicgCb2EkN70VLOcrUGnBocpxXz5dKtsIXZdFjZGC5/7FjJUrUk7
         /3O5Vu8RoQnIjYoNj5y5NFQFhlz5OzT/fmjcNpNRx0uGmZhoXfFyM6N6DyrIOSE8bhrh
         rr0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662088; x=1797266888;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:references:in-reply-to:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sckGlS8pAFvguaBA3rFG783ypdmW9SM/wBneOxkH5VU=;
        b=hdqa2Z9bNLwbMLIaFUuIYBPpw7jD9N3yrf/G8V1vdDU9O5O0KrrMG6jWzzfLhAujcH
         gIHC/KIOmTB7bwq2QkEpi7mEaZoSFQwappStQHuAJYU3N1QwNAenayMlVC4IyHwA0El/
         01LEDP1FrxiXkbVup3Y/r5vu9EUkIVRSGbS6epBrDEH4Wf05T6riuKRN2W8vP+0ByqnQ
         2qO1Kspp5k0u6/3V4A1GHXchMAM7kW/r4bkYqpeFm+dH3adhWK3yFuSydFWqkelIk/dM
         R0XNH9Hw5ecWvid9ZI5+WZxTnqr1NEsL1XrFA2McVeE1zb7j67NT3OwQFiaLTgYRD7RU
         LX+Q==
X-Forwarded-Encrypted: i=1; AL+hErF86nFwPF3yA5W0WQpqve1sjpEBZJ/w/lv42wWeSQZaqThrn4APXUx+yRIVn0mz8ezmuJOiTaqyb3YY@vger.kernel.org
X-Gm-Message-State: AB4q+uEgccz14nyuriL7VNKiuBUHU4zeTtzrev6kY/9sIJ5I8aOpZV3Z
	LHRyo7z3I+NBRYI1IuikxDQKrN1cZjDhRbqXvS8QPIacXvzDO1hKds+A
X-Gm-Gg: AZFdTZeM9s7m9cg//g/si4LNtyi/Rw4upndH3RP+Yw+FcoMyldga6uepR5/waeefYys
	6XZVcHa/mfBITlaKIIhBQvXr5c4jSTy5bAZauPBRcjz8uyGbq3feGn3VpCQk5IEj69gHT58N72f
	u7wzTLvZrsBWvtDw6oG+cHmWVgH7UEL6AHR+L8EETXvBj6X52+wsqUwl2QgH8Yxe83HfP0kVKHV
	11Tjkw1AiVdpad6OX9AiAW/A9qaI8HMw4mekaVdrat/JbuktKFJuHmyffeajA4FmaIBvcxhsDcO
	W5oorOMFMW3pKy8L+IUc0z3omKwB40KLpnL5kJhporNeKNZs+lxuY6qXfoMbBBlHEPuvwkMUcg5
	ew1KTKieMbKmy60rYCY8FxypI79DHaUaoCWyeVg94l6xoNV9DN4R3CMM/QxG8VM3ZaOTgAZxTrC
	qAR35AE5MqwA0Hi3oaQ9kfzs28rE0ujT3bc0pmYlLfwB2ntodu5d9J7Mm4WPwnrJ5BP2UayFEXD
	UMrb2zKhdFcO1pnOf1LzTQChRnEaxHOAc3AeDyEpbvhd4sjej6hzoBqUTPucv4XHdOubt9IUHtl
	Wr8HE+qJdYltU20UqxcvuXiK7foXLiCcBGoQyb5s3yIm59PBrb+/ZC7fpXpXqSWncBz3Ftdqdw=
	=
X-Received: by 2002:a17:90b:4c4b:b0:3b4:a90:7f3a with SMTP id 98e67ed59e1d1-3b5e0699768mr11192998a91.55.1796662088432;
        Mon, 07 Dec 2026 08:48:08 -0800 (PST)
Received: from nb-x1-03 ([181.120.144.175])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b78fab9fsm53176445ad.15.2026.12.07.08.48.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:48:08 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Ram Vegesna <ram.vegesna@broadcom.com>, "Martin K. Petersen" <mkp@kernel.org>
Cc: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, linux-scsi@vger.kernel.org, target-devel@vger.kernel.org
In-Reply-To: <0de2a8a5-7f1d-4b9c-b3d8-5fc1c8c05f4c@gmail.com>
References: <b82e2805-2368-43c6-9686-927fcf8731d6@gmail.com> <0de2a8a5-7f1d-4b9c-b3d8-5fc1c8c05f4c@gmail.com>
Subject: [PATCH v2 2/2] scsi: elx: efct: report residual for status-only Data-In responses
Date: Mon, 07 Dec 2026 13:47:44 -0300
Message-ID: <aa289100-8029-4dba-8a99-a3c70dc15997@gmail.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When a Data-In command fails before any data is sent, for example a READ
that hits a filemark or any command that returns a Unit Attention, LIO
calls ->queue_status() and the FCP_RSP carries only the status and
sense. efct_lio_queue_status() copies LIO's residual, which describes
the command's data buffer (CDB length versus FCP_DL, short backend
reads), not a data phase the fabric skipped. In the failures reproduced
here it is 0, so FCP_RESID_UNDER is not set.

The initiator HBA saw no data for a command that expected FCP_DL bytes.
qla2xxx treats an underrun without FCP_RESID_UNDER, or with a residual
that differs from what the firmware counted, as lost frames:

  qla2xxx [0000:01:00.1]-301f:12: Dropped frame(s) detected (0x100000 of 0x100000 bytes).

and completes the command with DID_ERROR instead of passing the CHECK
CONDITION up. On a tape drive this turns every read into a filemark into
a series of retries, and a Bareos restore failed when the first read
after a cartridge load returned DID_ERROR.

For DMA_FROM_DEVICE commands, report the part of FCP_DL that was not
transferred, computed as efct_scsi_send_resp() does when no response is
passed (exp_xfer_len - transferred; negative means overrun).
tcm_qla2xxx_queue_status() handles the same case by adding data_length
to the residual and setting SCF_UNDERFLOW_BIT.

Tested on an LPe31004 (efct, two ports) exporting TCMU tape devices to a
QLE2662 initiator, with 30 reads into a filemark: 120 "Dropped frame(s)"
messages before, 0 after. A Bareos backup and restore across both paths
(2.4 GB, three volumes) logged none either.

Fixes: 692e5d73a811 ("scsi: elx: efct: LIO backend interface routines")
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/scsi/elx/efct/efct_lio.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/scsi/elx/efct/efct_lio.c b/drivers/scsi/elx/efct/efct_lio.c
index e502f9b13..f5b70be4f 100644
--- a/drivers/scsi/elx/efct/efct_lio.c
+++ b/drivers/scsi/elx/efct/efct_lio.c
@@ -668,10 +668,17 @@ efct_lio_queue_status(struct se_cmd *cmd)
 	rsp.sense_data = (u8 *)io->tgt_io.sense_buffer;
 	rsp.sense_data_length = cmd->scsi_sense_length;
 
-	/* Check for residual underrun or overrun, mark negitive value for
-	 * underrun to recognize in HW
+	/*
+	 * Residual: positive for an underrun, negative for an overrun, as
+	 * efct_scsi_send_resp() expects. For a Data-In command, report the
+	 * part of FCP_DL that the driver did not transfer, so a data phase
+	 * skipped because the command ended with a non-GOOD status (e.g.
+	 * CHECK CONDITION) shows as an underrun. LIO's residual describes
+	 * the data buffer, not that skipped phase.
 	 */
-	if (cmd->se_cmd_flags & SCF_OVERFLOW_BIT)
+	if (cmd->data_direction == DMA_FROM_DEVICE)
+		rsp.residual = (s64)io->exp_xfer_len - (s64)io->transferred;
+	else if (cmd->se_cmd_flags & SCF_OVERFLOW_BIT)
 		rsp.residual = -(s64)cmd->residual_count;
 	else if (cmd->se_cmd_flags & SCF_UNDERFLOW_BIT)
 		rsp.residual = cmd->residual_count;
-- 
2.55.0

