Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013753;
	b=kS4KIn8DaGbt7uIzhcCgvbEcPtXreJ+am1M4A9E2IX+a+HHE+YvfGCT4jnl+y86hdhhC
	 LCyhuIcPJNEOoyetgf6EO0Li8JHODRexyr+eYEdwZpU590E84Z/KRz2gtpw0JKEkAMaH2
	 T81NXA6elZiEdBwuSFgjvR42qJFPHgAWQ8e6BZ5Lo3ThEau2YJE6ruVKPIH5/18bWJcDY
	 9GLO8+/SblTxQP48JNYhyhZtGZ7GIb/XhnTT1e8NDeiUyZOH0bt8NfdHWnuR+wAi01SkE
	 Mj8nf5oJkDcChFbSWY60Zxn4uUlz81myAWyL29PDD03zFolWFg+l/iQmtFBvdCPIHUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013753;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Subject:From:To:Cc:
	 Date:Message-ID;
	bh=8jDpCvskVrrInSHY66iiMV34TEL+qZWp/9NroAd5Ihc=;
	b=FJ19rOeFVX+XpjJgzbfJMexBuyW5lKCE7VHJPtn7Kwtk+P1HfFa7qdd0rT6dZYpYICdX
	 P0rkegBLBq1XoYfly1WwoMAhAbdScMs+c8XfkHMEteRR5HZ3Vk96AR+V/4PxCBND0O4Bf
	 xYME3ElmdroojUtfywnkjsxCgqoHAcJfFslf2MGzn7+10pKnqpe0oXukXXNRZQl5aLtWy
	 U1+url07bo3JzYeJNfLcCw+8uPUWsSJztk3JAGqaZuPNPLAp5vQDP2Ebu1Iypyr+xYRnd
	 TjZdQ6NixzA3YGiNCfUOKfsDWvLv1LuyzxfnJRpf/8ASYJ+2KpQhDtBF2LozrH+GNDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BbDiZroh;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3240606A31A
	for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 08:15:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3240606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BbDiZroh
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so1097618c88.0
        for <linux-scsi@vger.kernel.org>; Wed, 23 Dec 2026 00:15:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798013752; x=1798618552; darn=vger.kernel.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8jDpCvskVrrInSHY66iiMV34TEL+qZWp/9NroAd5Ihc=;
        b=BbDiZrohB3nvNVafUjKIUdJ4YtYREiWegfoTiLXGqACPVbf+Bg13SbfL/auCqLv7xE
         mFab891BQtJS5teEY+d8UeMdcL4oakxuWhkbGyzNYKMvJ+s67R89DLeW2hzla4Dd625B
         Xvg5HwgYGZqkAqBj1zkD5BD+TOCjleEUCDSs6klthE8dTnKPCvuGVCOUzY1+Qa57v7w1
         /T8ClqLowuPPMCHHhZKI4jnOm9V8imiqBinlq1OBo2+zdP0qR8wJfwAMLBYBlGVSdDfM
         utpUYjVbpK2JJf7at4j8dmPTHSEuvvQQogl7Z2RetsCaARWzTP/0rgDg9mA6phWkOBCr
         Osbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798013752; x=1798618552;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8jDpCvskVrrInSHY66iiMV34TEL+qZWp/9NroAd5Ihc=;
        b=OCKC0wFO4lUCPMyQWc8t0Q54gRUrJxZShb/1jf3LOZ9a8aor7knRMp7QzTXjSai3yL
         1L+QsI99db6lQVMYqYzx3vgD0zN/ZfRduTsQlbWyb0p81fn8Pq784qOHMMwKccja6Wui
         kK0zboe+0VcU4789BCyWW2XjMxR0RL479pFccjFoABhLZHdyT/dt58xSbTMPuE/Z1NV6
         Xmm+jq5kah+0EB4lVb3+wqj3VRC4i5ZQx9I7mMfaodHBVZPbagYVZbtd+FTf/FLgOuxj
         PO/Mb3Dr+wSm7ZkQkGylAA6YyHuPf5xImWtPWWaxcx8YMfNRNfFMzq6pGBMSnR6eFU0h
         KU8A==
X-Gm-Message-State: AB4q+uH5PoulvBFN/RG8shYm5SRIySYauYW3NM3WbOk7y8akgD08B43H
	yJjTycjDujRTCVF7R5CXa3ZLpAdL9nSZF3ILeNUCoLqdfKIlAWLh+Bj/
