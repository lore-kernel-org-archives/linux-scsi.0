Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797485560;
	b=nhuc4/MJc1G+msEMpWiFRXQWefBupdccoP1o9x549nVVYxhKWDDu3Py8drmpHJFQ1l4a
	 KpQzVt2Cc3YeIGeuvRFE7++7/Lqre/1E4TRHRmC1YJNllJDU2kmgRmu26gxA7hNPM/KLf
	 iQb97nI6j8QljiPtsYYO1qDMJ+nIInsRlmJvqJfU3LfvtH2tIHR9gZJ4+wF3YVHFnPFN0
	 OSIZ7xcFRlL0aja3YsvQjMlFv87RT0jUbEQ1iswLOuzwyZCzQjKmRBP3zb2WiAP8o4JA4
	 LH16z3wVy5K+4oamquJVwZZMIgh0qCX+7vpoClelKVGOVngi2qz/YqrNBicEt6yHhTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797485560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=RuBUBOE6aNczTD0PMAcpVZt1mVEKMfOKH/Kqd4m4kqU=;
	b=TcpmECHHHqwZPYm/5KAAV7wnNupg8mT9lwKZJYAn3GrF+fXR1rMcjyD/SP68axx3SWK2
	 d7c6MJxnpHGNxCcE9sZCzFwWMAz29vpXeoKVOEC83YkFnM+CSNAgK0BT2jS6P0AtHT047
	 z16CAZPvV3DumiRxj3EJebkGyQa+6ZGXt3oEmqfRaIGV+OyVrcQZz8A0jyXZly4Vi2Xm3
	 n9mw4bmyjgqL3roZUgb6fmqtX2vswdgPX+OYCOY8MQGB53p+DNUlFU771B6qvzgkQNMZr
	 ytKs3qljwFAani3KSO56qsh3KjfO9bAtROSedR/pgCN1Hl6BfDAHzM0+eCkhGU9F3iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wcg2EYPy;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC587606A681
	for <linux-scsi@vger.kernel.org>; Thu, 17 Dec 2026 05:32:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC587606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wcg2EYPy
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce1b9b956ecso181793a12.2
        for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 21:32:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797485559; x=1798090359; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RuBUBOE6aNczTD0PMAcpVZt1mVEKMfOKH/Kqd4m4kqU=;
        b=Wcg2EYPyw/F/LXj8cXMPZ3xDMjqPFDRGpiRgT+84g8Ivkt7eC1dEU/MeO8XaL0Zedu
         mgppaVNPLVoCgWOvKUag1yfs9gBOZned5WuJuQ8BPVSsLUXiasrTYb6ktUD1mjHAFAlV
         Ne5pIt09FfqouyxZUrINX9rvgXbkVcUaq4fEDndmUw1PlOLsSkQGS5pTUaivw44ueLzT
         qLnW8SPUel3DXBOYFu2p+8vcIcGUj/J46kXqlemf/V3c5Bv3ov1fQCbbIChXB1DJdyou
         SOyUx/wOZgEmg68jz+U0GyEmVAm5h3Iwx90mGGf2LENtx/NYZhS96eGaQgFuMJ74/Mjq
         X7Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797485559; x=1798090359;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RuBUBOE6aNczTD0PMAcpVZt1mVEKMfOKH/Kqd4m4kqU=;
        b=KjeG5I1Ccnlnu4sppepgWaw/lBp+Zlczy+HGigRpKDbVEbHDlQn+IcN19H7zGWrrBa
         KYsDI8l9hAnI7xsuPKp/pK5I8sZOopeGBE8lBOHICutmJv8c3G4RW6ZoRRn04AAs6F6l
         obo6wNb73wVD/Y+zj1Ckh2uNiQmwPDL+IpaOekOuD93KFMd7cY0WfzFA9DUWy4pjSD7g
         /X9a1ZhRjLIwI6+kdn0Zoo662ZpA7dwiwuzK5LoThqSQuJsUmbU1WajaRpHfHMSVJg6Q
         gpU8FzoPoobTiUsG9SiFuY2ZNX90GH5CyKeZEKoK9IoYpPx2JLN1419ggC0zESB+tjJF
         0Ikg==
X-Forwarded-Encrypted: i=1; AL+hErFu64KRvYJ4c05+2ArRUFezZQBDuHxGNw5CrMC5OmSLqjFyLhmySTa1akg51EtqVo+fY7fKY2zq29uF@vger.kernel.org
X-Gm-Message-State: AB4q+uGB4W828zgurK+myDBiAvHhvD8b6SwzuEDtuzxw03KW7lCw3kZ4
	1XcpKPhq/ASfc7K+NZI1RgEY8I+5CVOIsImr7ZRw40CU25EPWwTfVbsaIpqUCd6IeDM=
