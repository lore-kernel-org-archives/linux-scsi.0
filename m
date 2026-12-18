Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595428;
	b=OWrKPZyABD4o0P+G2k6lYtnc+jtfYAqnBnoY2eBLTom/qJC4H7mfSpefHLBeRZZpsNJX
	 FhHh6gokvs3O57/q2LSyOCul0FsW3VZxRR8DoS7Mxv8UfdbvW9I7bXLIkVxDNxWVWNRwd
	 uDStPgMQhKVBJnPRICUkBPjPhkULQqk/FzwuUc/xwhzaM2oSwmEDC7tT0X7KTsXW/WFs6
	 0x6vuzo0WcyIRGEa6AJMFTCas6TLDFoebsDVVx2Dj3jjYP+0jYhKlbzvxSjOkO/ThJFVn
	 5u7Q7ruaTy0a6N7HPix+vvA3FFQzdvvldspOaMkj8ESeBcbLxWKV16BJqUUkGtIoxVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ewuaGAWtPg/mEpwdYlf8xazZCZ03yvU7t+MQhQc44CU=;
	b=v8tN/u2b8k8b/07AIN+jfsuU1+OVtr5wx/bF/bBBsVGWR/4bC9SAVonKp1YLWKY9fiBV
	 Ys9m86hL/+W3WmvnCzxYspBExItWA30OjvNswW6IgIB44JZ+b91M3k3JslVTfYh5R+eoO
	 qETbPuePfYUZw0sjYs2t14IySERrWGni9IveMlEZiufD31vAl+tQyc/mdvVq/rlDfhJvz
	 RpCjPQWB5wGHKcZtfvvCnMGpkZFafdVmCllIyeIhiVCnw4jZJEao6ioYqM/asvzTSrRJd
	 w1Jadix3cAPZyuT+QDO4uBPzcV5G/rxzoWWVU1gEGuoQJvIeuMnmQwkjMtwyYwqgdJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ow1cRRuN;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C81D7606A32D
	for <linux-scsi@vger.kernel.org>; Fri, 18 Dec 2026 12:03:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C81D7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ow1cRRuN
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e44359a6c7so835318b3a.0
        for <linux-scsi@vger.kernel.org>; Fri, 18 Dec 2026 04:03:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797595427; x=1798200227; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ewuaGAWtPg/mEpwdYlf8xazZCZ03yvU7t+MQhQc44CU=;
        b=ow1cRRuNIJ4NCYvKbZ8XgxdB/nTuedw2ZebHTDy202nniWiTW9t38WrqNeh/EiJ/rH
         AjsFDIFcpFD28Fcvq2wSYqQkBMX8RnfmvCMZ9fxEzwAtqpsEQTWLEXDYluoVVk0AELIt
         2EZA4zSkcRk8XBbdhvyqEC/9TP4uKyLspV9UNGHu0wTXV++T/aZljzQY1FkdzKLNhxGM
         nZwdOsxNIhGZtTSZHj9KQ+elC2uqPMUB7lFsEKI/X5AqoqQW+UWzL3RzBhcJL7SD/Jxv
         mkz37r9P9h1PRQUJsB2OBCTi4ithTBWBIJ5PxouAtXogM6CaDOXTNtxh90i8k3KJKdUZ
         kZ4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595427; x=1798200227;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ewuaGAWtPg/mEpwdYlf8xazZCZ03yvU7t+MQhQc44CU=;
        b=uKlchldrYlhwTiFJuVIUl2EPIALr7WJ1tVeC/UvJUZjlMMOUuRGwdcPRLybch5zkYL
         zW1xVHguwIXj1m5wJlaAkIeKlZN8QtdLQxJwtqGUOskYY58FOVUIOBJ8c3E6YGJWgHdt
         bBqw/7n+Js+IQep9FyEFmezsf6p3t8HU2DLYEQ4ajmdlVGtJUiyc1pnnSn0GOMxEqROx
         Teti4vm4p7hFAvrs/5ApJi/8DqkwrJhFppfd9uZEKRymy/LBKYUR5iUbr/YjcSTAre+L
         toTaiDNVCfEnVFGgGubznCyWilqzBkwPFVr3VT982f2M7z14Sj3ppCwHb4/ct4i6rluV
         W/8Q==
X-Gm-Message-State: AB4q+uH/O7D4Y6FAki7SDie7tNQmalEoywUlJzhUmSjaBOZCX9WlFp6c
	s1U8ATcnxZg/sNbi2kASuNxYJ1JYNgOM/+BY9pt5hTXkyZIumC/aZDbsIBAO8XnI
