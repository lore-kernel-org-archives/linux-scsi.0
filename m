Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797378648;
	b=DXp7QHvHhLoCey2scZUfnQocc/PQ+pDxM1Z8h8R8sylas8niF687JtvGgW/iIVC8rHRi
	 +6I26cuvJFja0wEqcUAobvVGySYH5TZaUGnj4bEVwm3aIXajfP2c4lBMFbVZByG4eitMk
	 p2c9TwRzTq+cRj8yxvWa8BVPEwHk5ucdtjiVqfPdopMRR1KRPqRwnxan/iVOTCqwvGVyk
	 8CSbrrYFiApE9Sxmb5TVujNCgGx8SQFbrZ51z25TAh2bMccVv2r4La8Rs4t2asFFfBHaf
	 pTNE3WRPAxtA7UqoCnPFu5FqU0GJNMwPRXZWutn3cGFYBhAj7Z6YcDbtBLOsNMceaBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lk0khoNOFaxyINOz+cC1PgSFCyngJvE9y+ppKdwaxyU=;
	b=zn2dhGd0+HwF/mF01s6vCRXB7Qr/xfkRakr01TeOv4DoBc9rdkVw8XzsSEmPOYHIEt0I
	 r9jGSw5wKPRM3o9U8Trq3whtAdWTNT9BtdcNk9g3usrBmXK3KrqzZNI16tXhp1v8VAYku
	 N6z9O15zw37ns7YnGxMlVJpMRmdmqraiyZg04DhfJaNQpa9SEhr1HuH1FKtNcD+zaW01b
	 0k3OMn8DovzL6BEhrcCG615LeB3JOb/98cGzBecr5duHqr6c3QYReiy991PY+xvgr51HM
	 0GXoMUl8fsYea3v6k3b4iLRvMGR8drxaqA1Q7GxBaYEpnpBDEE+14RA6k0ddEEbdxVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lyoRHEzE;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7072B606A31D
	for <linux-scsi@vger.kernel.org>; Tue, 15 Dec 2026 23:50:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7072B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lyoRHEzE
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5cd9b3131so573405c88.1
        for <linux-scsi@vger.kernel.org>; Tue, 15 Dec 2026 15:50:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797378646; x=1797983446; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lk0khoNOFaxyINOz+cC1PgSFCyngJvE9y+ppKdwaxyU=;
        b=lyoRHEzEgCW9ztDniocjPU8BsVuafX6r2WPjPFGJFP83t+1ETNWSv4Fo1bb6rC5Gas
         3QF4wMe7xp/wlmOiVXJ+GbbwMUbaxmKdWicVXKrotm+ZOywE4T+H4FodEu1Adqdjn7lN
         bvFiUrjNSncayvH/LSMBz56LeMlx+W36p47TQ86uVdPH4E6nQGklMKcmw0uHa4lBsG+R
         eEvfg9N3OLzBIz3DgiF3vweSCy0xy8+JffQpNmuu+bsmAVi44sRUhFyuwuWcKC/gyURR
         M0UOLOoMeq54Kd7X03aR1cTTcqiAxMfdaypmjZ+HnJFzSGRnzqtH772dpuk+RKt8K0KC
         qf3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378646; x=1797983446;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lk0khoNOFaxyINOz+cC1PgSFCyngJvE9y+ppKdwaxyU=;
        b=Q6suRNOrAf8sVwTXDOU/a3zmLixbaRgMyZZdRfliOsrqD1cD6VLc11GFB3JJ3PxkGF
         C+0Eu5ppAofoKVY1TNeRDDliWn1Q8DMWH1KThKqimmIMIJco/XnlKGzeuhykUp7/1s8+
         rWQAfB2xIZBoNBN5Ua3aJzczp/hIM8Ob3PrDMXgj5LGEa2AHClNHSIfPV+Qrwtf9H5Ix
         wrowWxgowOVckriD4e+/Ls14WRAEDpLqwXsBmwH8jzYa98BL/pBT03plhGsExVUSP2as
         9HlKg4cijAZNZcDgwRNxZR4LClYZuFLbtAuhnC/4/2TQfKmnjR0jEeOXRVy+//GlQNBn
         nXwA==
X-Forwarded-Encrypted: i=1; AL+hErEPsZJgc6lufVpLcIHbbm3QG46Pxx075W7KnjMB9K3v/piO+jCsR1cD1I6j7vYDGHMW2kZ4Sdoa0nlx@vger.kernel.org
X-Gm-Message-State: AB4q+uHiHVP58p0K01r8ORhpNBmpbjQ2TpA0qWhnfghIOggqubEKr9Lu
	ncDGbf7DLuvOJNX4SZmI68eCY6PobSW7ZP/w+AWtiTtccFESMom9q3MsqtXvFHpDr3w=