X-Gm-Gg: AZFdTZejv/FAQ1iBfivCnnXNLOWA+rK7eucX0dR8E2yBEfe/y9mXOjdUTXiZ/g7FKiM
	kDR8PAP1wzaVOJS5G/tomD54k4cUeRnsIBX3dlxqVhYXw6RXcpDlb/ct38UUhjlvs4ZFUm74HBv
	GLXglz/AhuVwJ7Q6BG23a9RTfDbDE4ZxSnqTMPxhtcW8ZVMJA9vNumgSZTuYaaconLYDGQIgi56
	O5CrbXA93pxyaAsg4V2HwSHRKnUigwkXIxeTiQ31+U44AheZ1zAkvVhXv1p+eMHPImUaOY735v8
	NW81cuiXItlB7AJ2YK7FWULRJ264gIZyKevSJk9FsHo+r+jsZWz+i0TtnsE2RFQV7FrafPjGzTt
	sANouDqpoA9MxKWmpDRCtYVkhXPze9WUlYzr3BBFeQ8Ar8vp+MNbsHYIAaUUBQUEOZ0DP7NnYsh
	81gx8gZ7oujBWWBHm9fiJQNXCZ/G2cPBT+8swt7uUQbbTZPycIOMfba88GBg0ub1rQw45H0Yws6
	lQnGUYSwx0HVhbvhROEhlzot+8pWAAuWCzvNoORrw67MSc7dTSFl4CkYAqyRjgbtvKeVmu/9/2L
	u+vIsQv+nwjwieIOz/zo0FRfQfBLOfZxpNpjWcqrV+7G5BAfuuPjm7BC6Y+f9fT+8WRm25OJzfe
	H6ZPBE9nQvEscvcHsiA==
X-Received: by 2002:a05:6a20:3d0d:b0:424:dd32:93b5 with SMTP id adf61e73a8af0-429eac9443cmr865728637.68.1797485559048;
        Wed, 16 Dec 2026 21:32:39 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841dd718sm15789297c88.14.2026.12.16.21.32.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:32:38 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v2 1/2] scsi: target: core: Check the I_T nexus registration for non-holders
Date: Thu, 17 Dec 2026 02:31:18 -0300
Message-ID: <f3fbb96c-199b-4a99-b57e-200455fb0078@gmail.com>
In-Reply-To: <362d9b46-7a57-41e6-baf8-d281479beced@gmail.com>
References: <2d7f0a3b-b11b-4787-aea3-b4aabdc0f495@gmail.com> <362d9b46-7a57-41e6-baf8-d281479beced@gmail.com>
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

core_scsi3_pr_seq_non_holder() decides whether a command from an I_T
nexus that does not hold the reservation comes from a registrant. Unless
the session belongs to the holder's initiator and has a different ISID,
it reads DEF_PR_REG_ACTIVE from the se_dev_entry. That flag is kept per
initiator ACL and LUN, so all sessions of one initiator share it, while
a registration belongs to one I_T nexus. For iSCSI the initiator port
includes the ISID, so two sessions of one initiator name are two
nexuses that register separately. With an initiator B that is not the
reservation holder:

 - once session B1 registers, session B2, which never registered, is
   treated as a registrant: under a Registrants Only or All Registrants
   reservation WRITE(10) from B2, and READ(10) under the Exclusive
   Access types, complete with GOOD instead of RESERVATION CONFLICT;

 - when B1 and B2 have both registered and B1 unregisters,
   __core_scsi3_free_registration() clears the flag, and B2 gets
   RESERVATION CONFLICT although it is still registered.

