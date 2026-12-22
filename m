Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934625;
	b=5Fo3qA5xmR79zRTC9MOYWocutRsGCSqlD4JI6AUg2kWrDpuqgwmatvb0BA5upXLDt0v8
	 tWeCwzuljUTaKyZysZv/tU4mDftlY0LE13dPcpEQGWB0ruVhut4L16HPv5z/VlVBpaTgs
	 kq2GZtWj6Hhc365acHKTKuMTsf7Aeggh3z8fITu5DV4zdFhfrVFd2dEBAyBwyr2Y5tyEc
	 bpaQO/puhtk3txu49EGBn7aHcrbcMOiqSNwFApRddJWvmw9o9AFnR5CAXAbYPJDgfoHKe
	 1LvwkuE93jd1JzaY2++cC6ZIBY33uWNL9dDKiIs0w5DO3uYF5ZJ/49fRtjqqSeZWVvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934625;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7GafNPU4Fp7LV41Yjn2U2Fyu0h7MAQlfF9hsUBi1vPI=;
	b=nF2ZOlt0qi3ZyvxFXpxHoEApwG3uMVAEaB/GUfKvwP/+3nzR23OV5/St/bP5o8rCILrs
	 tKTvIVrYxB4FE+lp+X1x9FHL/RZX10BJPfZu2UZNPC2GVaqFY9ONh5mw+1jySL3L+GXSZ
	 zYcRNJuuKtF/OYAG8Rk9hdZg3YQQT79qqfeQ9/FFweztQDszINpYOTF8QrKPTAqEiKW3N
	 PBvBHgLtddwEMcUH9EoBTc9oelNKmWv+57V6dgVCwU9sA476b89ri95/fckr1mDml11Ti
	 0zQTUdUzdbKzzraMMmbW0qvmMWcJE32zgi6jpegW9G5wpqwOTiCDS6E39qlUVSIegmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PVpTXNDm;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DCEB606A333
	for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 10:17:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DCEB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PVpTXNDm
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1b5ffcf1681so778067c88.1
        for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 02:17:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797934624; x=1798539424; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7GafNPU4Fp7LV41Yjn2U2Fyu0h7MAQlfF9hsUBi1vPI=;
        b=PVpTXNDmwLrEjJo8zuLekeX9gg79l/gjJ0XAxSPNjkOHDCoFoZDppPCbN+pF0ziHlL
         jChLIfsDsiEsT4KPij3VmiGW16mrLU6oiahlG7/du89KpPVBJ+YzEKsWxb5T+TsFNiYX
         Wzh2F+S8VJRJfzVE07qeqiqBUr2H7etX17xj2c2+yRhZ23js5jTWc/3cZm4QqnUe6ebO
         /7ohtyT+9SWBBSHrLebBN0m1dwBc/5LDkB7bHAdjyp7OyVTmWZdRSsgtuqTcL2lfSAyF
         oVM5qDESISWIMfOTliXgVrg8tnRKc3y7GO1+jYSgJ53x8be8+BB/I3fBZ5O89+9aUPHM
         AETA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797934624; x=1798539424;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7GafNPU4Fp7LV41Yjn2U2Fyu0h7MAQlfF9hsUBi1vPI=;
        b=XNciVFA2bWfswHvy0BiuDfpxYMaFMAnmOQP4dxp16fUvi9qxLJR4XjGfcO7o2RHkJk
         s5ZCaFBlgQHaJe3qpJSLX5hU+4+eSTRxd2GeUh5dE9Dh1LDHGulxDfrajdInrF4qZkEL
         +9BnXOLW4l6hAVO5FL2tqrfZ6L1aj9uL3Az97tAqIgRvDp6iTrRKswjycrQvw9twsuKA
         Yqi/c2tuLSvzWH+SyMsqwfTfK0r0XskkBQlKzh5wESMjErU1Za2tcVaif4RLEj9OCi2K
         9Fnw0VvDk/t69h0DsSMLot3Zw7cC7RjsLB9VIT61eKHkwUMW7MsGaDXEwnzzKkQYd27m
         +R0Q==
X-Gm-Message-State: AB4q+uGdZdiSX3S3YrKzgJMBbCafFndLZNXDCBlBC3OuvKch5wyCHyIt
	4BXRGe3MVjb+octHMkOIFrfVnflTHzFctGw9FiN6lSCuekBRPWhQc/1g7BwftNMPIF4=
