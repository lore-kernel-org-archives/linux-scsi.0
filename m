Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795911475;
	b=RKpjIEnP3uhcU6pwQyJS/O9Z3NTpFtEyRJa88GcVbu+UHkYPRraLDAo8cdHSRsLPDhw2
	 tK2IxI4eLDXHrY7YTMN6MY38JEMPxSxgH6O7RBNM52/GuFuMPL4n1+t2NSM+hThKTxkD/
	 8tzQj+sT9JEewGs/Ol6NRLgir4ov1MgHZYcPKqWbdmBaJNJfo0mX2FgpN0qkM20Lc6Jdt
	 AObVNTaDxjFIYwHxWZDmH5eg3318bT/GiT0Pu+mGnd5WqJYK5MI7cl4Tx1B2/RuC1QqVL
	 WVE0nk4BzdB/4Ez5pI7MEvW/CBT7f5ieHDwOQ053q3MPwaGMhHcj/xse2Wimxptopow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795911475;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GoRcmJf4A5/2YRT4/zKBt3ZHmKSAhO5ZJ+RunWJN3eE=;
	b=MocQmGMYGycC5pCg7Gc4sr1s7SRynZBbc+YibQmVwYbjD5NeLTcWa5Hh5Jlgiw7BSGkB
	 dO/8gzgHnui6UeXp2W9E49JnXOu1irWe/Aq8ypCd4aI2ersj8l8EhiZnPo1UNAN3G3PBT
	 uY5Dm3E7pUH4ssXPW4i05zLKw7DMxeGDrdIsxfInYpGAsP3DRXsEVwncFufvccqx1DwZq
	 5WoE/xoQCuDrOO2b4ZvNV0tVDKFEeZOgpnXCkqowqlYSXSTqqvIlmAp+l026TDRvqYmLJ
	 80AO7YGsY9YafL864WXQZUNQ4RLng2lcRkEANsDT8urattW+z2tO5hCVJnsaXKmtGIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mTSmaDXU;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A2FB606A31C
	for <linux-scsi@vger.kernel.org>; Sun, 29 Nov 2026 00:17:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A2FB606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=mTSmaDXU
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94959217274so953710185a.0
        for <linux-scsi@vger.kernel.org>; Sat, 28 Nov 2026 16:17:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1795911474; x=1796516274; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GoRcmJf4A5/2YRT4/zKBt3ZHmKSAhO5ZJ+RunWJN3eE=;
        b=mTSmaDXUKiQaCfQvt4gG1h+y48+ebESxxrN1gWc1pfnCR7XSJeYYKYHIXBFYnQtx1/
         hMgPwF3Apj2pyZj/tNcriaxIgwImrAZxBQLbLyE3RQqnma5Cwr1CxkPdcet3JcaXrhex
         YW2WsbI2B+fPHM+ahd0YcxGlXCnlhdy4Gbt+kazEa0xPOFnEycEpMJPxIsmcE12Ctq4K
         tTdRLO+V2h6Y/WfpC7LLhNLUOTzxYDmV9xR2GT0dpL63IsV/yrToR1INJsSrt+OfV+30
         SWumJJ9Hg2raBTLactAhZr77QKUiidkgKyX8pvSTP86541ET/LzLoKMI5RooUvjq3WN3
         mMFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795911474; x=1796516274;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GoRcmJf4A5/2YRT4/zKBt3ZHmKSAhO5ZJ+RunWJN3eE=;
        b=FGe9/HphgsEcQfzaMg3EruHfwRyzIAw1Keyei1fdNXi0TREye46pFNhpFk8bZkCjpx
         LRRiuaBB1nvVgx1rg14qUgQJEWOPfuyTAqnVDnNAJqREVqo3/FC7AnmBaUS0cZc1DDGL
         0EjRvXlSJRh/WeKEIjkQSdQ4y9uiq7y6NBruUBGxgbnT2H8Q/wCJt0efj261rrv3Liz5
         8oT6x8eCcv0WR7vFq8iBccB+/QuEfeVEI/1jf7XjwqOO4Q8hI/LP8M/SviJbo9JLsfq5
         BJ1s3mRE92eZNhMhd5bvSN4e+Jor/YBRlj9yq6TiqQeRZqnwYb62yS8wtfeQCPY6wpE/
         P9Yg==
