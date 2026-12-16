Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436228;
	b=rYYeWvvqw6COFiEBwHYxcw5zWuRNVScuTJCTi/KrrywekXw14mK+wG4rz48Yin1vCVzC
	 ZVaaihSm0FY/ttdaUzKjUz2IybQIegVgC/ZnpobJBdUEJRWY1mK3+P17UWqiI50Oq0kkj
	 nX3cXjBSlTIVxPNoTxyFXi40JQARpOWatW5Z2spOYukuxZSM5ak8u+2cb1guPsj/nkHCR
	 OclsuJMN5YSTwxvaW1ZF9oXHHVBCsPcVsyyRoRB/NhwW0vh2LoOonVnD9Nd86VvYgyE6x
	 UbJqn+I8MzuipQxXum2kCbHPPk8Xo4iGyD3jrf1RERtz02gteQjQ4WouqIDxHnhylfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xFUlj5gYeLeP7tpn3EEOuPPtFxmR98OZTZxr2/qFN9M=;
	b=iu+eB4jFFie0HaAT/aCYzw1tW5YZLHkC6IxxFTlahDd5+PfOWN/86smSVhhIWssho+TQ
	 GDUDlw+6xIgGOXON0E7BE+rUA1ZUPwV18M4BZrV/YH4P2fEUc+Fp8Ps4c+HX6++G45lqM
	 eH9upPcXvFDZJk/faS26f6DEkGlchc+MFzyzs0tAMuO7M4xL16xKcP8gR7p5dG7IbPhav
	 Ii7mPDPRGhU8r0tDnUL1SfM2Sfv9II12KxpzrO5RnS+ckxSyFpIKJxz8iyUhmMjIu5djv
	 jnWhJtGK++AzupvG3nDfvK9Tq1n5nWdwex+nd4lBQbXQcvoGEFI+3E2XPhKr5NstqRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v5oW1hS0;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C698606A69B
	for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 15:50:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C698606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v5oW1hS0
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1b9b956ecso1181969a12.2
        for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 07:50:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436228; x=1798041028; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xFUlj5gYeLeP7tpn3EEOuPPtFxmR98OZTZxr2/qFN9M=;
        b=v5oW1hS0vNTA/IvsAInF5CE2Hy4vKDqMKmea8nVjxFRWbYfO3h4AiYLKhVC373MBHg
         DAH2mYFyGUmNql7xmYkvdJGDuLR7h82J/dWhDdsT0zKnx40BPead8IOTD8fzrOkIB/pl
         mTqVh4PRDbU2SCNj73dxi/I6zt/GtpJ6EW+ANsOdkcPJM/D196+qxpc4gD19sUZ4Nj0f
         I86vyb9H6i0EhZUJAYYatM4Et6RjFNnWPCYkXMbSh5BngjCZ1wGWGN3hNn6y2mZloZTl
         hFqPQ88Ld5RqNuBdkY3BN8AMnjL/v2hhIYD9Ney620TSLtHAXhTOavg4DSL/yGFLPgZH
         dFKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436228; x=1798041028;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xFUlj5gYeLeP7tpn3EEOuPPtFxmR98OZTZxr2/qFN9M=;
        b=r4nDV1xX8bheT1+6vvHBblTnI3vXnS+LisLn75UDFq0aPvVGoFcltZtLdvFr1yIPQD
         xmHk+pwOL5yL9QHDLLH9kqP/6DccAyy12WaR/K9DWpPC6XV1nrNi/WZnUVLkhFmAZH8v
         qdTQGYhjfwwoKMdeJapoM0E9VfWauw4+qzuokkbhjd3Yf4sAuHt73atm12jVDwS1Clzq
         g+SdNSaQSTB48RT8ebl/U8/3m/PD7S6xmh953Vo+Qi2v/HVILhrT6mx7B2IEpaKk/q2F
         sgi+ddWDtlxPRf87l6XYd22FTUZw50YRNIKAtzSNL0tT3TsjEcRnFy5Xdl1p/6HcE0X3
         5ldg==
X-Gm-Message-State: AB4q+uFycK3HB87SrVfqE1FimrLUSQUZJRFQtjqc4h1rKw39+Eiyu9rj
	6IWqOd3n5DogVRo8Rfg99w+iPoV2hW4qO4UU1MwdDRj7aedA9kjssxrt
