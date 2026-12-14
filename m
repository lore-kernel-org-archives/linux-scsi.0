Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272005;
	b=nKkCgY4BOYIptYltn+50lJQSfg3BwvhfnFlRhkfe9ON5Ad1FLv+6lhkU5pKnKQ9QFYDo
	 UevIFouSm51AaaczVd9hU56/mRivoI6YsitkibMMFfzS4UUNc58VrXHxXbFFYiZyXRRsZ
	 zDr1yJBJ7TTmHsLvJ1r8Mp1z2AxgitjQiqPaQpfPK0hU0ORn/ZSTdI9jcEH4ohZLSD2v9
	 3oJno8Qeg8KpnG7F4yHgvZ6H5CxMqpQqdxBtO7e4m1d0lcEdcD3/1v+xOz9Dq8PYyckRZ
	 48NfYONtas6SajFsHAUjJnvFFD5RJr2G+JRVUX8pk03tozbsmmLVoeiISVoVEtQAyfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=/Yu8kGrnYq7vpnVPIdET4RhZA00ipFRQZzm02OzUGLk=;
	b=l8tFjSVaMf9ZRtJ3WO1nfqUhwyJ18V/sGb4RLEjS/pgS+1Qtz6trc5QgmQfTI7nbSTaz
	 EceWUGjjAVjvQznK2lZpT2XaHZx88qzgXViVlIiNarMfV1TGCB3iEPWdXGYsqliTP3S0+
	 Rv922ULXEEyJJhDkzvfYANBOfJXp7KjBNf6U68C25Z9H1NT4PqlIGkJc+mcqT1o4WpoAO
	 YzkJEeT/D/uyZ3WU4NcizX12ZnphaQ/CbvDmWb2BHhvkrB6WKwast/AAvr2OWpDEK+Uar
	 UBjeV2uzFeLLS7VyZsDUu5sErPI0JupctvJvDNRHw7YC0ibKBNrQVnFuX9LNUguG8fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FYsmbnJ9;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E49A606A322
	for <linux-scsi@vger.kernel.org>; Mon, 14 Dec 2026 18:13:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E49A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FYsmbnJ9
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so3182108eec.1
        for <linux-scsi@vger.kernel.org>; Mon, 14 Dec 2026 10:13:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272004; x=1797876804; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/Yu8kGrnYq7vpnVPIdET4RhZA00ipFRQZzm02OzUGLk=;
        b=FYsmbnJ9FUfYP18Bz7hqnxLBgFPmZd3NwKFu8QsHwp5xzhsX5dbe3wP+Rtu9x24NoB
         nz4YMx1fbHnVffdaHING267wg5ly5VWLXYC8+Y52qz4I70WxnfWx5EZFdBO6fINN2sQw
         ScZmeAmaoY2EnbApcBN0JC10OUYxxV5DGeDhvwOaDEnYq6ZLAFzjVbLEh6L9W6asE59m
         XFX8qx2WHjOn82Ubh/oski49n1OxhtzkVIF2kVHZHj3HxkV/ktdnmRG/7nf/dA9hHdC4
         kvDXqtv1tmXmumQXsFUlYF35aq+XWX5gawvLuqNwz5x9C3Om57iR9bmrkLD2pw9hxVQu
         ZYXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272004; x=1797876804;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Yu8kGrnYq7vpnVPIdET4RhZA00ipFRQZzm02OzUGLk=;
        b=PNJPqphNhoELprnrN/GnCkI//EmPGf6gb9G92DDx9iRLXfq/m2E/NA3wIUr08ZNn06
         a9ezrUCgMpJYCePQ9P37f4pxvS5Xq+QkKLGeymIj2lJqV9pMAvvBZqiteLRfFbDdcej4
         lhxPvmzsJHOgqHEeubxhTNvyw+Pfw6RWU/H3zj3FrAT3wuB6V1nxfqLB27O44dlEPNH3
         S2ggkk+CrX874Pcd7B4c9weGXg9yILt43p3GfDS4mdS8rvhYMsrDanXDZPsPXiiOkjhu
         vWwgo1PvPu2rotrEB0Ng5ho9ov6/SV6T26NxRpdl/FsuX8pQyr/Rf49u539Is7HreQEE
         Vtnw==
