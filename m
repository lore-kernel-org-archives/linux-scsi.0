Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797080016;
	b=ZGwATGY2fstdBt7Bn4D6TRz+WtTdhDg9fy5yao4/SDNssZRHH0oehHSL+OtAftBqQhyD
	 aumCx4Weam+3xP/hMIJOxiQJMa3Y2paRb8PRcCeHf9/B2tsKRg6vDeLI1J3wvRZsqX6Fr
	 tnoVOJ5xFRcsMTqEyrzzGTbPrIRdUXWY8XoAHJCuvgpxQNPbeJ9s2kjvYTzmo0GtGRqol
	 6pB116zSOylJCNxBSJEC8kM2j/IYCPw9GNeOM9B4hzU0SDWTy/4z5CwucquBcAgBK5Adv
	 iG4N4mvxrPWRYW5bEKuVY/+tkRlgqd7us7rFcuYauJ/mHaqVXeH7pwjzdrepSsXQTkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797080016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=W6ByZw+xCRrhVpnQvtMgTGjsvmo7sZ5a4TvaQDC910U=;
	b=vbI1YjpZwKiScBKxivvIiB7RXbFqeVbKBjwront9lBaq+a/bZMC2x7C+oHZtU6QHszAt
	 1BGgtVUvzhvtsmiNzE/OenAOq8wDSWmc8YLzPZzb+CbPXN3YeQZIBR8xh+eQ+ZMSgnm2T
	 jmgSvAoP1AXDm1K/zqvccRXDxNyPe6AuXyw5m1POwzvLq2u7DsC6wu4+3yqmFZW2S/KP9
	 f8OT93bcoMFhMsMsZ5DujmKxLvYSmtRXJb9AJg2rsyElEOsgmteLBHbpw2ORvsG9v1Y1m
	 Szqrf8Om5FsC/fMARw/+Pd6cNnWQb5VqQR6NjpOvtR5e+dUlfNP7erFn2DonIio66Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=np7Pb2l0;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED08F606A334
	for <linux-scsi@vger.kernel.org>; Sat, 12 Dec 2026 12:53:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED08F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=np7Pb2l0
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e44359a6c7so743803b3a.0
        for <linux-scsi@vger.kernel.org>; Sat, 12 Dec 2026 04:53:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797080015; x=1797684815; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=W6ByZw+xCRrhVpnQvtMgTGjsvmo7sZ5a4TvaQDC910U=;
        b=np7Pb2l0FfjDG0HHdDAzU7D3tG2HxFP8zx5aA9xppQUkOFIyBHx1RHWm6D624SXdCK
         A3hwvJ8KCporrTpO1SAYMqb6lEjlU8Q/zm6rtBEKo/orec+AN1Rv60CpbZ95NHzk5dNe
         NPFyVCWrtoONAVew385niIQYpg3NkBHqybYmcT3LNu7J2uDe7ObiHEQMTwW14HFa8tUQ
         T6r537Qk1b5lUkzZmEF2XCWS4Td0znppjHs09wYk75tfg8bvcVUA17pz/UAhe1z2tB/H
         CjadiUqaoi5KRTdaO2jPMFvhZOy+RU/DwIWja97BFnndz4rtorkiDUdpkr38yXj8/Fco
         UKHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797080015; x=1797684815;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W6ByZw+xCRrhVpnQvtMgTGjsvmo7sZ5a4TvaQDC910U=;
        b=OcX1FF7frt0t10FlZzdzvq0m4prsSxBFXPUjTPT/NVWsJ7RpeiV7IraUNLb3vU6nfT
         s9NF4bFtbuX40L0c6UPprUCSr/NsIHdzfu3KgTOpqqtuoTh+npAPvapo+QZRxfqJPiQS
         g7ZbUqU5L8TyUo3YLEoRiLYF+HsX+Y7KEACBpg4JsqAk4KWtH2yq/GewFiNIcjrdnDIR
         8nAzwkyRZEcSGZKwhILDl9g/D9iASUUAE65ru0Mh8DhPfGF33CJqWvt7KtRYOkoDao0g
         mnv/Y229IA4C956+UUe+sVAxxoEyS1RnQUBIluhM7BU6AWuSr0eDh0/8QI4wH4s6+eTE
         Nu6A==
