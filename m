Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237257;
	b=IbzGGTNtX69qyLN3r0+QjiGrlAKU6cmMUkDAWLx0NqAr/5Bho+msms+J3wpgOwvrGhE2
	 XyuEK/6atP+F306lffvoY87R77QWp3C5NdsEi+4sGAWhVvKOSrGcAkCpEtE977AjUgfKz
	 RyPCWOyNahXilUfAJguO5ZCEBYWdxjdjyWjdaK7jePuH+w9xjoGb36UICDPLjL1XOmW9b
	 Xyi80g3E+b+S+yip+CU+Cz9JpkYzNNe4hAV9JrwCNC3PyvcbnzR/LVKhaOLcaf83SdntP
	 /fT37XYj3kY7/laiMIBrQX/Cq4ofS/CSaqTGpjrUVOrl964cLKNe1YXUlyk8vNTgdng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=VSYYdVLVmxa9Gaof6UwSLU5fmpfbvq80GsQiAbJLgyU=;
	b=PZTjF9+XCelnSWDpgfWAM50LMO+y/X2vuIOdmpr+hJnEjdaV9hsIFrleGPVapuMzeAdC
	 L49fPATQUrn9fKmymy1HlhxBqGnNu4Guwrd9xlJboCIe0s2qEWqgj4juZS0QIcUhLXcBp
	 U9BWktqmr9vtSI/TcFR9GZXlEf3kDUifIpojx1a/h7vaSx2FeKLuKXIng6dhBmkNlGRmC
	 w8W/P/X3jImnuyC8Gk0hZMXffs6MFTmOhM9eCtQb+X/R0e0dli3+DScjpV5p1e84zckJy
	 92WQxdaIUl/uGbQzBL5of+33MbMnUnp1VFZXmHu66oarCSfN19eu9urNVxMssB3YYtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qGXCNQPi;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F56D606A31D
	for <linux-scsi@vger.kernel.org>; Mon, 14 Dec 2026 08:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F56D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qGXCNQPi
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38699cf08dfso4640994eec.1
        for <linux-scsi@vger.kernel.org>; Mon, 14 Dec 2026 00:34:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237256; x=1797842056; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VSYYdVLVmxa9Gaof6UwSLU5fmpfbvq80GsQiAbJLgyU=;
        b=qGXCNQPiGmcBkJK6lPoqu5Ko1QahsHSN/mRlb/Qr0qaPzzmIvaje9+QsOjUbc4fUt1
         JnjvDu0397bF0iI+WSkHPXh9roHstAc7vAtoWmHMjk23VNxgA3p6djWxvQ3MPCRavudO
         4Fu10ycsex/g7i02pcKnvvV56dAYa5PkP0oQ88fBxc81NyqUBYzWjNFEDo+JX4S2Ae7o
         InyGJKZyRNeTZ7PXhxFlzVaYu8toMcaNXQt1o9cK0qc6myMytkKdAHk4mMRPoQ5yirwZ
         VdXE5SCHwyhYrrkytZIaMc3oC5wtZ7Au28AbclIU7GixpKbATExOvP1qyrbqe925Q8lb
         FZoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237256; x=1797842056;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VSYYdVLVmxa9Gaof6UwSLU5fmpfbvq80GsQiAbJLgyU=;
        b=QFLnNelZcuRwm0os/OQBpki1jSTA8K9hVuRapp1/N2A73d9qptlsNiG5H2WXX5/LLJ
         GIfMedVFoHdIvKPDp+Iomsvh86vNvD8V4VgyJMu2wpWLVVmI3ycqAaUpdLpLcERoYJC7
         tWKdMKUi3V3RXxEfmFs05JE+yVmg4tqzlUxKDp7T3PVhptLkYKBHPPlk0gDtN7mabDvr
         EzIIKlPYLKgO85O7XFqHQY6CABJwKwDrMA1sajF2gFf1lWvvWlX2bV+z1BIquTqM9ESn
         12kuaAjXCyvqUJE/yuar3r2W6hRmWphbzUsurnpYZGQViNRe8zTRQqazjLSgdpbhtotG
         r+XQ==
X-Gm-Message-State: AB4q+uFWzvOSouStVNEt3wG6UW2XSyav/yBIvXL0Zv4fOUOzImqipfxj
	wTaylHPqk9JYAspM9oZ5meGIrjR3z01c0o+n+VDnBdNrrdcXrO5bJEtRhHFWVAOUBCc=
