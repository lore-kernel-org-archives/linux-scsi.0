Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798245591;
	b=oAlF1CiOBxsliOLnsjsO7rVfWiXZB7+jJjR/wkB74PCWvjzY0AZLJo/iBBhb72eAXg/b
	 YF6ZQgHWrmaSBFJNE0gt62Cu2Q8Gxv35siup7TU/2YS3SWzz7RgO8iqLS6+R+T6KlGazr
	 aRVJZu3YEWyxb0ob5qqFuYaJ0LBZeZ2qpLd1B1RXCQ6f0sFWqiVnJdhhC0IsbYDUbPvm0
	 MIK8LjAKsPa3EHGgycYTvs0BsKEpJ6StpB/HxwNvIuojXku20aC+nk1ZIOfKqGiYww5bg
	 suzm3sso3VST5I5tmi7kBN1DMupdiWjikzMXxY6iYo5fNemTwCmI9yOetPnWZ8ktaQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798245591;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=nKP0h4gNIutPftbw2kvhsD5iVGzeGqk/lfYTypyEEqg=;
	b=ffLv9/Ak61c119hFEBsK/lpwz8Bvb1rsHi5fF5RZVZHxFqqw7VPXXCZyZ3DkMI0ax+nI
	 4vtLUaZKQKc6rk/dKSefDnkOa5SCPPe7sb2+3hWCepqxORtH+6QYkSkyXIu1wLeLOcZ7I
	 2FzTDvV3KcNa1lx0+9CFW5Y8Ywz8OWzaVT8WfOzPSHSzMk+DpWbL0rGxkJA3b7JhYGZfp
	 sG3iflwPYnPnoe3iPxAWsQJlXQh7jcF+jxaOzPbT469EmDIW4UAkwSVH3+a0Kq0j/pNkM
	 eXgl2J9qJljp1fMc2/5B4vRBJX5TxHrOEpeDpkEZPx4Ciw3F/o0pPYKlY0KuLKpA4Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xR8wKB7f;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38C27606A683
	for <linux-scsi@vger.kernel.org>; Sat, 26 Dec 2026 00:39:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38C27606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xR8wKB7f
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3282db206d3so4708447eec.0
        for <linux-scsi@vger.kernel.org>; Fri, 25 Dec 2026 16:39:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798245589; x=1798850389; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nKP0h4gNIutPftbw2kvhsD5iVGzeGqk/lfYTypyEEqg=;
        b=xR8wKB7fvjk7NnY6HWAMkPAcewhkIgce+/EH18oBIsM4qZvRuiShTU38g/YvwSpf4L
         uzyeC6TUL/UTAz3geb0eMVL0W2YkglYlz/hxtM00OEQgUPWNhk050VGkz/8nDfAcJLo1
         1eZPFarJsxuUv4w7Qpt4QD6QDdsBJHnseCHQrepVVNbpirdgDhPIoFVY3NcHPpsRttHj
         Z+Q5AhV6Fc5ozbdg+M4lKCHJHhl4+QI51Q0SLoIWTaC7zL5JIcWDtBnyOLzpyiKJoS9c
         UMmZfeC3+MJLYk32XMMycskSdtCUIUhTuRFrU3wfq1gadnon/UZCZkja4pWDYBru8IGN
         MiQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798245589; x=1798850389;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nKP0h4gNIutPftbw2kvhsD5iVGzeGqk/lfYTypyEEqg=;
        b=wQnRBREp+J6bAlN1u0d89EbgH/guA0AfJq1E3yEXtUeVAZQShhZo2IZ4podc1v4Qbk
         AG1iOJNi/LAxp4cH6uBK+JTlHH8i+HCx+0/DaR82c8UD0ElfZ0cm8Daxpwv4nyEpvbu9
         qBtEurbg9p5V63SNy2cV1oC/5+XJONqy4YvcXJlwHX/YjIc+gXZI5RFrP/Suy8s3wHIF
         umOPKdk/uHkYPguGd1GB6K7cSKlEp5Vap9k0AmjjuiOUxxs8/mXQlpB1I5hdz1zZtHTT
         JBhJyaUxdPCcpekK+OlFoycR4z0TUVHT9L1RThhN2tKnHd0nDVh35E3lJKTZsqlJQifs
         n5qw==
