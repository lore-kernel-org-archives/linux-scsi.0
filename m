Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071526;
	b=BfG3WlJ7/bNioUydWpjj7bZ4AquPxyY/3xf+iEjTlnr3ygFkv6lzEMsIPcsT2a20KOiO
	 k21Pyfcxx0XndirkA3PFRyZFfxh0E0XBUAkv6u0DyQlxyL5Zs5bDVPbKZkC75+qCuGLKJ
	 0Falw/u8of1rzUbPZtLI+SkPbv9Bco59TKl8VTnuGy1AvzVrmYc0ncPK/yiuuGf9Hjpbu
	 txzuyXOTENtiCD3IdJMyWlihKj6ZZfF9Bm9Y+xpG5oiQIEvJJIiB1y1u/n3QTpnVprD4+
	 JNNFsbkL404TIUa9TnbpIu3OqbrdFUNThUlWR22pOJXxWUy9ZueJCvV8pzO849FxFWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=O3IX6Cg94V4hVIKYVe7e+wmZexEMkJFBnCSDb86Qapo=;
	b=CmEl97wQCzWK9WOHdH6uBVLNcBLSm0fmmmRq5H285BCKPlxpfIyQ0QZmSdPN0EigLGGH
	 G2DnzdyfT/g1ZN3L5c2cjV9i+ltjXRK+rntJGoYsPUuN/ya2REPZsBxXlaKu08vcTy0Bq
	 ASp3P6u1cFspjBFwaz3f//5qph3dVCUJQNGtdeXTZUlSFgoGm47lbEvUjzbvc76THL7vT
	 0Pd8YaHcMqB18Yvl+EzGGflx8v6H94Dcg/NoUl66ehnJGxncxT2k3h72WE0bTm9u6QOck
	 l4BBOVObT4jCcrJ7s7/Uo42Q4MDhTZe20nNDzJKtnfRg/h1wUs78mAfTpO2j0VFJtWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KLL5aT1q;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DE21606A31A
	for <linux-scsi@vger.kernel.org>; Sat, 12 Dec 2026 10:32:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DE21606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KLL5aT1q
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f4b1592265so239345ad.3
        for <linux-scsi@vger.kernel.org>; Sat, 12 Dec 2026 02:32:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797071525; x=1797676325; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=O3IX6Cg94V4hVIKYVe7e+wmZexEMkJFBnCSDb86Qapo=;
        b=KLL5aT1qkg4hftE1Kn7LT4M6x3//f8+EHrxA918O++FzVcO6i0tMR2sxLLMB/XQ+1v
         XcQLTUy8s2V7gig07sMSwMgRMg0QvDwdWWzYPxR9Rovx6EOyUH92B+037zUU3UAerg+D
         E3KOpQq7R2GLmvGGuzlQatqo6PiDysZxBf8zCZLDf5+XnsCxo24kEcC5HTQqC77AHZ7g
         gjVkQLsgLc8KxKhHtbofLcJBOD0snoa0CfkkrtXrhBAFeBWIE7byiUu0FAX53PFK8SEt
         Y9TWlYIru+R/pulqKKhYHBdeb5arGyrzNDERye7gY1Sk8HlR1fPELv3KfI8Gk2IzgiJC
         UK0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071525; x=1797676325;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O3IX6Cg94V4hVIKYVe7e+wmZexEMkJFBnCSDb86Qapo=;
        b=lZUNZKBcSbE7fy5Mz04plnQVbPgDYNhUoW0p/UutZAnZW3sOPUm8P9gcMPgCTW3ogX
         ejPFQ8AXlguR3Ea/V0syJxl4CE8ECYhtkm6nOIlV5OJv5YnGIuNrxix/CErPbw0iTxSM
         iWxxYAtzt7aMoRDfZD3bh1qaSN3XlRinPzxrOplyJsYwL+Mo965YhJH6LHyzGp0i+Ms4
         rXKE4xQQ5mbApHXbxSgKNqOuXcD7nW2owYaGh8hcVNWHKvi3mo4h2SkxKhdaabsUmmhC
         vSMgD5FDK4xpz81QKB0gu5RnZtuUOAG+uBjzRAV/KdqjBzi7eRSCTv8fxQhqbOdIaiQW
         yLkw==
X-Gm-Message-State: AB4q+uFA5qGGhRyylk+A62oAU3fXlXpF8CyqVGLqOksHKdZuT5ZVwP7f
	LdvFmRAK4YU5rJa2aEKp5iA5TDL8hIjGZaKppBlq/uFURchhlEtrtGBQ