Reproduced with open-iscsi against a ramdisk LUN on v6.12.113, with and
without a backport of commit fb8fd1da808f ("scsi: target: core: Compare
all six ISID bytes when identifying a nexus"). Holder A uses one
initiator name, B1 and B2 a second one. Under each of the reservation
types 5 to 8, WRITE(10) from the unregistered B2 completed with GOOD,
and so did READ(10) under types 6 and 8. After B1 unregistered, the
still registered B2 got RESERVATION CONFLICT for WRITE(10) under all
four types and for READ(10) under types 6 and 8.

Add core_scsi3_nexus_registered(), which walks the registration list
under registration_lock with the matching rules of
__core_scsi3_locate_pr_reg(): a registration made without an ISID
matches every session of its ACL, one made with an ISID only the
session with that ISID. It compares the binary ISIDs that
target_scsi3_pr_reservation_check() already uses to recognise the
holder, so it builds no ISID text and takes no reference. Use it for
every non-holder, as was already done for the holder initiator's other
sessions, and drop the isid_mismatch argument that selected between the
two lookups. Look the registration up only in the branches of the
access check that read it, so commands decided without it, such as
INQUIRY or TEST UNIT READY, do not walk the list.

With this patch, B2 gets RESERVATION CONFLICT for WRITE(10) under types
5 to 8 and for READ(10) under types 6 and 8 until it registers, B1
keeps its access, and B2 keeps access after B1 unregisters. READ(10)
and WRITE(10) under Write Exclusive and Exclusive Access, and the
same-initiator cases, give the same results as before; other commands
whose handling depends on the registration, such as MODE SENSE under
Exclusive Access, are now also decided per I_T nexus.

Registrations made with ALL_TG_PT on the other target ports are stored
without an ISID and still match any session of their ACL; that is left
as it is. DEF_PR_REG_ACTIVE is no longer read; it is removed in the
next patch, kept here so the fix stays small for stable.

Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
Cc: stable@vger.kernel.org # 6.1.x: fb8fd1da808f: scsi: target: core: Compare all six ISID bytes when identifying a nexus
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_pr.c | 89 +++++++++++++++++++++------------
 1 file changed, 56 insertions(+), 33 deletions(-)

diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index 7b0a328766..b8f8f41aef 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -330,49 +330,67 @@ target_scsi2_reservation_reserve(struct se_cmd *cmd)
 }
 
 
+/*
+ * Return true if the I_T nexus of @cmd is registered with its device.  A
+ * registration matches like in __core_scsi3_locate_pr_reg(): one made
+ * without an ISID matches every session of its ACL, one made with an ISID
+ * only the session with that ISID.  The ISIDs are compared in binary, as
+ * target_scsi3_pr_reservation_check() does for the holder, so that no ISID
+ * text has to be built and no reference taken.  A session of a fabric
+ * without ->sess_get_initiator_sid() has no ISID and, as in
+ * core_scsi3_locate_pr_reg(), only matches registrations made without one.
+ *
+ * Called with dev->dev_reservation_lock held.
+ */
+static bool core_scsi3_nexus_registered(struct se_cmd *cmd)
+{
+	struct t10_reservation *pr_tmpl = &cmd->se_dev->t10_pr;
+	struct se_session *sess = cmd->se_sess;
+	struct se_node_acl *nacl = sess->se_node_acl;
+	bool has_isid = !!nacl->se_tpg->se_tpg_tfo->sess_get_initiator_sid;
+	struct t10_pr_registration *pr_reg;
+	bool registered = false;
+
+	spin_lock(&pr_tmpl->registration_lock);
+	list_for_each_entry(pr_reg, &pr_tmpl->registration_list, pr_reg_list) {
+		if (pr_reg->pr_reg_nacl != nacl)
+			continue;
+		if (!pr_reg->isid_present_at_reg ||
+		    (has_isid &&
+		     pr_reg->pr_reg_bin_isid == sess->sess_bin_isid)) {
+			registered = true;
+			break;
+		}
+	}
+	spin_unlock(&pr_tmpl->registration_lock);
+
+	return registered;
+}
+
 /*
  * Begin SPC-3/SPC-4 Persistent Reservations emulation support
  *
  * This function is called by those initiator ports who are *NOT*
  * the active PR reservation holder when a reservation is present.
  */