X-Forwarded-Encrypted: i=1; AL+hErELu3gerYMwQvYAOUEync8MKyTd72b+vqFUW3A4+x+rSKBGpPpxQNzL2FK3yqNMkxglBJv82r+mFU+3@vger.kernel.org
X-Gm-Message-State: AB4q+uFD2mS6ATIK2XbW+0sYjykInQilyDL31WkCQIvH1U2c5qjHz74K
	ObzThWzwPS72aMZntW9XXIy90MaVyIANP81zN4mVEFiNUoIf0EqqfQnN
X-Gm-Gg: AZFdTZexPWRojczHpTgbE7vl9yX28W3FeB5bROk9qwrM5s9MfaPFLgP7UMVtycWQXQd
	TtMA4EkFgdR7jkR2xK6GMyDbaL544j6vt4HK1qhVm8qZrE6QbdqDb5EBFrYSyVqOdhdIiIGB5o5
	/O2j0O6xVFDxsrfEjK8Zhgtt/kJXHDxCZen/CqAilJKM3DbFnQAZlqryLi3PwCe0EfRfko1RJHD
	SHpdYAGJQRAHL235W2N2xqfiC0l9wJO89FNQHTD6daTbvByf0N/+6VAdZQ3WKwZdTyTKkIuuIsf
	7uAuICUflSAkCGCwnVjkly3tzEvipTYeD/wNVJc7ldJ7rLoiB2yZVAnV+6+ZjQjppcVqC2S63sv
	TDZGU9MmoSrbL4xfTjXRRnuMONVR/EmWaur58Tm2/Yz5SEZ7WXu3HT0+qcBgZJKtpaqC3ph85Km
	Qg9U2G1+7vjCMzzNMi9jfIPkqw144BxJhliBtdm5DZAj/sfAZyQRttstAGJuDyZ4hQxr8Q4y3dN
	jsW0+5J9gG9AV0m3uzfa6njUdnFhCCSzfLAYrEPWXeSzKES/iGGujrxt1ST+8v+a52RohRtfPUO
	7GXR7K01JIWgNcKEc05+fBdSWA8EgxKP7H/AuMmRB2ZrxrzuTeiFaBh0obUmi/0U4mNbNjArvj3
	pMzDVg4Dyxbqujn/Jlg==
X-Received: by 2002:a05:7300:2383:b0:389:acac:40f1 with SMTP id 5a478bee46e88-38b27b00d42mr18932940eec.29.1798245589231;
        Fri, 25 Dec 2026 16:39:49 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm19178457eec.27.2026.12.25.16.39.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:39:48 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v4 1/4] scsi: target: core: Only let reads pass a Write Exclusive reservation
Date: Fri, 25 Dec 2026 21:38:18 -0300
Message-ID: <5dc6ff51-83fb-4259-aed0-9807418d24f8@gmail.com>
In-Reply-To: <7a36a63f-cdf0-4453-9243-0214b6a0b8fd@gmail.com>
References: <fef5fe27-c0d0-4588-afc4-fea4e30a6811@gmail.com> <7a36a63f-cdf0-4453-9243-0214b6a0b8fd@gmail.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

core_scsi3_pr_seq_non_holder() decides the commands that its switch does
not list by the data direction that the fabric driver reports. Under a
Write Exclusive reservation it lets a non-holder that is not registered
issue every such command that does not transfer data to the device. That
includes commands without a data transfer that change the medium, and
DMA_BIDIRECTIONAL ones, which the ramdisk and fileio backends execute as
writes. With TCMU, such commands (MOVE MEDIUM, ERASE, FORMAT UNIT, ...)
go to the userspace handler unchanged.