X-Gm-Message-State: AB4q+uHmmav5/2CSSOvridTaKGMj3z5x9jfxtePNN1bQMtMeTyj8SmOz
	HrTF/d41Ba30v8lDfB2Tkwuns6MwAR6osgvZma/HDzPLZC9GpkVnHhTky4CSNbQcg3MBZ3wd1EI
	iXFkWwu/aRQ==
X-Received: from dycmc9-n1.prod.google.com ([2002:a05:693c:2209:10b0:386:b9bf:ecab])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:5f04:b0:386:acf5:b4b5
 with SMTP id 5a478bee46e88-389fc960de6mr8440607eec.23.1797272003209; Mon, 14
 Dec 2026 10:13:23 -0800 (PST)
Date: Mon, 14 Dec 2026 10:12:52 -0800
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214181252.528192-1-irogers@google.com>
Subject: [PATCH] scsi: bnx2i: Copy isid_lo and isid_hi separately in bnx2i_process_login_resp()
From: Ian Rogers <irogers@google.com>
To: Nilesh Javali <njavali@marvell.com>, Manish Rangankar <mrangankar@marvell.com>, 
	GR-ETH-Storage-Upstream@marvell.com, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

bnx2i_process_login_resp() copies the 6-byte iSCSI ISID from the login
response CQE with:

    memcpy(resp_hdr->isid, &login->isid_lo, 6);

assuming `isid_hi` immediately follows `isid_lo`. In
`struct bnx2i_login_response` (drivers/scsi/bnx2i/57xx_iscsi_hsi.h),
`isid_hi` follows `isid_lo` only on `__BIG_ENDIAN`; on
`__LITTLE_ENDIAN`, `u16 tsih` sits between `u32 isid_lo` and
`u16 isid_hi`. As a result, little-endian hosts read 2 bytes past
`isid_lo` and copy `login->tsih` into `resp_hdr->isid[4..5]` instead of
`login->isid_hi`.

Copy `login->isid_lo` (4 bytes) and `login->isid_hi` (2 bytes)
separately, mirroring bnx2i_send_iscsi_login().

Fixes: cf4e6363859d ("[SCSI] bnx2i: Add bnx2i iSCSI driver.")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Rogers <irogers@google.com>
---
Found by GCC 15.2 (-Warray-bounds=2) on an x86_64 allyesconfig build;
Gemini helped audit the warning and draft the patch.

Verified in QEMU (x86_64 little-endian + KASAN/UBSAN) via a temporary
KUnit harness calling bnx2i_process_login_resp() with isid_lo=0x44332211,
isid_hi=0x6655, tsih=0xbeef: before the patch, resp_hdr->isid received
"11 22 33 44 ef be" (tsih leaked into bytes 4..5); after the patch, it
receives "11 22 33 44 55 66" with zero KASAN/UBSAN errors.

 drivers/scsi/bnx2i/bnx2i_hwi.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/scsi/bnx2i/bnx2i_hwi.c b/drivers/scsi/bnx2i/bnx2i_hwi.c
index c22f1c981d02..ba6be05269ad 100644
--- a/drivers/scsi/bnx2i/bnx2i_hwi.c
+++ b/drivers/scsi/bnx2i/bnx2i_hwi.c
@@ -1463,7 +1463,9 @@ static int bnx2i_process_login_resp(struct iscsi_session *session,
 	resp_hdr->hlength = 0;
 
 	hton24(resp_hdr->dlength, login->data_length);
-	memcpy(resp_hdr->isid, &login->isid_lo, 6);
+	memcpy(resp_hdr->isid, &login->isid_lo, sizeof(login->isid_lo));
+	memcpy(resp_hdr->isid + sizeof(login->isid_lo), &login->isid_hi,
+	       sizeof(login->isid_hi));
 	resp_hdr->tsih = cpu_to_be16(login->tsih);
 	resp_hdr->itt = task->hdr->itt;
 	resp_hdr->statsn = cpu_to_be32(login->stat_sn);
-- 
2.56.1.987.g2ec0ab4260-goog