X-Gm-Gg: AZFdTZeN//JJ5CNfaxvp/DhcOufHSIY9CkvTg1K59szgdBcFnUfav1ibZyHBYLGHQFY
	3Fboi15FwuTIqWcHOcInK6yo7BD/1P63FUmTtZG1M3KMNR81ESGGZtQ12i3YYFAguFlo7pDIvHn
	v/a3yKjkVeVSOzufV/GLQfpPTcWtwYr+SGjg2OgbPt0pqY8jNqPMSPqd9TTdq1Dtnu0lCnpePI0
	0cFfZYy34yyFkl068AjqmcQwspMZH/ZpQ3+4J3P/YQ1Ww6NVPv7FkkMkLrbaYz3xtwOKSlWecIH
	9ZGcRs7xPV7zaPhg5CcQMCL8ILIkdQy/4sluOkxAwl1JAqRrqSNe+0Ze5qY8riw8BOvweRtT/Qa
	v2R70wu+3iGwOeOt/22OIH6Yts8pPhl9+70aDpU0s3VyTQpMPnb+FvbqeivhcRL4k1LZq9W8Wh7
	hwPUzaWQpABadcJswGPxmjz/PL+LenerBtUgfIcPQbdHkM89i3XGkAgxlHNcuwSDJbuI18SZLtS
	T38Q6qrfRlsd4lzcVVpN7+2fzE4lk01WNFErc7vPncroR8th99ghpoOoL6F+eNdJnBfkauChiIo
	hEcBooL1ia1WcrT8qepXYVa41A+TqNKatjQu/NAOB0FVXYUqZjmx/ZwdP3D0fg==
X-Received: by 2002:a05:701a:cc5c:10b0:1b5:8f22:9803 with SMTP id a92af1059eb24-1c9b3734a21mr4077027c88.1.1798013751991;
        Wed, 23 Dec 2026 00:15:51 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm29103694c88.4.2026.12.23.00.15.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:15:51 -0800 (PST)
Subject: [PATCH] scsi: qla4xxx: Free saved_acb in qla4xxx_mem_free()
From: Alex Guo <alexguo1023@gmail.com>
To: Nilesh Javali <njavali@marvell.com>,
 Manish Rangankar <mrangankar@marvell.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Date: Wed, 23 Dec 2026 08:15:45 +0000
Message-ID: <179801374531.3162511.7450072616346321423@gmail.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list

qla4_84xx_config_acb() allocates ha->saved_acb when called with
ACB_CONFIG_DISABLE (internal loopback test on ISP8042) and frees it only
when called later with ACB_CONFIG_SET, which restores the ACB. If the
adapter is removed, or the module is unloaded, between the two calls,
the saved ACB is never restored and nothing else frees it, so the buffer
is leaked when the host is freed.

Free ha->saved_acb in qla4xxx_mem_free(), the common teardown helper
called from qla4xxx_free_adapter(), and clear the pointer.

Fixes: 7ab284c9fb8b ("[SCSI] qla4xxx: Implementation of ACB configuration during Loopback for ISP8042")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---
   
    Similar fixes:
    - f65241e7294e qla4xxx: Fix memory leak for ha->saved_acb (same field; moved the free to the exit path of qla4_84xx_config_acb)
    - 7b963c055570 qla4xxx: Fix memory leak in func qla4_84xx_config_acb() (same function, same buffer lifetime)
    
    Not done: no reproducer; not run on hardware.

    Build: Compile-tested with x86_64 allmodconfig: drivers/scsi/qla4xxx/ql4_os.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/scsi/qla4xxx/ql4_os.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/scsi/qla4xxx/ql4_os.c b/drivers/scsi/qla4xxx/ql4_os.c
index c9d9fc7c81fb..7b7c950ebcdb 100644
--- a/drivers/scsi/qla4xxx/ql4_os.c
+++ b/drivers/scsi/qla4xxx/ql4_os.c
@@ -4224,6 +4224,9 @@ static void qla4xxx_mem_free(struct scsi_qla_host *ha)
 
 	vfree(ha->reset_tmplt.buff);
 
+	kfree(ha->saved_acb);
+	ha->saved_acb = NULL;
+
 	pci_release_regions(ha->pdev);
 }
 
-- 
2.43.0