X-Gm-Gg: AZFdTZdcIkcEn/REfHgBGpWdtJjcB9YICYoi8HzYqOVJejgYMSwRUQbtwWMajOpCQ/q
	OFvkkW5sepdrRE3DsLlz006PbWeBTNe5OJqIt/XdNax80hT0C4qJFkfoW2cA0eQx4kUKBkWbXCN
	Bf2ehiSyHDUYYVcVWSJJq4GWaT+BijO7RHtkVBMNoA/Ur4UCMO4KXu5WTn06P7pFUAONGU+Xeht
	fKX3MurY+S7l2PD/YCVBmgJDHkRZO0p3HgFCR976JFqvv3OpyigNOIyFajF4dOimNUdCSceqG/M
	Sq/FEXtIX7hiwXek2BCNND4vpXEsG19ImjhNgaRCcgFV0qJQMt7rB7df7Xm6PxTAfmCOZRQ19VD
	YFtADJJsEOZzJLrd16m7phpYHNB79viUhtxa8dGD/9UfnuOMRSU/VTOai9EELxmMVtPIU4q94Jl
	BfCXlStEDRRcSNw+Jbd8hFDnfFJD828CrGy4KoGGMDW8paWwsFv57M0flHbAbAk1LrARjJ+kiSE
	MuOcZKD8+I8VTWA7IlIqbG7auMVZbuCBnvya4npUZnaJ9kiDnX732H+ZlCkMqsPlxsRte/AnIRd
	+vN+mANpAkruY6eoxiyJsZjkO7BBbt6G7689jgsstNZhmLyOTaHyclx8J8U5xttHmWXXgl/hmmD
	VO8FYi4s+T0Q5KCcTy1eb+ot1CIuzHCmstydve10zkkoeXVBDg0dVI+rWHNAQFV3xEOaQR5e8DK
	7RL6rsxvBy878oByFTvNuib4FkbbN8M+B73Fl54R3SLiZz2/gGc7loPwreCr3TeIsl
X-Received: by 2002:a17:90b:3c4d:b0:3b9:5cdf:685c with SMTP id 98e67ed59e1d1-3b970216292mr3895104a91.66.1797595426891;
        Fri, 18 Dec 2026 04:03:46 -0800 (PST)
Received: from end ([113.199.229.162])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f235d4015csm1376791b3a.36.2026.12.18.04.03.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 04:03:46 -0800 (PST)
From: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org
Subject: [PATCH v3 3/3] scsi: target: xcopy: Honour write protection of the destination LUN
Date: Fri, 18 Dec 2026 23:03:34 +1100
Message-ID: <20261218120334.45074-3-sujaltuladhar1231@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218120334.45074-1-sujaltuladhar1231@gmail.com>
References: <20261218120334.45074-1-sujaltuladhar1231@gmail.com>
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
immediate data. xen-scsiback lets the guest choose any direction,
including DMA_NONE, and passes the guest's pages as the buffer, even
when the CDB gives a parameter list length of 0. Either way the command
passes the check, and the XCOPY worker parses the buffer and copies
onto the read-only LUN itself.

Fail the command with WRITE PROTECTED when the initiator has the
destination mapped only read-only. Keep looking after a read-only
mapping, since the same device can also be mapped read-write through
another LUN. Also fail EXTENDED COPY when the CDB gives a parameter
list length or the command has a buffer, and that buffer is not a
data-out buffer. Do that in spc_parse_cdb(), so the command fails
before it is executed and iSCSI drops any immediate data that came
with it.

The problem was found with Claude, an AI coding assistant, while
testing EXTENDED COPY between LUNs with different access rights. It
also helped write the fix and this changelog.

Fixes: 2896c93811e3 ("scsi: target: Fix XCOPY NAA identifier lookup")
Cc: stable@vger.kernel.org
Signed-off-by: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
---
v3: Also check cmd->data_length, not only the length in the CDB. With
xen-scsiback a guest can pass the parameter list in a DMA_NONE or
DMA_BIDIRECTIONAL buffer with a length of 0 in the CDB, and v2 still
executed that (Sashiko review of v2). Only stop at a matching mapping
whose LUN reference could be taken, so a LUN that is being removed does
not end the search. Clearing deve->lun_access_ro before the RCU grace
period in core_disable_device_list_for_node() affects
transport_lookup_cmd_lun() in the same way and is not changed here. A
separate patch, "scsi: target: core: Reject a data buffer with no data
direction", fails such commands in the core for every CDB.

