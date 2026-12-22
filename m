Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797937744;
	b=YtsVahT/WODscxR4kTD7LHPSVJGgtSemj5zN7+KglUvPcfva6/0ZpdqrgO0M5HdCzkfR
	 zV2UXCcisIep8JkfYHHikO87GzzpOM8wzGZb27K/nOtKwu9sAgNCQMHqwPzIXEh5/n+jl
	 5P8K4BBhLpEmPIbIvmZV8+KQRILCsuuergw15pSc62tL0jW009qbyfN03yq6WCr8NgNsT
	 hCKsO/uQp3x46kGJobQoes25ek9Iea/FuyYrWyad3RDdr0Ek2LGOjX/02zmVp05HW8lPq
	 ZPUBbYy6LPosek+X9aojvqs0aBZe0ATeWBDHHtOSHAfkN1oeBa9OmwHAHhMqDlIuQxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797937744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=b/krMwl2ClxzdOsTNQViolGhE4fV89QhxyfajxT5adI=;
	b=Hb8f71TqrfISJTTvhpwAWZE6JSh+ETC4OqcwLxs6GXwBDuBhNvxmDTOuUeGgQWgAcZlM
	 cq9Z+dWNRPKiB1TvFdJxdxiJ+P756j7CwrLBEtrLcAAmc/Fu1/nqKxTWgrRToE6Gzs2KA
	 3OyFjTE83wJFSjOvysPf0Q+I685cclHAjdprE/Ob7Ad5zdwaTaosbClHWRoiw17OqVStK
	 BhZRuy8KqZB0StnMoD/eqfRpOaqkbSH+6qnDwGf/E8F0GOQcyRjvy7MMA8zGAYfuW7Mtw
	 z4woTfQbiKC5QzJkMpZ+ZwVuEdqV30PUZb6kOOcuAowO990TlCOj+wHIuNMemf/TrAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ibyiJTMX;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 911EB606A31A
	for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 11:09:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 911EB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ibyiJTMX
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38aa699ce1cso1277514eec.1
        for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 03:09:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797937743; x=1798542543; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=b/krMwl2ClxzdOsTNQViolGhE4fV89QhxyfajxT5adI=;
        b=ibyiJTMXwLEHHzrj5RXKPxDZNn1iPlohEWmL9nRkOezxVMIzoixeCOKnEj+4x7JJQo
         HetWYHDIZbzfv2tKbyzob9nzyDZ02hWjvSy4CsvPHaKnEzfDGNWSGCPhdRd/5CLNFrxB
         koFkJpJqscwiIOQSryrnQmEcQqHtxhUcuOzNJ6BnLpHJewouR7QvMwrndDePRERn9pPW
         aOUoznCZQWn0Q5rZW5P0rfHE+AqJTJpwFlZlD0Aao6aoCxLXSkJMzzQbJDVmV6JQkl+E
         WMzxakC2h1/p9YpaoPlb0ET3sOEVqRorxQ2pNYNXc9Crg+dU3twUIMpGYW8ZxJ8ZMzsr
         9Y2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797937743; x=1798542543;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b/krMwl2ClxzdOsTNQViolGhE4fV89QhxyfajxT5adI=;
        b=uUNSbQzd0aPytBPlpiSVY91xJpACsfm1DeSCLWFqPFQwC4EAr6AktM4qKTCKrtU8O9
         3Mj293/XlVcJK6Z4/ankjeyfVUTvUe7L7wCBsrwRDplFIxXW7OaQuRQfo71YbKjo4SJc
         C1UZyduaGNdJqdi/wCCDTP8t6T11zeDzRgTwxBp5rRYbrVjnW2OqUGDYovZNcgq6lIG0
         vC2pFsNCCmgymkc4ognUM1QEBb6hCaNtOJy+5cbAMUyGGvu4PeW82ts86mXFieTlWssU
         UU6Zxzov9VbQyNltL94r4tQ9jQRYLUYk6HtOqfEAxoImg54bByep55D2gCuSG2hPmgr/
         Id0w==
X-Forwarded-Encrypted: i=1; AL+hErF4SfWRuun89wOTUBjP/GpziEZuhV0R9Ig27IM56wm4Go/EaRfBW6DpJyrgtuUwsZc2OyruG6ig2/fl@vger.kernel.org
X-Gm-Message-State: AB4q+uE2B3pa4v+29CZiUaAzbEbsQAoqGoieFgOzrzbsKWS0SKD2ZtBZ
	bL3t5ntZK99OP60O4A269TJ1c9/kGoFgsbowP3PaICaLaVHIgo3w9v/A