X-Forwarded-Encrypted: i=1; AL+hErH4qrJbgCPEeoiN2r3zbM2ZkKT4HSWmBef5XMa0wTBcH2UKmzVAh/0K29k8hCzrYwUB2mVxxIk3zyEU@vger.kernel.org
X-Gm-Message-State: APuU4Z+tOIXlIrYGgnUDYifilR8167MZtdFgHHWHilnvOL1TbgxvbssY
	tAYlx6EPkoH2QjW7tOOd1OwOBHfG3n0ebrvRfqxyIa/U0Q7H7TJh19Wu9yt1lG6Tb1Q=
X-Gm-Gg: AZFdTZe94ixybUdlP+bUOo4WmPUrJIOW7bryzEevCNotLOh5euc8W8fSbKDDClvw/gg
	yU60xAyz+2ZIegnLAuaAZYHWdaS3lUJ/7cmpz21bbg2C5UCsfvQ1rkxbsRjwqmD+3ymnx9caDG3
	HGv8gCB3bl9lVNtGDv2iPz0ecN47XQJlMUzUPVFreMVywTdTy/8DkX9o2KB3djKhZXUKx4s5MIv
	y6Dn3pvUkaFvz3Yp0Mzvc9zHb7NE61OFLeg0AIWYl5zh90t0BNf31HamCtOdRX56vhOkCD5JYfe
	1YJar9Y8wPDl4U4k7jeCb4aKj+gbQJtWluBlv9UnDDXK8PC5P1UOKUEpYLw+jnGmrNEH2ETA0kY
	6S9p+oK7iWYTZbPmaM9bcIEaS2xmfbDnXpyuTfarC1NsBFhtWu8uVhNoeUwS1JZCV8mfcXUZplP
	lXNU/PshALelCjRwBapJoQ3oKY1GcX7z6AE+3/zVPiQCzkHNW5x8dp43Yfja+lXIVdRFXHN04rw
	RJQqT4vtBiSfFbkyrqdsiU3bKAW8ey86IFTsVmYj3WzWVGD32t717qLoZyFpJ/FAM9P/GIDJaaN
	mPx9NqE5uGpXG13QgmqAgm9Pk86PiiovNsDU59Wk8FWo6vve23tvrR0beQh7XapEzcXkk8ZgYyK
	ighM=
X-Received: by 2002:a05:620a:1d05:b0:949:744e:12f2 with SMTP id af79cd13be357-949ba99cd87mr5586202185a.22.1795911474254;
        Sat, 28 Nov 2026 16:17:54 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:3c29:a645:a023:b4a7])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb0354a9sm2191767985a.5.2026.11.28.16.17.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 16:17:54 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH v2 scsi-fixes] scsi: target: iscsi: Fix the Discovery session opcode check
Date: Sat, 28 Nov 2026 19:17:52 -0500
Message-ID: <20261129001752.78860-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128191735.30260-1-bugs@stellman-greene.com>
References: <20261128191735.30260-1-bugs@stellman-greene.com>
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

From: Andrew Stellman <astellman@stellman-greene.com>

RFC 7143 section 4.3 limits a Discovery session to Text and Logout
requests. The TCP and cxgbit receive loops check this with bit tests,
which pass any opcode with bit 0x04 set, so a Data-Out PDU (0x05) sent
in a Discovery session passes the check and reaches the Data-Out
handler.

Compare the masked opcode with ISCSI_OP_TEXT and ISCSI_OP_LOGOUT
instead. This changes existing behaviour: in a Discovery session,
Data-Out and the other opcodes with bit 0x04 set now take the existing
illegal-opcode reject path. The check still applies only to Discovery
sessions.

On TCP, a header that fails its HeaderDigest check is overwritten with
0xff so that it hits the default case of the opcode switch. Skip the
Discovery check for that header, so it still gets there instead of
being rejected as an illegal Discovery opcode. cxgbit handles header
CRC errors before its Discovery check.

Tested over TCP on mainline in an arm64 QEMU KASAN guest. With the
fix, a Data-Out sent after a Discovery login was rejected at the
Discovery check, a header with a bad HeaderDigest in a Discovery
session still closed the connection (ERL=0), and a SendTargets Text
request got a Text Response. The cxgbit change was compiled but not
run.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex) and this changelog with
Claude Opus 5.5, and both were reviewed by me.