v2: Check the data direction in spc_parse_cdb() instead of
target_do_xcopy(). With v1 an iSCSI EXTENDED COPY with the READ bit and
immediate data still reached target_do_xcopy() and was executed again
once the data arrived (Sashiko review of v1). The pending "scsi: target:
iscsi: reject ImmediateData on non-WRITE" patch deals with that second
execution in general. Also keep looking after a read-only mapping, so
that a device also mapped read-write through another LUN is found. The
plain read of deve->lun_access_ro matches transport_lookup_cmd_lun().

Tested on v7.4-rc7 with fileio and iblock backstores. EXTENDED COPY
onto a device mapped only with write_protect=1 fails with WRITE
PROTECTED and the data is unchanged. A device mapped read-only through
one LUN and read-write through another is copied to, in either mapping
order. EXTENDED COPY with the READ bit and immediate data fails with
INVALID FIELD IN COMMAND IU and is not executed. Copies between
read-write LUNs and a zero-length parameter list still work.

I don't have a Xen setup. With iscsi-target changed to pass a command
with neither the read nor the write bit on as DMA_NONE (test-only
change), EXTENDED COPY with a parameter list length of 0 and a non-zero
expected length now fails with INVALID FIELD IN COMMAND IU instead of
being executed. I can send the reproducers off-list.

v2: https://lore.kernel.org/r/20261217013904.30066-3-sujaltuladhar1231@gmail.com
v1: https://lore.kernel.org/r/20261216155009.93582-3-sujaltuladhar1231@gmail.com

 drivers/target/target_core_spc.c   |  9 +++++++++
 drivers/target/target_core_xcopy.c | 25 ++++++++++++++++++++-----
 2 files changed, 29 insertions(+), 5 deletions(-)

diff --git a/drivers/target/target_core_spc.c b/drivers/target/target_core_spc.c
index 904e9a6b0a1e..65eec579b62e 100644
--- a/drivers/target/target_core_spc.c
+++ b/drivers/target/target_core_spc.c
@@ -2513,6 +2513,15 @@ spc_parse_cdb(struct se_cmd *cmd, unsigned int *size)
 		break;
 	case EXTENDED_COPY:
 		*size = get_unaligned_be32(&cdb[10]);
+		/*
+		 * The parameter list must come in a data-out buffer, otherwise
+		 * the write protection check in transport_lookup_cmd_lun() did
+		 * not apply to the command. The XCOPY worker parses
+		 * cmd->data_length bytes, so check that as well as the CDB.
+		 */
+		if ((*size || cmd->data_length) &&
+		    cmd->data_direction != DMA_TO_DEVICE)
+			return TCM_INVALID_FIELD_IN_COMMAND_IU;
 		cmd->execute_cmd = target_do_xcopy;
 		break;
 	case RECEIVE_COPY_RESULTS:
diff --git a/drivers/target/target_core_xcopy.c b/drivers/target/target_core_xcopy.c
index f5024672114d..e3f213b532ea 100644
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
@@ -94,14 +96,23 @@ static int target_xcopy_locate_se_dev_e4(struct se_session *sess,
 
 		rc = target_xcopy_locate_se_dev_e4_iter(this_dev, dev_wwn);
 		if (rc) {
-			if (percpu_ref_tryget_live(&this_lun->lun_ref))
+			/* It may also be mapped read-write through another LUN. */
+			if (write && deve->lun_access_ro) {
+				write_protected = true;
+				continue;
+			}
+			if (percpu_ref_tryget_live(&this_lun->lun_ref)) {
 				found_dev = this_dev;
-			break;
+				break;
+			}
 		}
 	}
 	rcu_read_unlock();
-	if (found_dev == NULL)
+	if (!found_dev) {
+		if (write_protected)
+			return -EROFS;
 		goto err_out;
+	}
 
 	pr_debug("lun_ref held for se_dev: %p se_dev->se_dev_group: %p\n",
 		 found_dev, &found_dev->dev_group);
@@ -258,13 +269,13 @@ static int target_xcopy_parse_target_descriptors(struct se_cmd *se_cmd,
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
@@ -280,6 +291,10 @@ static int target_xcopy_parse_target_descriptors(struct se_cmd *se_cmd,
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
-- 
2.54.0 (Apple Git-157)