X-Gm-Gg: AZFdTZeVmob+U8BWhQPLXwzQ7ipk+dnwaPOlkaO0xyW3y+KOMIwE4Huj/OOT4/O+SCQ
	2sXpCXEjXBSLD3wKplxWNeI/F6aI2q8+g+AN+uvG2kDBG74H4DkgqvN7bDMgSC55Cr2hKH9aEjB
	kagUE8qqFJ3U7ERO1HkVAqy0s6fanv/NTizFoakkGQhQtLIN5sxs8qYVaVX5eo+ptbUMv2u21T5
	a4Vt/zSTzS6TNrF/LESlus5b0hheDd+SvtnRNAQkvdXibHSJM8ZdOjkLJdDeuangkYIMGf6cqqz
	pezMt2xl+iJ/FYwKaK0wE91DrOycCP95vx+y6NEQE50Za/xkpFF6I6Hpv0EswaLIF4rU4+81Aym
	s86zQkkE23usy9002K8gi/lIiM2aGkOaf55DmxH/nhhkQfyVuG5iwf4qH5a0W//AWZbGzEPmAJK
	xl9ZzB3yx/4xC+bK7t0qCGwANwVeDDpneanVCcomIWa9X1ISuGsluncxitJIrXNO0QPE0oNUngd
	zMli4Xx9MmyjcgC1/2eOYmq1FdwuoFo4gKPDiQgofuLU5whMoAlqNNrZcBw2aDNuQy2/X9tSHNm
	EoZE4MawM7ab432JJHxtY9Kz8QpBcYp1jmAXDFQdwNoGHmLKcY27t/KR20IyWdEWEVQ3J5IsRrc
	cGjjmqijpIaMS+nnJrWZGi4XQzs8TO0DL7slOfsjwrnM9du26GBtDuQRTzeSINGNzn+rHuH9MVa
	k+t9FPBP9bhsK4GMKaFkeEmLnWfozuzOYQjTmPfCFMubcbRYTN0iwM4Zdz7cnIV/tC
X-Received: by 2002:a05:701a:694c:20b0:1b7:7b48:31b6 with SMTP id a92af1059eb24-1c9ba356197mr1407011c88.31.1797934624062;
        Tue, 22 Dec 2026 02:17:04 -0800 (PST)
Received: from end ([113.199.229.131])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm34218755c88.10.2026.12.22.02.17.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 02:17:03 -0800 (PST)
From: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org
Subject: [PATCH 1/2] scsi: target: core: Don't warn on initiator-sized data buffer allocations
Date: Tue, 22 Dec 2026 16:01:51 +0545
Message-ID: <20261222101652.24000-2-sujaltuladhar1231@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261222101652.24000-1-sujaltuladhar1231@gmail.com>
References: <20261222101652.24000-1-sujaltuladhar1231@gmail.com>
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

The size of a command's data buffer comes from the initiator. For CDBs
with a 32-bit allocation length, such as REPORT LUNS and RECEIVE COPY
RESULTS, it can be almost 4 GiB, and target_alloc_sgl() passes it to
sgl_alloc_order() unchanged. Above a few hundred MiB the scatterlist
array needs more than kmalloc() can provide, and the allocator warns:

  WARNING: mm/slub.c:5459 at ___kmalloc_large_node+0x120/0x140
  Call trace:
   ___kmalloc_large_node+0x120/0x140
   __kmalloc_noprof+0x338/0x448
   sgl_alloc_order+0x74/0x324
   transport_generic_new_cmd+0x1c0/0xad0
   __target_submit+0xfc/0x2a8
   target_submit+0x2a0/0x330
   iscsit_execute_cmd+0x4e4/0x680

One REPORT LUNS command from a logged-in initiator is enough, and on a
system with panic_on_warn the target crashes. The failure itself is
already handled: transport_generic_new_cmd() fails the command and it
completes with CHECK CONDITION.

Pass __GFP_NOWARN so a size chosen by the initiator can't trigger the
warning, as commit 737a3b535247 ("nvmet-tcp: Do not WARN on
remotely-controlled oversized SGL allocations") did for the NVMe target.
ib_srpt and the EXTENDED COPY code allocate through the same helper and
get the flag as well. A large legitimate I/O that fails because memory
is fragmented now fails without the allocator's warning; the command
still completes with an error.

The problem was found with Claude, an AI coding assistant, while fuzzing
the iSCSI target with a raw initiator. It also helped write the fix and
this changelog.

Fixes: ec98f7825c6e ("target: Eliminate usage of struct se_mem")
Cc: stable@vger.kernel.org
Signed-off-by: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
---
 drivers/target/target_core_transport.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/target/target_core_transport.c b/drivers/target/target_core_transport.c
index 4629c9343bb6..06ea3274ea6d 100644
--- a/drivers/target/target_core_transport.c
+++ b/drivers/target/target_core_transport.c
@@ -2822,7 +2822,7 @@ int
 target_alloc_sgl(struct scatterlist **sgl, unsigned int *nents, u32 length,
 		 bool zero_page, bool chainable)
 {
-	gfp_t gfp = GFP_KERNEL | (zero_page ? __GFP_ZERO : 0);
+	gfp_t gfp = GFP_KERNEL | __GFP_NOWARN | (zero_page ? __GFP_ZERO : 0);
 
 	*sgl = sgl_alloc_order(length, 0, chainable, gfp, nents);
 	return *sgl ? 0 : -ENOMEM;
-- 
2.54.0 (Apple Git-157)