X-Gm-Gg: AZFdTZc+JzNYAJTPnComCZErJbEEBXUqEK0kRMk2vaKqDVdBFa4YO+qGCfKLgv1uGts
	l4T3vhQFiATzWoh+cHF8kJ9QDLuku3oJOEqOaFGDofQgPHm+zmZBk/UWEmvXJQyRxlgdJRXXQ8V
	aeZJuDuEqaPiF2y7q9idMUPROVSqwiVsuU7q4neewPUUSGPjdGKoBWmYJ2BRHp1CE8mWcjtP88I
	3gOs8EFnmkhNBOu1bi8Ezo6DH/GlAjLsJHHZlCuOZuEACh/W8brN3HgeCBmmiob/udo7IagatKP
	cWfZ97kHH1KLKLosYdSPS4reIQcEA9eS7c0vkptFD3GaegqhlrYWAyBpeIaPbfrehXNZGa9e4yx
	3UaIbcVMhrj4XQ2tFunlotHKmLAKkxMbSqU0alNSWWP1cAXgHKCpA0JQ0RVQztD85szMq+gBYOI
	86O7yh3F7gRG5cTitVrg5IccCkNiw4ToWhHqUg3TUi2OJLtzomvYUj6cHod1QGnhh2i4K5UtQKn
	Dtfxgw2oOJ3LbWlC05AUQVRFqKagbf7t1jyYMVHSZX5JPnzRCTx+nYPh2cjVzv10+b4nCv3DL38
	nSG84owwqkez88f0BD6xZ1gcekgnLCtlYYVD+aAQqlb0NgKGs41TeasanQhJF0KxkZs1JYZGj/f
	69fA/iK5kNG8hlqrdTUoEI10KHnhwtJ6MIk1z
X-Received: by 2002:a05:7301:9c87:b0:38a:c7c7:8f5b with SMTP id 5a478bee46e88-38b27880cfbmr2012426eec.12.1797937742486;
        Tue, 22 Dec 2026 03:09:02 -0800 (PST)
Received: from ub-linux711.fyre.ibm.com ([170.225.223.17])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337b35sm35173154eec.12.2026.12.22.03.09.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:09:01 -0800 (PST)
From: Chelsy Ratnawat <chelsyratnawat2001@gmail.com>
To: sathya.prakash@broadcom.com,
	sreekanth.reddy@broadcom.com,
	suganath-prabu.subramani@broadcom.com
Cc: ranjan.kumar@broadcom.com,
	James.Bottomley@HansenPartnership.com,
	martin.petersen@oracle.com,
	linux-scsi@vger.kernel.org,
	Chelsy Ratnawat <chelsyratnawat2001@gmail.com>
Subject: [PATCH] scsi: mpt3sas: Fix function name for mpt3sas_send_mctp_passthru_req()
Date: Tue, 22 Dec 2026 03:08:45 -0800
Message-ID: <20261222110845.438584-1-chelsyratnawat2001@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The kernel-doc comment incorrectly refers to
mpt3sas_send_passthru_cmd instead of the actual function name
mpt3sas_send_mctp_passthru_req, triggering a warning:

drivers/scsi/mpt3sas/mpt3sas_ctl.c:2913: warning: expecting prototype
for mpt3sas_send_passthru_cmd(). Prototype was for
 mpt3sas_send_mctp_passthru_req() instead

Update the function name in the doc comments to match the prototype.

Signed-off-by: Chelsy Ratnawat <chelsyratnawat2001@gmail.com>
---
 drivers/scsi/mpt3sas/mpt3sas_ctl.c | 4 ++--
 drivers/scsi/mpt3sas/mpt3sas_ctl.h | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/scsi/mpt3sas/mpt3sas_ctl.c b/drivers/scsi/mpt3sas/mpt3sas_ctl.c
index 8bb947004885..b8989b1999c0 100644
--- a/drivers/scsi/mpt3sas/mpt3sas_ctl.c
+++ b/drivers/scsi/mpt3sas/mpt3sas_ctl.c
@@ -2904,8 +2904,8 @@ mpt3sas_get_device_count(void)
 EXPORT_SYMBOL(mpt3sas_get_device_count);
 
 /**
- * mpt3sas_send_passthru_cmd - Send an MPI MCTP passthrough command to
- *				firmware
+ * mpt3sas_send_mctp_passthru_req - Send an MPI MCTP passthrough command to
+ *				    firmware
  * @command: The MPI MCTP passthrough command to send to firmware
  *
  * Returns 0 on success, anything else is error.
diff --git a/drivers/scsi/mpt3sas/mpt3sas_ctl.h b/drivers/scsi/mpt3sas/mpt3sas_ctl.h
index 483e0549c02f..17bbb77ad3a5 100644
--- a/drivers/scsi/mpt3sas/mpt3sas_ctl.h
+++ b/drivers/scsi/mpt3sas/mpt3sas_ctl.h
@@ -497,8 +497,8 @@ struct mpt3_passthru_command {
 int mpt3sas_get_device_count(void);
 
 /*
- * mpt3sas_send_passthru_cmd - Send an MPI MCTP passthrough command to
- *			       firmware
+ * mpt3sas_send_mctp_passthru_req - Send an MPI MCTP passthrough command to
+ *				    firmware
  * @command: The MPI MCTP passthrough command to send to firmware
  *
  * Returns 0 on success, anything else is error .
-- 
2.43.0

