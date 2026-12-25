Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798235802;
	b=Y17BK5iZxbTs/0WULymVBiJmp8AqayI8djNtJemkWwNGl+C9iRfzW1rw0RLwRixs3zw6
	 mM34y5d9IoSTMcz3GEdoiP8cnKdWg+f3PU7lhFl/ntg2/Gn6HrG+BpX0rU33VlKQfyU8e
	 rBTYv2nnmKsyNgtcvCqllFI96OpmEvuXqBQXu8xq7zT69fIvnsogYQ5aywbmFsh0QZ4Bs
	 X9Ai8iNm6iB9aV0fFPv3VycjuV22F8elyRKUCbhtvH2De/YAsxPJcpJiqAeHWIggX6V2Y
	 UanG9KmBlP5JJKvJRKdfhaNJLuRe9+UjmyhixEUqwadVZ5C/QE/5Lcr2w5FDWIKRthA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798235802;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/CDW5emPrZ7Iw4r6hlfbPDeEuqZQg/8E5q0BEzqDrcM=;
	b=p9ekdmqUcnDbFL7gDCmcjk5ir2PzmeoDxD0ADWXdYYhT03XRc6ZiyjriDjSFgoYwIEA1
	 apjXcFO8I+eIljCFdB0tElUq8udFSLFrZ5QXuK6ElR/lq1xLi6CLmTvFFkCJojET1bmI3
	 gJQ5zOcdxo10glf5TuV+D7OahCmRHyoySxPJ8IkecD3wCMavoO9TdjnUOSlrf8cSTVb44
	 qqN9xRcoDRvde2H0RpscREgyJ7t3qNskxaFTeNedpEslaXkRFXyKdWcT7LU5y2glDaPzk
	 gdD4feu7a1XV/shtH0KuMYibhDxLW6hxFiIA++G4tufj7UxasW3P+kcGQuSSIyi5raQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K0Nn27xN;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92D07606A321
	for <linux-scsi@vger.kernel.org>; Fri, 25 Dec 2026 21:56:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92D07606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K0Nn27xN
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3282db206d3so4581673eec.0
        for <linux-scsi@vger.kernel.org>; Fri, 25 Dec 2026 13:56:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798235801; x=1798840601; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/CDW5emPrZ7Iw4r6hlfbPDeEuqZQg/8E5q0BEzqDrcM=;
        b=K0Nn27xNlJqtYXp9Cq6YlTAM8nxVC5FT1s08xkiKIDaFRy+pFEjQQtZcMGx1ZEOYcR
         I0gWGP1wBmrsOwdA/OFQz2uUAUAwirbR2tc9IwDHP12Oh+7d4igGmoMBzi9vVpDuhDRV
         HBOdtiG54KtzbIwvw3gWs3dvz4WrcWeoLxAxNNEOJNlhfA8hpXcWcCQZH2DQmAK6HNTF
         ++L6QEm9aPZrYD59koQwZ3Nl0u/lL+Qc7RzDdCSJWGuJVsbGn+nP2cQ++fBUWH6MDAVB
         Xw7YTHXYch/NlNB4M86grYN19K5TceXHHJLSk1H/DI2tdZ/rdaNksvoTuPPm8vSO3dYa
         aUaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798235801; x=1798840601;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/CDW5emPrZ7Iw4r6hlfbPDeEuqZQg/8E5q0BEzqDrcM=;
        b=tuUU2d2DA7hQw4NSWwgKRCL6O/anRCq4Gnrq/Ey8HeKBhSeWvO8djlBO23V4dDBuHI
         gOQoWL4eIB7cIuUK/rfbfNJ+FrFnWV6TRKJWRUmr3xvC7bgGo+EhmBeWMIqW1t73w2AS
         ssj4vzbb5738bceo1kXHLZAJ1Qe1jxybLkJAb3MzlNwvn6Gh2K6tVLfLpIo5EqnDRfUZ
         atl7XW/dDgasIwV5MPoH8QNNiHBY90Q1AOzm3POz6e+US/RL83X/sbZhd/R+uxYo5JKe
         jtyDC5DEnimO76RsECwHAq+HHRXpCPH34rYIx1lH083sjqKRo94/eCu2Ps2gJvdA2Tko
         Q7UA==
