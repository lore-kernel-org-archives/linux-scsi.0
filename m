Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798880471;
	b=0MDrkoCdZXWg3p14XGGvcNResoUKIJJjZTRT9KFuzI0Ize6A3DXKyEPL83QF1reVJysn
	 gldfEDLDXJ9iP5v40dZjwZj3zToCoUswr24543uFYD60m7d8vZw8AWAm70VCsi1Gb8x/J
	 VHRyqe7OUHMqOj5Vn5LLahEtY0E6rD/jmy/oiyx7iQyVHHVHPOklDcKwzp3354IfySkIQ
	 4/Gb+VcMBNa445LgIegKqQYyV2juOCTfnTmuVR52CaM7lT70oWBE92Hx3m73tNyVMdAlH
	 n/yKtcZHoQYYvLUOUAYxSQx8OH2RLQXHtLYDV090UyW74laxhiKv/8A5bR4BEgUIPww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798880471;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=GkjrMQUdgkjkCSU1gm3CVy+hi1B0a1234LlpxhXLtmY=;
	b=BiErO+dLjBo3+6UccRI0TMjhwkcLwMa4whrEr29ty26WPjvudlEiAg7vPTNNJdCwaSq/
	 kvNHwigzqXB9uWFXni7i+N7312nLr9kyIv6wiyoFYWlQEf8UiJYKHYIZ/l79/wfEWl3jG
	 Qk3fzSGUfAhWebIhWzOOp4Pp5kQwApQGZh/prOW69QFiX0tz4FRgvxveuuydBf3xk9oyZ
	 VBFY2FV8WRZc/2Tz6pXkHfWDq1f7nlu70pvtaw+aBAybRHw8RnrAgNHPifs8mTbJECE4B
	 CRb9N6R+ptWk5fcFBeXBNS8ppmUEpWqZlgEK0noki7ZgujLPX9KgTOCSYlFld6IEkCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LkjNlC8T;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40C4B606A31F;
	Sat,  2 Jan 2027 09:01:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40C4B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=LkjNlC8T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Gk
	jrMQUdgkjkCSU1gm3CVy+hi1B0a1234LlpxhXLtmY=; b=LkjNlC8TuRHQ57pAEN
	Cf+dP3xycGTiDNDn8DgDnvjChtqu7sjzYvkke04nDi+SvitFBwdtM4FfgrNEIc6I
	sy/Z9IZ1NXmHsCm3X609SVW+7ctOGaX5/v2WEz874PvkkYcv8RnTw5hgpyJNJi8M
	gnfzQdM50zR14Sd35y7nACZBg=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3l8vCvDhrTdyPUA--.32813S2;
	Sat, 02 Jan 2027 17:00:51 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: mkp@kernel.org
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] scsi: target: core: keep dev_reservation_lock in REGISTER AND MOVE
Date: Sat,  2 Jan 2027 17:00:49 +0800
Message-ID: <20270102090049.3264550-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wD3l8vCvDhrTdyPUA--.32813S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxAFy3XF47Zr48Jw13XFy3twb_yoWrArWfpF
	WrWa42kas7GFW7urW5uF4kAry09a48GF43Cr4xXryIvrn8G34ayr12g3y3tFn8JF4kuFWj
	qFWqvryY93WDAFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Uv9aQUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7gNImGs4vMO+rQAA3C

core_scsi3_emulate_pro_register_and_move() drops
dev->dev_reservation_lock around core_scsi3_alloc_registration() and
re-acquires it afterwards. During that window, a concurrent RELEASE,
CLEAR, PREEMPT, or REGISTER can clear or replace
dev->dev_pr_res_holder, remove the newly added dest_pr_reg, or race on
dev->t10_pr.pr_generation++ inside __core_scsi3_add_registration().

Without holding dev->dev_reservation_lock continuously, the code can
dereference a NULL dest_pr_reg, pass a NULL holder to
__core_scsi3_complete_pro_release(), or overwrite a newly established
reservation holder.