Fixes: e48354ce078c ("iscsi-target: Add iSCSI fabric support for target v4.1")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v2: Skip the Discovery check for a header that failed its HeaderDigest
check, so it reaches the default case of the opcode switch as it did
before v1 (reported by Sashiko). The cxgbit hunk is unchanged.

With v1 in the same setup, the bad HeaderDigest header was logged as
an illegal Discovery opcode 0x3f in all four runs, and in two of them
a Reject carrying the 0xff header reached the initiator.

v1: https://lore.kernel.org/target-devel/20261128191735.30260-1-bugs@stellman-greene.com/

A reproducer is available on request.

 drivers/target/iscsi/cxgbit/cxgbit_target.c | 3 +--
 drivers/target/iscsi/iscsi_target.c         | 8 +++++---
 2 files changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/target/iscsi/cxgbit/cxgbit_target.c b/drivers/target/iscsi/cxgbit/cxgbit_target.c
index 3698f2eb097e37..79fc3ff458dc34 100644
--- a/drivers/target/iscsi/cxgbit/cxgbit_target.c
+++ b/drivers/target/iscsi/cxgbit/cxgbit_target.c
@@ -1301,8 +1301,7 @@ static int cxgbit_rx_opcode(struct cxgbit_sock *csk)
 	opcode = hdr->opcode & ISCSI_OPCODE_MASK;
 
 	if (conn->sess->sess_ops->SessionType &&
-	    ((!(opcode & ISCSI_OP_TEXT)) ||
-	     (!(opcode & ISCSI_OP_LOGOUT)))) {
+	    opcode != ISCSI_OP_TEXT && opcode != ISCSI_OP_LOGOUT) {
 		pr_err("Received illegal iSCSI Opcode: 0x%02x"
 			" while in Discovery Session, rejecting.\n", opcode);
 		iscsit_add_reject(conn, ISCSI_REASON_PROTOCOL_ERROR,
diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index 03d618cd767218..6cdee9c5ea0a5b 100644
--- a/drivers/target/iscsi/iscsi_target.c
+++ b/drivers/target/iscsi/iscsi_target.c
@@ -4010,6 +4010,7 @@ static void iscsit_get_rx_pdu(struct iscsit_conn *conn)
 	int ret;
 	u8 *buffer, *tmp_buf, opcode;
 	u32 checksum = 0, digest = 0;
+	bool bad_hdr_digest;
 	struct iscsi_hdr *hdr;
 	struct kvec iov;
 
@@ -4024,6 +4025,7 @@ static void iscsit_get_rx_pdu(struct iscsit_conn *conn)
 		 */
 		iscsit_thread_check_cpumask(conn, current, 0);
 
+		bad_hdr_digest = false;
 		memset(&iov, 0, sizeof(struct kvec));
 
 		iov.iov_base	= buffer;
@@ -4075,6 +4077,7 @@ static void iscsit_get_rx_pdu(struct iscsit_conn *conn)
 				 * hit default in the switch below.
 				 */
 				memset(buffer, 0xff, ISCSI_HDR_LEN);
+				bad_hdr_digest = true;
 				atomic_long_inc(&conn->sess->conn_digest_errors);
 			} else {
 				pr_debug("Got HeaderDigest CRC32C"
@@ -4087,9 +4090,8 @@ static void iscsit_get_rx_pdu(struct iscsit_conn *conn)
 
 		opcode = buffer[0] & ISCSI_OPCODE_MASK;
 
-		if (conn->sess->sess_ops->SessionType &&
-		   ((!(opcode & ISCSI_OP_TEXT)) ||
-		    (!(opcode & ISCSI_OP_LOGOUT)))) {
+		if (!bad_hdr_digest && conn->sess->sess_ops->SessionType &&
+		    opcode != ISCSI_OP_TEXT && opcode != ISCSI_OP_LOGOUT) {
 			pr_err("Received illegal iSCSI Opcode: 0x%02x"
 			" while in Discovery Session, rejecting.\n", opcode);
 			iscsit_add_reject(conn, ISCSI_REASON_PROTOCOL_ERROR,
-- 
2.53.0