X-Gm-Gg: AZFdTZev5ZITIosFVgEkH+DpX81VEcO0+8iy/6VUWsRtpMP2YQBmLODm052yqZpTcIa
	uHxGDWQiJ3Vmc9TR4Ixo4Q1+7EWcYmtrgVMKMg4sNtLcYwocpN8bFGsoPox+XkPhhfvlYglacCE
	PtUPUtNrB3g4QObYnSEWO5QDptfltdpVgwdlqPuulzSM/G8mT4iSt9wZ7yI8PPsgywzlc+NjXx1
	xwHKaZIy2nThlpw3+eTTqSEuPDFkbTfAa4kW4CfP1PfD4QU9ee33iodGQbt5/8mBF+0FscOcj4C
	Of/IH91ICE9Q339J5+lkBn6RrKwAEvNG4BZit9nkzvhki/q0AgOs+bzN9Oi0FiTtnq4Ao/JeQ6b
	Gsxuo7/29PUKwdyDhLsM3wD/qPAgVjQXnlALeHctTKvW/SdC77+/sS7JXQjMvjUrSMRcxsZNIr8
	Pst/xynMzOsBWmnYgEWCOyN2DMrEHGVGF9hIa2foCxFS/l7RNFEhNWqF5NjymKe1S4VUwa9OX3z
	ON6Vxx61TYBSxpfqZLEwDw1s1P0St8O0RCKYQUV0WY4BWkh3AzoWXww2oDXUwrk64l9NohORg+6
	u3tqGyZ85D1YAgHcQUFr6reQj7K3Fwk6WTJnZ9+sDLOyjkWOqc3nTGeydFeURAZO1YCxtUIvvFw
	krgIQ4q21bDsG7L0SdN3sIsYUnSgxZs6pRD5q+42nLWNBp9WmhowUwZHMQiIdNaGCgwRHv0aocK
	EKLe/Bagaa/VI5e8ZvUO+7zjlj2v2xSj/ZJjSKVnqfvD/ksdlPObacoGhzsvpKh87LX1MzNKAbH
	DFVVzKTEusIN1JTrS5cCgddNjjcoVSQpRcsuvjKxyuFuvdXnj9mFxXD
X-Received: by 2002:a05:6a20:a10b:b0:425:b82d:8138 with SMTP id adf61e73a8af0-4282af6d52bmr3214111637.0.1797436227801;
        Wed, 16 Dec 2026 07:50:27 -0800 (PST)
Received: from end (ec2-13-237-147-153.ap-southeast-2.compute.amazonaws.com. [13.237.147.153])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae66ee7sm3318918a12.5.2026.12.16.07.50.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 07:50:27 -0800 (PST)
From: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org
Subject: [PATCH 3/3] scsi: target: xcopy: Honour write protection of the destination LUN
Date: Thu, 17 Dec 2026 02:50:09 +1100
Message-ID: <20261216155009.93582-3-sujaltuladhar1231@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216155009.93582-1-sujaltuladhar1231@gmail.com>
References: <20261216155009.93582-1-sujaltuladhar1231@gmail.com>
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