X-Forwarded-Encrypted: i=1; AL+hErEriAGkNZLn9KfmGf0WkXF08Y5fC00anl+R57V5RQZuUwbVRkhBA3/0+Jfy4hVqQJ/zJzhOOHsNDtwU@vger.kernel.org
X-Gm-Message-State: AB4q+uGwrGtTKkWKkootV97ZL4XmPpmBwMSddg30i5++jV6up19oNW/u
	v505QhRDvii3LG7VLS4rRGKrqREhToV/wBnxpFGbmoWZyMyFr60yzxZd
X-Gm-Gg: AZFdTZcmRI/zoNH0+DcE3BfejSAl68RHktLQX+hiOhbQJipbevqdkwiieJFl6Se84Pf
	8o6O+k8DJxWiInFRt905hNvwYLZkmMBLp7jFvY9tOvNdZsC3D3y9cKA3eQJASYz/yHkFln3zgYa
	NN4MWVWodLvpui7x3l4lRN5ULTqCv/3rWGeE7RwTYZixZAQaD7m7kdKwdpQ+T861lUtIgT68Sn/
	4WVVm5aW74mB6Mwx9VikCMTti+10e000QvMkOBTOGhxDgpThXiljJjz9qZKxt5aWNk1wmkW6Nwz
	U4pdRCpzY6NX6Jy98OV8NIkXS5w5Y9NvUvcQPXIbcXtcJAh9CipNB93dxgCHWArTNBulUVzZgK3
	L4VpmiCp2nbWFRiX/06miYABFdbqj7FZJubyrjMG3sU3cuf7C7W6OLSqM/UvP/Brwj9jZZG6uHs
	TeoKdwpqira0VUW0Prwt/FP7uxmFCFPVWtK+3l2GjAacRQ0DD+WQ0Gr0+R7T6ZvAcIa4itSedWS
	CZnihoxAuBN6BLIrhDsigWNr6wHLHx7U31gmMcp1075E5YxygAK48anrmi0y+IWjTHkZS3X9brs
	NWhPHKq1tITPfAySWiWNNRMLIuC+YGkUKK4ZIlpGi0xDyXYpE2WLv4IyFj4ys1VxiiAGZgN/8o7
	j48YLCaqOFUHaOR/Qn3326Rghlf5EigN3a2NyQg==
X-Received: by 2002:a05:693c:2281:b0:38a:c470:1ed7 with SMTP id 5a478bee46e88-38b181eb94bmr19179229eec.1.1798235800612;
        Fri, 25 Dec 2026 13:56:40 -0800 (PST)
Received: from nb-x1-03 ([181.94.226.15])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm70265465c88.11.2026.12.25.13.56.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:56:40 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v3 1/4] scsi: target: core: Only let reads pass a Write Exclusive reservation
Date: Fri, 25 Dec 2026 18:55:36 -0300
Message-ID: <348883b7-8133-4b5d-80f3-dd1bcf97c1f6@gmail.com>
In-Reply-To: <fef5fe27-c0d0-4588-afc4-fea4e30a6811@gmail.com>
References: <5813530f-317e-4164-b85d-9e03d36290b3@gmail.com> <fef5fe27-c0d0-4588-afc4-fea4e30a6811@gmail.com>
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

Reproduced on an iSCSI fileio LUN with emulate_tpws=1: initiator A writes
a pattern and takes a Write Exclusive reservation; initiator B, not
registered, sends WRITE SAME(16) or WRITE SAME(10) with UNMAP=1 over that
range and no data-out buffer (expected data transfer length 0, so
DMA_NONE). Both complete with GOOD, A reads the range back as zeros and
the backing file no longer has those blocks allocated.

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