X-Gm-Gg: AZFdTZfFE9bcIEF5vl/6z8enktRtY28yn8KAwYMQYRy6qMyQFEPT7GUqylsAbTcJBvi
	zHtrEur/U2wcXv5xO3LL3PKdHZpcBbpGX7DsjQfQpytyX8Fj/a7wzxIbcLbw3i7m/MjE/EOOcO6
	k4VwgzMJZ8abAH/t67jnsTRMNQBS3uLYTl39Qur5U2UKn9ZrVtR/uos9DbUQ4x5c7nNVuq/pSPh
	0RiXXSVQL7xjnsprJiJpgHqh+rPYak9uP2TRt2E8VBm1IVtRRXkpXOgIFTM8MIEADYYu1rLo4Uq
	yQWGrHX6uGYpnQfPcZBycui8ChaxOwV8pF+ZecsamjreNJcAh2xCpXegkJM4bniOwiN+eCDkgWj
	7bT2ut8cvTqs2RS9XaJb0AvyyS0VXTn4f4q3ZvNeWDQbMfAEiKoMuKVSYsSqiM53+33GkmKJHvz
	3YuSI2oFn1QRrlJedcXVSZCQPHlyOVmgL5VKSE5fJ0VDYg0X+VAyED2Kwxm8FV8sIUHVX58grbw
	9axDr5h3cNfxqcfzpzBPZ/Lqo6c0sUJiE5syJte07aey3vz66nrf7R3p77QJiwSLZaIg0xczkSA
	aGrJ/JMKw8l0NSYj0+IfvNxqrI0+JPl34AiGU9RfPAnRGebEwF7va5cFzFkSNaVtfEuebFuac/K
	PLdA25wMhvDB8BcVrxg==
X-Received: by 2002:a05:7300:1149:10b0:386:bd8:7abb with SMTP id 5a478bee46e88-38a578d3591mr240495eec.11.1797378646199;
        Tue, 15 Dec 2026 15:50:46 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a64d9dsm7791667eec.23.2026.12.15.15.50.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:50:45 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH] scsi: target: core: Check the I_T nexus registration for non-holders
Date: Tue, 15 Dec 2026 20:50:09 -0300
Message-ID: <2d7f0a3b-b11b-4787-aea3-b4aabdc0f495@gmail.com>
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
types 5 to 8, WRITE(10) and READ(10) from the unregistered B2 completed
with GOOD; after B1 unregistered, WRITE(10) from the registered B2 got
RESERVATION CONFLICT under all four types.

Look up the registration of the session with core_scsi3_locate_pr_reg()
for every non-holder, as is already done for the holder initiator's
other sessions, and drop the isid_mismatch argument that selected
between the two lookups. core_scsi3_locate_pr_reg() matches a
registration made without an ISID for any session of its ACL, so
fabrics that do not report ISIDs keep their per-ACL behaviour.

With this patch, B2 gets RESERVATION CONFLICT for WRITE(10) under types
5 to 8 and for READ(10) under types 6 and 8 until it registers, B1
keeps its access, and B2 keeps access after B1 unregisters. READ(10)
and WRITE(10) under Write Exclusive and Exclusive Access, and the
same-initiator cases, give the same results as before; other commands
whose handling depends on the registration, such as MODE SENSE under
Exclusive Access, are now also decided per I_T nexus.

Registrations made with ALL_TG_PT on the other target ports are stored
without an ISID and still match any session of their ACL; that is left
as it is.

Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
Cc: stable@vger.kernel.org # 6.1.x: fb8fd1da808f: scsi: target: core: Compare all six ISID bytes when identifying a nexus
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_pr.c | 42 ++++++++++-----------------------
 1 file changed, 13 insertions(+), 29 deletions(-)

diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index 7b0a328766..376ed8cd4f 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -336,12 +336,12 @@ target_scsi2_reservation_reserve(struct se_cmd *cmd)
  * This function is called by those initiator ports who are *NOT*
  * the active PR reservation holder when a reservation is present.
  */
-static int core_scsi3_pr_seq_non_holder(struct se_cmd *cmd, u32 pr_reg_type,
-					bool isid_mismatch)
+static int core_scsi3_pr_seq_non_holder(struct se_cmd *cmd, u32 pr_reg_type)
 {
 	unsigned char *cdb = cmd->t_task_cdb;
 	struct se_session *se_sess = cmd->se_sess;
 	struct se_node_acl *nacl = se_sess->se_node_acl;
+	struct t10_pr_registration *pr_reg;
 	int other_cdb = 0;
 	int registered_nexus = 0, ret = 1; /* Conflict by default */
 	int all_reg = 0, reg_only = 0; /* ALL_REG, REG_ONLY */
@@ -349,28 +349,15 @@ static int core_scsi3_pr_seq_non_holder(struct se_cmd *cmd, u32 pr_reg_type,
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
+	/*
+	 * DEF_PR_REG_ACTIVE is kept per se_dev_entry, which all sessions of
+	 * an initiator share, so it cannot tell whether this I_T nexus is
+	 * registered.  Look for a registration made through this session.
+	 */
+	pr_reg = core_scsi3_locate_pr_reg(cmd->se_dev, nacl, se_sess);
+	if (pr_reg) {
+		registered_nexus = 1;
+		core_scsi3_put_pr_reg(pr_reg);
 	}
 
 	switch (pr_reg_type) {
@@ -606,7 +593,6 @@ target_scsi3_pr_reservation_check(struct se_cmd *cmd)
 	struct se_device *dev = cmd->se_dev;
 	struct se_session *sess = cmd->se_sess;
 	u32 pr_reg_type;
-	bool isid_mismatch = false;
 
 	if (!dev->dev_pr_res_holder)
 		return 0;
@@ -618,16 +604,14 @@ target_scsi3_pr_reservation_check(struct se_cmd *cmd)
 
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

