Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983184;
	b=F2Rw/MzTRk7vvb8TOJVd+Vm6d58CBDtXKGM/qP0I91pE0PjTJB+h0CYSbx49X4mPY4NG
	 zAonIoX9G0+ZWmozfjBHwO55a/2RWZdyDO9dAP5quZMtkVx2/r5dxnvLO0BnUJtrKMpGb
	 tUqThJiZBonrRHLY51pRVJgwObiZKKf2p+OpuUwuMWw6h6965ov6uv+2MIUsjderN+sYG
	 vFwmCrkpDl37p3KFul8FfZsnHCDQ0DbyRBkUHeuxRFFbPXRzWZCPMlsL051pSurdl3eSg
	 2DKN7pRUcjGNrw9OBqgM8lT7vZfGMsnLZUGKQzWGFankDGdxPM1R9BGGtZi3t5LVQ6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=5iONRoE8ylZqYDUrdFQ8NKM0VaVlIPbEy0JRcPXWiKs=;
	b=Tp/nb6PH3uzi8yUtaSaYipqKwvjb0GWSeiG20gK5AkdYsuartSIuu3OEgvVXX19KwUMs
	 44t53WO1h5jtQURgb1raEM0XQ9g/TSCnnkcuUXqMdpnSTsP21NaO4jpB/Ug8mdmJmFlm2
	 E6FOSqMR7/dkPpnXZMLqjihNR74AEnmA9wxuu11j1+wPbHp7Nps7vlInDgGB1IMi078Yo
	 Bgd+0E9n4Wxy89YDElSGyCJZ+r9KeGPfOAOheW+EdakrwA9ZqmIs3L6ZkvjAn84y+mupM
	 pbOZWbmyrwRj73jsABaYTa0xwBrhwCGSOe9UbuaTXmwGa+uqYfJuKsK/aMbd0HI/aYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yc2LkJyS;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5A00606A336
	for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 23:46:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5A00606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yc2LkJyS
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38aa42d64daso2206894eec.0
        for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 15:46:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797983183; x=1798587983; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5iONRoE8ylZqYDUrdFQ8NKM0VaVlIPbEy0JRcPXWiKs=;
        b=yc2LkJyScT7hlbuWue7APtX9Wf9FLtU5eoFWKy+Amkumm9dI+V2rJcwC3o5+8m8Ewl
         27lflnLvf4siB6EkyGlbhIHUH87k8wZCLaRWKMdTM1zXACTIZG6Nk9HcxpkT4zId1TSx
         7GUjkwAeU/X5xGnZqnHM4ySsfSOBpMO7YjThEO/p/Ah6wHPyOdj5ZYnlJMit1IeiDdMI
         ITzBicE99coQIodLnbWgNrlKrhg1k0oK8nZgAfFlsthW/86nUnRG89is3SrS4mwbNDht
         PxAtyWFDgRwzhLz3QjV9YtJ3WPfoApudhaLpucAUnvI/BQHvdzXNoUko/AzKC56HCmIy
         QjEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797983183; x=1798587983;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5iONRoE8ylZqYDUrdFQ8NKM0VaVlIPbEy0JRcPXWiKs=;
        b=LXg714KVy4aZrVvtDMegmBdczOrmD9t1XkifMVLdbu8WujPCw1x5IPki04SJzAslTq
         6eoCcVDTjsKUpc2LsTaUlfltnfh4ToLR5HkFlb8dypG/5XXSTPgxTI2U5FIy5xOXrysf
         Q74kRSYck2fdv/lugLFl25bqLF1jhuG3GyurLIIvOlLLwDgAfRsy8N+kycTLpvFrp1rU
         mT9Bb+L8sLDOtXz6+aglxKBhErAceQCNnG9t+N6oyRiR+PHX0Hyz2ArjRxokFf92gDw1
         smVR5O99omWt60Rt7l2hWrlYSR/VMmr2RnhBG54tl7owQX8GCKGiidyM0iEIFqnurIRf
         HX5Q==