X-Gm-Gg: AZFdTZc3cOwCMNnc4t4Vii7nhwhbOWl5wrKVPfKtO8TOsDJI1SIFTnzzWxkhP4lENZt
	wR2iqVrp9R5aXWK+MUISEAztREO7upbvE3s44vPBuXT+c8ozZNDl9UsRCtX5k5PZbN64h0/a2t0
	qYeLmGF6Q6tTvYmTgb+mWrCOvjNNgeY2Sz0agLgc3rJpiCXINqwNQogyv+FKdhrP3JXKZjK4jAk
	Fd8J0XfIp2ht8/eMNkHmOGBUPjKjOYJTz+J+lR2HvvKMKycKNUkikP/B9O2ql4VcWWRY1GjfcAl
	UchAe+Urk1i9uUh8Vz2twpqa+Qk1Q0OZv3gHlhAGQMl/v4/M8LHKdtqM22kI5aPGdr2Z4q1KwaQ
	1k0bgiaqrwXIJTTH7EcHbKVOf1QPLgCdiC95d0M+NsobPrSUospmxVBxAfOUy/uS/VBoqRf4Xny
	+InBgG80lJXPZgKrDYAc7mfbh8zfSSR1rfP83e5QxGUFZgb6XJZKpY5zEhAfqLhS7xk0J4H0frX
	NowhH/gFmsYOsEaV3+rHriUEOEzUDigdiIEqwIMzDwfPR7oMLKVRcknYQkD98mkAdFxWNAoGRJE
	gdtlgsjVbsBjZ56GdppPHLgD6A==
X-Received: by 2002:a05:7300:3b1a:b0:386:b494:8642 with SMTP id 5a478bee46e88-389fc90a273mr6478330eec.13.1797237256033;
        Mon, 14 Dec 2026 00:34:16 -0800 (PST)
Received: from dell.vpn.host.chaitin.net ([2001:49f0:d142:0:1fa4::])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm27450492eec.25.2026.12.14.00.34.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:34:15 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Nilesh Javali <njavali@marvell.com>,
	Manish Rangankar <mrangankar@marvell.com>,
	GR-ETH-Storage-Upstream@marvell.com,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] scsi: qedi: Fix double host removal on iscsi_host_add() failure
Date: Mon, 14 Dec 2026 16:34:08 +0800
Message-ID: <20261214083408.3846488-1-0xbeac@gmail.com>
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

In __qedi_probe(), when iscsi_host_add() fails it jumps to remove_host,
which calls iscsi_host_remove(qedi->shost, false).  However,
iscsi_host_add() transitions shost->shost_state to SHOST_RUNNING via
scsi_add_host_with_dma() before device_add(&shost->shost_dev) fails and
undoes scsi_add_host_with_dma() internally.

Calling iscsi_host_remove() afterward drops the blk_mq_tag_set and host
references a second time, triggering a refcount underflow warning and a
null pointer dereference in device_del() when scsi_remove_host() runs on
the already cleaned-up Scsi_Host:

  refcount_t: underflow; use-after-free.
  WARNING: lib/refcount.c:37 at refcount_warn_saturate
  Call Trace:
   scsi_remove_host
   iscsi_host_remove
   __qedi_probe
  Oops: general protection fault
  KASAN: null-ptr-deref in range [0x00000000000000d0-0x00000000000000d7]
  RIP: device_del

Jump to a dedicated dbg_host_exit label before iscsi_host_remove() when
iscsi_host_add() fails so only debugfs teardown and host freeing run.

Fixes: ace7f46ba5fd ("scsi: qedi: Add QLogic FastLinQ offload iSCSI driver framework.")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Compile-tested with `make W=1 drivers/scsi/qedi/qedi_main.o` (0 warnings).
  Reproduced the refcount underflow and KASAN null-ptr-deref in QEMU using
  a probe harness failing device_add() inside scsi_add_host_with_dma(),
  and verified 10/10 iterations pass cleanly with this patch.
 drivers/scsi/qedi/qedi_main.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/scsi/qedi/qedi_main.c b/drivers/scsi/qedi/qedi_main.c
index f394fcbb97e..b76e2cc7a95 100644
--- a/drivers/scsi/qedi/qedi_main.c
+++ b/drivers/scsi/qedi/qedi_main.c
@@ -2714,7 +2714,7 @@ static int __qedi_probe(struct pci_dev *pdev, int mode)
 			QEDI_ERR(&qedi->dbg_ctx,
 				 "Could not add iscsi host\n");
 			rc = -ENOMEM;
-			goto remove_host;
+			goto dbg_host_exit;
 		}
 
 		/* Allocate uio buffers */
@@ -2802,10 +2802,11 @@ static int __qedi_probe(struct pci_dev *pdev, int mode)
 free_uio:
 	qedi_free_uio(qedi->udev);
 remove_host:
+	iscsi_host_remove(qedi->shost, false);
+dbg_host_exit:
 #ifdef CONFIG_DEBUG_FS
 	qedi_dbg_host_exit(&qedi->dbg_ctx);
 #endif
-	iscsi_host_remove(qedi->shost, false);
 stop_iscsi_func:
 	qedi_ops->stop(qedi->cdev);
 stop_slowpath:
-- 
2.53.0

