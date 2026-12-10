Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796902157;
	b=NkTuvQmWe0pNLmKZ8t0G0xFQQHRdE8/g5mvGionopN3tS72+c9RKpiJUYmC4qowFnZov
	 fuI9gJ9QVVOmT1Eq4PQaXLqD4doH3HLLL8UEAlUwgFSa4Hiekl5DkGgiuri4AvtaU+gDm
	 OwTf1JelNQjSeIajjc20ZBDiPKDiqx2gp5Am+WVhNYtLQm04EHdz1x3KLS7eOqEDwkeFK
	 PVF7GVrarDA81QzaARybohm7+TZH0Df/5Pm9nFp8Y5Q/zfAkSTl1+PZPQHP21SPhVht22
	 zGTee4n6Y9lJcpvcuYJ9PLIUxZQ2OcqnBM9/raaOVhaRg/8PQs6dPiCTAPJ9Iert18w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796902157;
	h=DMARC-Filter:DKIM-Signature:Content-Transfer-Encoding:Subject:Date:
	 Message-Id:Mime-Version:To:Cc:From:X-Lms-Return-Path:X-Mailer:
	 X-Original-From:Content-Type;
	bh=TucbHqr/CWefoM7huDlGG8uuBwFzdRfj++M895Hfnig=;
	b=VFmkol2fyJndZr6PeTgWdhEknYA0bFw+CHBmuEOj8X0+xc607UC0V1iYL0rdkr+cNNnB
	 eBx+r0x9S0WwBf9u6ARllqIeTL0bQGMVBOs7excSLcoG+zlrbFt7qvH1MeYfsFSJz3Ucx
	 hfsjdbVuJmga2w7tnqu7zViKKm+/MHW81Pq8rHi0xTL73NlqTrFh9aHnW4bwxqlyju/g7
	 zjFQ4K00NKTS87bTvKvgx1RidQ3v+BoZ3tthJMUyHShz2mDvp7s4G/admDUwEWamrcZYJ
	 fMV0yLZRya5Uqq3OLJkdOV2eB7calxUJN4IWzIpA+M8zS11MZhr4LptxKpLX/iwLksw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=Z786uJHs;
	arc=none smtp.remote-ip=209.127.231.112
Received: from va-2-112.ptr.blmpb.com (va-2-112.ptr.blmpb.com [209.127.231.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC8EF606A31D
	for <linux-scsi@vger.kernel.org>; Thu, 10 Dec 2026 11:29:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC8EF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=Z786uJHs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796902151; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=TucbHqr/CWefoM7huDlGG8uuBwFzdRfj++M895Hfnig=;
 b=Z786uJHspyKsee4Nd8n29QIYRc+m9OmW2KnRaJVzdHE8eNmpeQz4FtaSbv52RgT/G1TWjH
 tGwrNTzXB2qqHNqT84F1d1103Gk0Kxy9N4rxoRRHmGlE++DpNFZDtgT37dhBWfSoyllqQT
 M4k3+0meR8NRK7xPCsQ2i3dpd2Qm+M/KvitSPYm1yb4/hLlfRJ804Lpv3Zq7850PogMFfx
 GyRxki+3Xq4HPIvxm8OmEc/pJnTgeiAU3vTMlb+Ni2QIAz5gkKXqzchEbd0VeItHHs3nRo
 zkLItZMMrYQyVntYFxAZfhz726LDCU6amtddzw8f+tU76ZOphhwCYWmOQUw1mw==
Content-Transfer-Encoding: 7bit
Subject: [PATCH] scsi: scsi_debug: check device type for leaf commands
Date: Thu, 10 Dec 2026 19:28:30 +0800
Message-Id: <20261210112830.87485-1-zhaogongyi@bytedance.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
To: <James.Bottomley@HansenPartnership.com>, <mkp@kernel.org>
Cc: <linux-scsi@vger.kernel.org>, <linux-kernel@vger.kernel.org>, 
	<Kai.Makisara@kolumbus.fi>, <jmeneghi@redhat.com>
From: "Zhao Gongyi" <zhaogongyi@bytedance.com>
X-Lms-Return-Path: <lba+26b1a8d05+59b420+vger.kernel.org+zhaogongyi@bytedance.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
X-Original-From: Zhao Gongyi <zhaogongyi@bytedance.com>
Content-Type: text/plain; charset=UTF-8

scsi_debug_queuecommand() checks the device-type mask for opcodes with
attached definitions, but skips it for leaf entries. A FORMAT MEDIUM
command sent to a disk therefore reaches partition_tape() with a NULL
tape_blocks[0] pointer:

  scsi_debug_queuecommand() -> resp_format_medium() -> partition_tape()

Check the mask for leaf entries and return INVALID OPCODE when it does
not match the device type. This also covers other device-specific leaf
commands.

Fixes: 23f4e82bb9eb ("scsi: scsi_debug: Add support for partitioning the tape")
Cc: stable@vger.kernel.org
Signed-off-by: Zhao Gongyi <zhaogongyi@bytedance.com>
---
 drivers/scsi/scsi_debug.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/scsi/scsi_debug.c b/drivers/scsi/scsi_debug.c
index c5c4312e23aac..d1108f82ea97f 100644
--- a/drivers/scsi/scsi_debug.c
+++ b/drivers/scsi/scsi_debug.c
@@ -9749,7 +9749,10 @@ static enum scsi_qc_status scsi_debug_queuecommand(struct Scsi_Host *shost,
 				mk_sense_invalid_opcode(scp);
 			goto check_cond;
 		}
-	}	/* else (when na==0) we assume the oip is a match */
+	} else if ((devsel & oip->devsel) == 0) {
+		mk_sense_invalid_opcode(scp);
+		goto check_cond;
+	}
 	flags = oip->flags;
 	if (unlikely(F_INV_OP & flags)) {
 		mk_sense_invalid_opcode(scp);

base-commit: aa4c3f7f1c683cbe2da332774e439376d651faa0
-- 
2.39.5 (Apple Git-154)