Since commit 2896c93811e3 ("scsi: target: Fix XCOPY NAA identifier
lookup") EXTENDED COPY only looks up the second device among the LUNs
mapped to the I_T nexus that sent the command. It does not look at
whether that mapping is read-only.

When the command is received on the source LUN, the destination is
found by target_xcopy_locate_se_dev_e4() and written with WRITE(16)
pass-through commands. These are issued on the internal XCOPY session,
so transport_lookup_cmd_lun() never checks them against the
initiator's mapping. An initiator that has one LUN mapped read-write
and another mapped read-only (write_protect=1) can therefore copy
blocks from the first onto the second. A plain WRITE(16) to the second
LUN fails with DATA PROTECT / WRITE PROTECTED.

When the command is received on the destination LUN, the parameter
list is normally a data-out buffer and transport_lookup_cmd_lun()
already fails the command for a read-only LUN. That check only looks at
the data direction, though. Over iSCSI an initiator can send EXTENDED
COPY with the READ bit instead of WRITE and the parameter list as
immediate data. The command then passes the check, and the XCOPY
worker parses the immediate data and copies onto the read-only LUN
itself.

Fail the command with WRITE PROTECTED when the destination is only
mapped read-only to the initiator, and fail EXTENDED COPY that does not
come with a data-out buffer.

The problem was found with Claude, an AI coding assistant, while
testing EXTENDED COPY between LUNs with different access rights. It
also helped write the fix and this changelog.

Fixes: 2896c93811e3 ("scsi: target: Fix XCOPY NAA identifier lookup")
Cc: stable@vger.kernel.org
Signed-off-by: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
---
Tested on v7.4-rc7 with fileio and iblock backstores. EXTENDED COPY
onto a LUN mapped with write_protect=1 now fails with WRITE PROTECTED
and the data is unchanged. Copies between read-write LUNs still work.
I can send the reproducer off-list.

 drivers/target/target_core_xcopy.c | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/drivers/target/target_core_xcopy.c b/drivers/target/target_core_xcopy.c
index 62d42944c..f248cda0c 100644
--- a/drivers/target/target_core_xcopy.c
+++ b/drivers/target/target_core_xcopy.c
@@ -68,6 +68,7 @@ static int target_xcopy_locate_se_dev_e4_iter(struct se_device *se_dev,
 
 static int target_xcopy_locate_se_dev_e4(struct se_session *sess,
 					const unsigned char *dev_wwn,
+					bool write,
 					struct se_device **_found_dev,
 					struct percpu_ref **_found_lun_ref)
 {
@@ -75,6 +76,7 @@ static int target_xcopy_locate_se_dev_e4(struct se_session *sess,
 	struct se_node_acl *nacl;
 	struct se_lun *this_lun = NULL;
 	struct se_device *found_dev = NULL;
+	bool write_protected = false;
 
 	/* cmd with NULL sess indicates no associated $FABRIC_MOD */
 	if (!sess)
@@ -94,12 +96,16 @@ static int target_xcopy_locate_se_dev_e4(struct se_session *sess,
 
 		rc = target_xcopy_locate_se_dev_e4_iter(this_dev, dev_wwn);
 		if (rc) {
-			if (percpu_ref_tryget_live(&this_lun->lun_ref))
+			if (write && deve->lun_access_ro)
+				write_protected = true;
+			else if (percpu_ref_tryget_live(&this_lun->lun_ref))
 				found_dev = this_dev;
 			break;
 		}
 	}
 	rcu_read_unlock();
+	if (write_protected)
+		return -EROFS;
 	if (found_dev == NULL)
 		goto err_out;
 
@@ -258,13 +264,13 @@ static int target_xcopy_parse_target_descriptors(struct se_cmd *se_cmd,
 	switch (xop->op_origin) {
 	case XCOL_SOURCE_RECV_OP:
 		rc = target_xcopy_locate_se_dev_e4(se_cmd->se_sess,
-						xop->dst_tid_wwn,
+						xop->dst_tid_wwn, true,
 						&xop->dst_dev,
 						&xop->remote_lun_ref);
 		break;
 	case XCOL_DEST_RECV_OP:
 		rc = target_xcopy_locate_se_dev_e4(se_cmd->se_sess,
-						xop->src_tid_wwn,
+						xop->src_tid_wwn, false,
 						&xop->src_dev,
 						&xop->remote_lun_ref);
 		break;
@@ -280,6 +286,10 @@ static int target_xcopy_parse_target_descriptors(struct se_cmd *se_cmd,
 	 * 0x0d/0x02 - COPY_TARGET_DEVICE_NOT_REACHABLE to request the
 	 * initiator to fall back to normal copy method.
 	 */
+	if (rc == -EROFS) {
+		*sense_ret = TCM_WRITE_PROTECTED;
+		goto out;
+	}
 	if (rc < 0) {
 		*sense_ret = TCM_COPY_TARGET_DEVICE_NOT_REACHABLE;
 		goto out;
@@ -897,6 +907,12 @@ sense_reason_t target_do_xcopy(struct se_cmd *se_cmd)
 				se_cmd->data_length, XCOPY_HDR_LEN);
 		return TCM_PARAMETER_LIST_LENGTH_ERROR;
 	}
+	/*
+	 * Without a data-out buffer the write protection check in
+	 * transport_lookup_cmd_lun() did not apply to this command.
+	 */
+	if (se_cmd->data_direction != DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
 
 	xop = kzalloc_obj(struct xcopy_op);
 	if (!xop)
-- 
2.47.3