-static int core_scsi3_pr_seq_non_holder(struct se_cmd *cmd, u32 pr_reg_type,
-					bool isid_mismatch)
+static int core_scsi3_pr_seq_non_holder(struct se_cmd *cmd, u32 pr_reg_type)
 {
 	unsigned char *cdb = cmd->t_task_cdb;
 	struct se_session *se_sess = cmd->se_sess;
-	struct se_node_acl *nacl = se_sess->se_node_acl;
 	int other_cdb = 0;
-	int registered_nexus = 0, ret = 1; /* Conflict by default */
+	int ret = 1; /* Conflict by default */
+	/*
+	 * Whether this I_T nexus is registered, or -1 until it is looked up.
+	 * Registrations belong to an I_T nexus, not to the initiator ACL that
+	 * all sessions of an initiator share, so look it up through the
+	 * session, and only for the commands that depend on it.
+	 */
+	int registered_nexus = -1;
 	int all_reg = 0, reg_only = 0; /* ALL_REG, REG_ONLY */
 	int we = 0; /* Write Exclusive */
 	int legacy = 0; /* Act like a legacy device and return
 			 * RESERVATION CONFLICT on some CDBs */
 
-	if (isid_mismatch) {
-		struct t10_pr_registration *pr_reg;
-
-		/*
-		 * Another I_T nexus of the holder's initiator.  DEF_PR_REG_ACTIVE
-		 * is shared by all of its sessions, so look for a registration
-		 * made through this one.
-		 */
-		pr_reg = core_scsi3_locate_pr_reg(cmd->se_dev, nacl, se_sess);
-		if (pr_reg) {
-			registered_nexus = 1;
-			core_scsi3_put_pr_reg(pr_reg);
-		}
-	} else {
-		struct se_dev_entry *se_deve;
-
-		rcu_read_lock();
-		se_deve = target_nacl_find_deve(nacl, cmd->orig_fe_lun);
-		if (se_deve)
-			registered_nexus = test_bit(DEF_PR_REG_ACTIVE,
-						    &se_deve->deve_flags);
-		rcu_read_unlock();
-	}
-
 	switch (pr_reg_type) {
 	case PR_TYPE_WRITE_EXCLUSIVE:
 		we = 1;
@@ -409,6 +427,7 @@ static int core_scsi3_pr_seq_non_holder(struct se_cmd *cmd, u32 pr_reg_type,
 	 */
 	switch (cdb[0]) {
 	case SECURITY_PROTOCOL_IN:
+		registered_nexus = core_scsi3_nexus_registered(cmd);
 		if (registered_nexus)
 			return 0;
 		ret = (we) ? 0 : 1;
@@ -422,6 +441,7 @@ static int core_scsi3_pr_seq_non_holder(struct se_cmd *cmd, u32 pr_reg_type,
 			ret = 1;
 			break;
 		}
+		registered_nexus = core_scsi3_nexus_registered(cmd);
 		if (registered_nexus) {
 			ret = 0;
 			break;
@@ -438,6 +458,7 @@ static int core_scsi3_pr_seq_non_holder(struct se_cmd *cmd, u32 pr_reg_type,
 		case PRO_CLEAR:
 		case PRO_PREEMPT:
 		case PRO_PREEMPT_AND_ABORT:
+			registered_nexus = core_scsi3_nexus_registered(cmd);
 			ret = (registered_nexus) ? 0 : 1;
 			break;
 		case PRO_REGISTER:
@@ -449,6 +470,7 @@ static int core_scsi3_pr_seq_non_holder(struct se_cmd *cmd, u32 pr_reg_type,
 			ret = 1;
 			break;
 		case PRO_RELEASE:
+			registered_nexus = core_scsi3_nexus_registered(cmd);
 			ret = (registered_nexus) ? 0 : 1;
 			break;
 		default:
@@ -473,6 +495,7 @@ static int core_scsi3_pr_seq_non_holder(struct se_cmd *cmd, u32 pr_reg_type,
 	case MAINTENANCE_IN:
 		switch (cdb[1] & 0x1f) {
 		case MI_MANAGEMENT_PROTOCOL_IN:
+			registered_nexus = core_scsi3_nexus_registered(cmd);
 			if (registered_nexus) {
 				ret = 0;
 				break;
@@ -485,6 +508,7 @@ static int core_scsi3_pr_seq_non_holder(struct se_cmd *cmd, u32 pr_reg_type,
 				ret = 1;
 				break;
 			}
+			registered_nexus = core_scsi3_nexus_registered(cmd);
 			if (registered_nexus) {
 				ret = 0;
 				break;
@@ -530,6 +554,8 @@ static int core_scsi3_pr_seq_non_holder(struct se_cmd *cmd, u32 pr_reg_type,
 
 		return ret;
 	}
+	if (registered_nexus < 0)
+		registered_nexus = core_scsi3_nexus_registered(cmd);
 	/*
 	 * Check if write exclusive initiator ports *NOT* holding the
 	 * WRITE_EXCLUSIVE_* reservation.
@@ -606,7 +632,6 @@ target_scsi3_pr_reservation_check(struct se_cmd *cmd)
 	struct se_device *dev = cmd->se_dev;
 	struct se_session *sess = cmd->se_sess;
 	u32 pr_reg_type;
-	bool isid_mismatch = false;
 
 	if (!dev->dev_pr_res_holder)
 		return 0;
@@ -618,16 +643,14 @@ target_scsi3_pr_reservation_check(struct se_cmd *cmd)
 
 	if (dev->dev_pr_res_holder->isid_present_at_reg) {
 		if (dev->dev_pr_res_holder->pr_reg_bin_isid !=
-		    sess->sess_bin_isid) {
-			isid_mismatch = true;
+		    sess->sess_bin_isid)
 			goto check_nonholder;
-		}
 	}
 
 	return 0;
 
 check_nonholder:
-	if (core_scsi3_pr_seq_non_holder(cmd, pr_reg_type, isid_mismatch))
+	if (core_scsi3_pr_seq_non_holder(cmd, pr_reg_type))
 		return TCM_RESERVATION_CONFLICT;
 	return 0;
 }
-- 
2.55.0