Keep dev->dev_reservation_lock held across
__core_scsi3_alloc_registration() and __core_scsi3_add_registration().
With all_tg_pt set to 0 and a non-NULL dest_se_deve, allocation only
uses GFP_ATOMIC and takes no locks. __core_scsi3_add_registration()
with register_move set to 1 expects dev->dev_reservation_lock held and
acquires registration_lock in the standard order. Take the caller
pr_res_holders reference before publishing dest_pr_reg, removing the
second lookup, and snapshot pr_res_generation before unlocking.

Found by LLM-assisted static analysis.
Compile-tested with W=1 on x86_64; not tested on real hardware.

Fixes: 80bfdfa92481 ("target/pr: Use atomic bitop for se_dev_entry->deve_flags reservation check")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/target/target_core_pr.c | 25 +++++++++++++++----------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index ca1a2802aa22..e19f29f36929 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -3162,7 +3162,7 @@ core_scsi3_emulate_pro_register_and_move(struct se_cmd *cmd, u64 res_key,
 	unsigned char *buf;
 	unsigned char initiator_str[TRANSPORT_IQN_LEN];
 	char *iport_ptr = NULL, i_buf[PR_REG_ISID_ID_LEN] = { };
-	u32 tid_len, tmp_tid_len;
+	u32 tid_len, tmp_tid_len, pr_res_generation;
 	int new_reg = 0, type, scope, matching_iname;
 	sense_reason_t ret;
 	unsigned short rtpi;
@@ -3459,16 +3459,21 @@ core_scsi3_emulate_pro_register_and_move(struct se_cmd *cmd, u64 res_key,
 	if (!dest_pr_reg) {
 		struct se_lun *dest_lun = dest_se_deve->se_lun;
 
-		spin_unlock(&dev->dev_reservation_lock);
-		if (core_scsi3_alloc_registration(cmd->se_dev, dest_node_acl,
-					dest_lun, dest_se_deve, dest_se_deve->mapped_lun,
-					iport_ptr, sa_res_key, 0, aptpl, 2, 1)) {
+		dest_pr_reg =
+			__core_scsi3_alloc_registration(cmd->se_dev,
+							dest_node_acl,
+							dest_lun, dest_se_deve,
+							dest_se_deve->mapped_lun,
+							iport_ptr, sa_res_key,
+							0, aptpl);
+		if (!dest_pr_reg) {
+			spin_unlock(&dev->dev_reservation_lock);
 			ret = TCM_INSUFFICIENT_REGISTRATION_RESOURCES;
 			goto out;
 		}
-		spin_lock(&dev->dev_reservation_lock);
-		dest_pr_reg = __core_scsi3_locate_pr_reg(dev, dest_node_acl,
-						iport_ptr);
+		atomic_inc_mb(&dest_pr_reg->pr_res_holders);
+		__core_scsi3_add_registration(cmd->se_dev, dest_node_acl,
+					      dest_pr_reg, 2, 1);
 		new_reg = 1;
 	} else {
 		/*
@@ -3498,13 +3503,13 @@ core_scsi3_emulate_pro_register_and_move(struct se_cmd *cmd, u64 res_key,
 	 */
 	if (!new_reg)
 		dest_pr_reg->pr_res_generation = pr_tmpl->pr_generation++;
+	pr_res_generation = dest_pr_reg->pr_res_generation;
 	spin_unlock(&dev->dev_reservation_lock);
 
 	pr_debug("SPC-3 PR [%s] Service Action: REGISTER_AND_MOVE"
 		" created new reservation holder TYPE: %s on object RTPI:"
 		" %hu  PRGeneration: 0x%08x\n", dest_tf_ops->fabric_name,
-		core_scsi3_pr_dump_type(type), rtpi,
-		dest_pr_reg->pr_res_generation);
+		core_scsi3_pr_dump_type(type), rtpi, pr_res_generation);
 	pr_debug("SPC-3 PR Successfully moved reservation from"
 		" %s Fabric Node: %s%s -> %s Fabric Node: %s %s\n",
 		tf_ops->fabric_name, pr_reg_nacl->initiatorname,

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.43.0