X-Forwarded-Encrypted: i=1; AL+hErES4xXQUofVU0lRlQIDOKVb9qWzBHLT6xE30CykuzHVTcviiNKuLMPYsfqlDj3yHoY+9O8BgyU/Oe/Q@vger.kernel.org
X-Gm-Message-State: AB4q+uHKRAzw65wKUX523sfIDT6g3bx85cmzuuiJMqOA9JgGlvzzzy4k
	/P/yl6yangSkML59wnhOll7eKhpoAirM8wnJ7vO/dBviUJYtKdlpINrb
X-Gm-Gg: AZFdTZep4QPIRvW9woNbRpAD3eAi8mxMzDfAzt5ehTUAS0m/IudsB9soaJZkHiCeWS9
	EPaqf5Kg14jar+pxAljNd4g1bE2B2ldxyWm2N35wHI2dXBMxq7kCh3FBV2I1LHt1xrE2zket2gH
	aUSPfTpijuEoU7QGvVWsRE1umkyfe3gn6yZ8r3kMQGzIRw1kc8uYRCKRoXroRinW4Ow6iiLojJ2
	5PKXZLbE44eqpljAC607CUoOXCrNaY/8hMF/Npn7LQqhPZ4d/u0u7s3NWgHX5yTuKHnhMTQRLmr
	qDKqqO6+sVuyacrI+XmMV6Odaj8hj1gK07nR3RQaxF7PIFaCRgIqMYISbLKeVczxz6YmsR7GgD9
	l860QENvScsl2EfkHlYG+Lo2eZOnWgTCR8/HrqkX2WPijnG/spBLRs4Av8IKdXvy3c9hO4waGPu
	Jhs5oHz4ig2NPPuuSUg800+PRne6cVRtpOEJIH1ZTA2sLeOV2bXdLycwfA9NwKuY8vuZpbvIEeO
	rqZ/7OWtCnkkJPEybpQp0kjg8UXrqDDTJ4+VRcMAWuJq6S1osVk1jqkVb3DY/XQy0ccw1w/8EEp
	xDsqxSjTTgJXqoLrtR1Ht54JthBCI8rHbKeBbykCoDqajpfPa6zBjJ9ZsvGFDQMlFPUvZ0iw9Yf
	6ugyAY/Qoh/cbRdy9KA==
X-Received: by 2002:a05:7301:3e1b:b0:386:b429:fe0 with SMTP id 5a478bee46e88-38b18358707mr4753207eec.16.1797983182562;
        Tue, 22 Dec 2026 15:46:22 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm35337324c88.15.2026.12.22.15.46.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:46:22 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v2 1/4] scsi: target: core: Only let reads pass a Write Exclusive reservation
Date: Tue, 22 Dec 2026 20:44:21 -0300
Message-ID: <72d1a948-bd56-4c8a-b727-7f1b618c2c33@gmail.com>
In-Reply-To: <5813530f-317e-4164-b85d-9e03d36290b3@gmail.com>
References: <3b6ef252-c1c7-4f71-8c40-0acdf84a8c7b@gmail.com> <5813530f-317e-4164-b85d-9e03d36290b3@gmail.com>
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

No-data commands that the switch does not list (VERIFY, START STOP UNIT,
SYNCHRONIZE CACHE, ...) now get RESERVATION CONFLICT from unregistered
non-holders, as they already do from registered ones; a later patch
allows the ones that do not change the medium.

Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_pr.c | 62 ++++++++-------------------------
 1 file changed, 14 insertions(+), 48 deletions(-)

diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index 7b0a328766..479d075d42 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -530,42 +530,7 @@ static int core_scsi3_pr_seq_non_holder(struct se_cmd *cmd, u32 pr_reg_type,
 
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
@@ -578,18 +543,19 @@ static int core_scsi3_pr_seq_non_holder(struct se_cmd *cmd, u32 pr_reg_type,
 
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
+	 * can still change the medium.
+	 */
+	if (we && other_cdb && cmd->data_direction == DMA_FROM_DEVICE) {
+		pr_debug("Allowing READ CDB: 0x%02x for %s reservation\n",
+			 cdb[0], core_scsi3_pr_dump_type(pr_reg_type));
+
+		return 0;
 	}
 	pr_debug("%s Conflict for %sregistered nexus %s CDB: 0x%2x"
 		" for %s reservation\n", transport_dump_cmd_direction(cmd),
-- 
2.55.0