X-Gm-Gg: AZFdTZcdFXH/8fpWsjhp6UP27xCuh4Q/Tqa0BjbpCVYxZF9qb5x9R6aCUQp+ZZpFy3b
	fNROgDUHceoxGZHYK1Aip5VSfOZwPVJ68wA+M5VPRZncZS6bAsIv12+aA/etXlNkIwroLr8Miqx
	NLgOwYTfd40dk718gnCBDz8ke1JQmsZu+V2DooXKCFjUrr/esO2ulUCd2M21GeXnVpiqQK7jbeh
	0/gVnmEspW4EY6cZz8uvY1lqmNh/gXGfORX8kZG7m4GMTq2oAUlOp6FNREeKL/1aHN+kuqfA47D
	BJ6096OCWQkIlRvBDA0MScIox8BFpnerPYa9Q/L5Ij9mVcd4eLJq8W9Qh/ZxJUcWqlhWnmurzc2
	r1Sl8H1EpvmoPXnxrhl+XmSAiS6w/N9By2mKEtbEaAwQqua3lopqiKR+kM9mzToM2YZpMWx+Eb3
	+wNIWKsE57Kh5WjhsTPd+Wyx2stWZffgr4D7JivGRqL6BLjjsepDV87I0rpXoURB3GmkGOHldLC
	84klCzGh+rgUT7hsVY+Vca4SvAsN86jSVNzb38rv5roE1gh8Ndhwn6YlRpTDPM3PJeVIPdhDvh+
	F+FqORkQfjbKEkANXBLl6WzD7wedJQ==
X-Received: by 2002:a17:902:fc44:b0:2f0:4dea:d2b9 with SMTP id d9443c01a7336-2f49f544f67mr9707675ad.28.1797071524292;
        Sat, 12 Dec 2026 02:32:04 -0800 (PST)
Received: from dbg-srv ([185.220.239.100])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307863fsm433095ad.18.2026.12.12.02.32.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:32:04 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: "Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] scsi: target: sbc: reject protected WRITE SAME before DIF processing
Date: Sat, 12 Dec 2026 10:31:53 +0000
Message-ID: <20261212103153.13627-1-physicalmtea@gmail.com>
X-Mailer: git-send-email 2.53.0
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

WRITE SAME carries one logical block, but sbc_setup_write_same() passes
the destination block count to sbc_check_prot(). With WRPROTECT set,
this can inflate cmd->data_length beyond the supplied data SGL. A
protected WRITE SAME spanning multiple blocks produces this report
before the backend is reached:

  BUG: KASAN: use-after-free in crc_t10dif_update+0x91/0xf0
  Read of size 1

  Call Trace:
   crc_t10dif_update+0x91/0xf0
   sbc_dif_verify+0x549/0x790 [target_core_mod]
   target_execute_cmd+0x16f/0x580 [target_core_mod]
   vhost_scsi_write_pending+0xe/0x20 [vhost_scsi]
   transport_generic_new_cmd+0x2d5/0x690 [target_core_mod]
   __target_submit+0x93/0x190 [target_core_mod]
   target_queued_submit_work+0x56/0x160 [target_core_mod]

The fileio and iblock backends already reject non-normal protection
operations for WRITE SAME. Reject them in sbc_setup_write_same(), before
protection SGL allocation or DIF processing, using the same sense reason.
Checking prot_op also covers protection insertion with WRPROTECT=0.

Fixes: afd73f1b60fc ("target: Perform PROTECT sanity checks for WRITE_SAME")
Signed-off-by: Jia Jia <physicalmtea@gmail.com>
---
 drivers/target/target_core_sbc.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/target/target_core_sbc.c b/drivers/target/target_core_sbc.c
index d50be66d32b9..e8b4c17a7994 100644
--- a/drivers/target/target_core_sbc.c
+++ b/drivers/target/target_core_sbc.c
@@ -342,6 +342,11 @@ sbc_setup_write_same(struct se_cmd *cmd, unsigned char flags,
 	if (ret)
 		return ret;
 
+	if (cmd->prot_op) {
+		pr_err_ratelimited("WRITE_SAME: Protection information not supported\n");
+		return TCM_LOGICAL_UNIT_COMMUNICATION_FAILURE;
+	}
+
 	cmd->execute_cmd = ops->execute_write_same;
 	return 0;
 }

base-commit: 0caf783ff13f7742f816097f9beab830026a5983
-- 
2.53.0