X-Gm-Message-State: AB4q+uHt4ZDHrEepHQVPwGntZYY57QdRE9VXwUsWQ1xx6QtwrFAjVflx
	zWIdF9M5SdHY/GQJ7LK1Wxu3zDQGLa0soqQ24N3fvTUbjttK4IUkR2MCAv862APaBj4=
X-Gm-Gg: AZFdTZdFbDbN+5mYWntAOB0TUFOc0xLl+WCKS+N1O335aMd9PE17tfg+Oo/GFagIhzC
	kfwTAKSrxEpl421Czuy6xnRzpOWXJvSbJDTDpr1rfQe1ZpEvh5GfgeM7mwHkZiPbF0GJRUCOIdD
	GxwcxdJeX01wbq42/TD6s7l/3uplQjw7gIZAAtZKUEGQlrD1qFI98Hkm0Tytjb9yBmxCE8eoa88
	Zf87FRULvGhxJtG+8/b73gHBoZDKG08T53T1Mo1DPb3k/3dUCWCGMvPyMcAIlljPtvSKGeS3cVR
	hUX8X5+J3xeNUHZJE1EUXcaRBniDC3iJWytIgsnobc3sOpS//4pKBkvkuXQV8/9gXoCDygwmdLr
	UyghxdMWTXrgoe1zxjwWjrUz4H5k5x6G3R/U/RQ2lgIOJB6gCgVFypFFQVViMIMxcKlKz/dgb2B
	hPOfoDK65pO5T8l0e9C9oZj4Dk/eKFzeV1AoB4XSHiId8nxnnvY9nZa0H7+ezTPFXEQ/pH3imIk
	QDB7P8pb8MDYLmRmOSv10mb8GaQM/ZiTssJrunskUNx8+2IqmP+oR31IUg7V4+iS9b5eS0Loqre
	y9aEbsRG8zlqrlQFRUbPSYgC6DkKmWSMkc8ETQQ0XK9o3KU=
X-Received: by 2002:a05:6a00:421b:b0:8a0:1e49:71bb with SMTP id d2e1a72fcca58-8e9848f4e80mr1323330b3a.57.1797080014878;
        Sat, 12 Dec 2026 04:53:34 -0800 (PST)
Received: from dbg-srv ([188.253.12.39])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea4535df30sm188521b3a.42.2026.12.12.04.53.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:53:34 -0800 (PST)
From: Jia Jia <physicalmtea@gmail.com>
To: "Martin K . Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] scsi: target: sbc: reject protected WRITE SAME before DIF processing
Date: Sat, 12 Dec 2026 12:53:13 +0000
Message-ID: <20261212125313.16890-1-physicalmtea@gmail.com>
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

Restore the original data length before returning the error, since
iSCSI still uses it to allocate iovecs and drain Immediate Data after
a CDB parse failure.

Fixes: afd73f1b60fc ("target: Perform PROTECT sanity checks for WRITE_SAME")
Signed-off-by: Jia Jia <physicalmtea@gmail.com>
---
Changes in v2:
- Restore the original data length on rejection, as suggested by Sashiko,
  so iSCSI error handling uses the length supplied by the fabric.

 drivers/target/target_core_sbc.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/target/target_core_sbc.c b/drivers/target/target_core_sbc.c
index d50be66d32b9..b25f7de20e06 100644
--- a/drivers/target/target_core_sbc.c
+++ b/drivers/target/target_core_sbc.c
@@ -285,6 +285,7 @@ sbc_setup_write_same(struct se_cmd *cmd, unsigned char flags,
 	struct se_device *dev = cmd->se_dev;
 	sector_t end_lba = dev->transport->get_blocks(dev) + 1;
 	unsigned int sectors = sbc_get_write_same_sectors(cmd);
+	u32 data_length = cmd->data_length;
 	sense_reason_t ret;
 
 	if ((flags & 0x04) || (flags & 0x02)) {
@@ -342,6 +343,12 @@ sbc_setup_write_same(struct se_cmd *cmd, unsigned char flags,
 	if (ret)
 		return ret;
 
+	if (cmd->prot_op) {
+		cmd->data_length = data_length;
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