Reproduced on an iSCSI fileio LUN with emulate_tpws=1, without Sujal
Tuladhar's WRITE SAME patch that this series is based on: initiator A
writes a pattern and takes a Write Exclusive reservation; initiator B,
not registered, sends WRITE SAME(16) or WRITE SAME(10) with UNMAP=1 over
that range and no data-out buffer (expected data transfer length 0, so
DMA_NONE). Both complete with GOOD, A reads the range back as zeros and
the backing file no longer has those blocks allocated. Sujal's patch
rejects such a WRITE SAME while the SBC emulation parses the CDB.
Passthrough backends (TCMU) do not use that parser, so they still
receive it, like any other no-data command, from an unregistered
non-holder.

The fallback also runs for the commands that the switch has already
refused (ret = 1), such as PERSISTENT RESERVE OUT with RESERVE or
REGISTER AND MOVE, because only an explicit allow returns early. A
request of that kind without data-out from an unregistered non-holder
passes the check and fails later with a different error.

Use the direction only for the commands that the switch leaves to it,
and treat only DMA_FROM_DEVICE as a read, for registered and unregistered
non-holders alike. Registered non-holders already get only
DMA_FROM_DEVICE commands through this path, and the Registrants Only and
All Registrants types keep allowing everything from registrants.
A WRITE SAME or UNMAP sent with a data-in buffer still passes as a read
here; for the SBC emulation, Sujal's patch and the next patch in this
series reject those while the CDB is parsed.

A read for which the initiator expects no data has no data-in buffer:
iSCSI clears the R bit when the expected data transfer length is 0, so
such a READ(10) or READ CAPACITY(16) arrives as DMA_NONE. Unregistered
non-holders could send it so far. Keep accepting it, now from registered
non-holders too, for READ(6/10/12/16/32) and the SERVICE ACTION IN(16)
actions READ CAPACITY(16), GET LBA STATUS and REPORT REFERRALS, when no
data is transferred. The opcode alone is not enough: the ramdisk and
fileio backends execute a READ whose direction is not DMA_FROM_DEVICE as
a write, which here has nothing to write.

Other no-data commands that the switch does not list (VERIFY, START STOP
UNIT, SYNCHRONIZE CACHE, ...) now get RESERVATION CONFLICT from
unregistered non-holders, as they already do from registered ones; a
later patch allows the ones that do not change the medium.

Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_pr.c | 90 +++++++++++++++------------------
 1 file changed, 41 insertions(+), 49 deletions(-)

diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index 7b0a328766..0d8452a2f8 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -342,7 +342,7 @@ static int core_scsi3_pr_seq_non_holder(struct se_cmd *cmd, u32 pr_reg_type,
 	unsigned char *cdb = cmd->t_task_cdb;
 	struct se_session *se_sess = cmd->se_sess;
 	struct se_node_acl *nacl = se_sess->se_node_acl;
-	int other_cdb = 0;
+	int other_cdb = 0, read_cdb = 0;
 	int registered_nexus = 0, ret = 1; /* Conflict by default */
 	int all_reg = 0, reg_only = 0; /* ALL_REG, REG_ONLY */
 	int we = 0; /* Write Exclusive */
@@ -515,6 +515,27 @@ static int core_scsi3_pr_seq_non_holder(struct se_cmd *cmd, u32 pr_reg_type,
 	case PERSISTENT_RESERVE_IN:
 		ret = 0; /*/ Allowed CDBs */
 		break;
+	case SERVICE_ACTION_IN_16:
+		switch (cdb[1] & 0x1f) {
+		case SAI_READ_CAPACITY_16:
+		case SAI_GET_LBA_STATUS:
+		case SAI_REPORT_REFERRALS:
+			read_cdb = 1;
+			break;
+		}
+		other_cdb = 1;
+		break;
+	case READ_6:
+	case READ_10:
+	case READ_12:
+	case READ_16:
+		read_cdb = 1;
+		other_cdb = 1;
+		break;
+	case VARIABLE_LENGTH_CMD:
+		read_cdb = get_unaligned_be16(&cdb[8]) == READ_32;
+		other_cdb = 1;
+		break;
 	default:
 		other_cdb = 1;
 		break;
@@ -530,42 +551,7 @@ static int core_scsi3_pr_seq_non_holder(struct se_cmd *cmd, u32 pr_reg_type,
 
 		return ret;
 	}
-	/*
-	 * Check if write exclusive initiator ports *NOT* holding the
-	 * WRITE_EXCLUSIVE_* reservation.
-	 */
-	if (we && !registered_nexus) {
-		if (cmd->data_direction == DMA_TO_DEVICE) {
-			/*
-			 * Conflict for write exclusive
-			 */
-			pr_debug("%s Conflict for unregistered nexus"
-				" %s CDB: 0x%02x to %s reservation\n",
-				transport_dump_cmd_direction(cmd),
-				se_sess->se_node_acl->initiatorname, cdb[0],
-				core_scsi3_pr_dump_type(pr_reg_type));
-			return 1;
-		} else {
-			/*
-			 * Allow non WRITE CDBs for all Write Exclusive
-			 * PR TYPEs to pass for registered and
-			 * non-registered_nexuxes NOT holding the reservation.
-			 *
-			 * We only make noise for the unregisterd nexuses,
-			 * as we expect registered non-reservation holding
-			 * nexuses to issue CDBs.
-			 */
-
-			if (!registered_nexus) {
-				pr_debug("Allowing implicit CDB: 0x%02x"
-					" for %s reservation on unregistered"
-					" nexus\n", cdb[0],
-					core_scsi3_pr_dump_type(pr_reg_type));
-			}
-
-			return 0;
-		}
-	} else if ((reg_only) || (all_reg)) {
+	if ((reg_only) || (all_reg)) {
 		if (registered_nexus) {
 			/*
 			 * For PR_*_REG_ONLY and PR_*_ALL_REG reservations,
@@ -578,18 +564,24 @@ static int core_scsi3_pr_seq_non_holder(struct se_cmd *cmd, u32 pr_reg_type,
 
 			return 0;
 		}
-       } else if (we && registered_nexus) {
-               /*
-                * Reads are allowed for Write Exclusive locks
-                * from all registrants.
-                */
-               if (cmd->data_direction == DMA_FROM_DEVICE) {
-                       pr_debug("Allowing READ CDB: 0x%02x for %s"
-                               " reservation\n", cdb[0],
-                               core_scsi3_pr_dump_type(pr_reg_type));
-
-                       return 0;
-               }
+	}
+	/*
+	 * Write Exclusive non-holders may read.  Only the commands that the
+	 * switch above does not decide are judged by data direction, and
+	 * only DMA_FROM_DEVICE counts as a read: a command without a data
+	 * transfer, such as WRITE SAME with UNMAP=1, ERASE or MOVE MEDIUM,
+	 * can still change the medium.  A read for which the initiator
+	 * expects no data has no data-in buffer either (iSCSI then reports
+	 * DMA_NONE), so accept it by opcode when nothing is transferred.
+	 */
+	if (we && other_cdb &&
+	    (cmd->data_direction == DMA_FROM_DEVICE ||
+	     (read_cdb && cmd->data_direction == DMA_NONE &&
+	      !cmd->data_length))) {
+		pr_debug("Allowing READ CDB: 0x%02x for %s reservation\n",
+			 cdb[0], core_scsi3_pr_dump_type(pr_reg_type));
+
+		return 0;
 	}
 	pr_debug("%s Conflict for %sregistered nexus %s CDB: 0x%2x"
 		" for %s reservation\n", transport_dump_cmd_direction(cmd),
-- 
2.55.0

