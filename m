Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436429;
	b=d2RotRdGmhKSWluxRLoky36kFxKOO421TFGF5tY1PiCQWg2F+dcYdp9RD7XSWAZYfeIs
	 6j0y8Ucd/vVpo19/4t+nRGZu/rzzvrLgu/ka/1Jr2uis5nX1hg2SxCn4EtckFxnBJYkzH
	 yvYT655ak/GpohdJBz1hN6yazGrs7VneSjKEZoExaxmpeowS1KBHYNQ1tKmeXE7cX9xCJ
	 ihWwxIOKiuPeA0uTqJPM0YPQcXNqspTvkMQWbLWhcv/uof1SUMZBneIozCtr8A2sZ31re
	 NSyq8vlKcmbwHOErkNtkwdBoKrHP0ozrm0EihVFfpvwxeDIcC3vu+u5Ujs4XFaBCR/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436429;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5ztTVBLG994O9c2hCa/ZH3pG4SWBYmF62xEE4SXRJS8=;
	b=Ida22xOCC91DdkHoklkmgBujWMoT9H7ThLYEIHCGVakKSO4vkm488pNPUtXOLjAyNwp/
	 QRSD8GaJlG4kQFECDhr6UCggNFWLERNRJD0r8JE2esGNvadyuyCiJRz0ls7AJbILb3+uw
	 CTuZICTGnrqbJV1WO0HBCM23sU3jkEiPGhrWtRpRZIpjchW2CgkVjLR0W5bB+Ue72XVNC
	 h9x71ZXbtnASZLdokAyjBTmIQhoPPO+OjI50WWqXd/ZxxpGw69TRnJCdb3Ye1CwkOosXQ
	 xVa5ocE2PfaSVxubbxTUWBM7CZEnUtcqeS8j+lu04Y5U0LNMD3meIdHfx8+3wl1MiKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MY8mclJG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF239606A31D;
	Wed, 16 Dec 2026 15:53:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MY8mclJG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0013A1F00936;
	Wed, 16 Dec 2026 15:53:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436429;
	bh=5ztTVBLG994O9c2hCa/ZH3pG4SWBYmF62xEE4SXRJS8=;
	h=From:To:Cc:Subject:Date;
	b=MY8mclJGrq7ElHbtClyDE5TP7coCbGQ1lLnxPk43BD5S6YIG4liVq052kIkKQq6+f
	 9DfCflb+1VLu65oo9i0AHwtGO1ckoWGgPwylidyv/nXyCTVZqebv3luTJdKeoAq6r4
	 EWaXCfLIbafH35askmTqgEuPeqd64fJKQ8UOCbnIBt/QYF85dbDYpql0JTwQ88FfWB
	 M/+bn714HdxC5vhpcb4o16kz9Ad4xSb6haPeGJ9GlQzgcVt2WDG+84kq8P9NdF8h2f
	 MyfZ2DsjxAd4MqfNktjjvZAPpGHSLFpCchBj7WVEsPDHfoW9PO22Fz9GyjbnU5dQAB
	 1wqrHG5H2rLKg==
From: Sasha Levin <sashal@kernel.org>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Hannes Reinecke <hare@suse.de>,
	linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org
Subject: [PATCH] scsi: target: iscsi: Fix sleeping in atomic context in SendTargets
Date: Wed, 16 Dec 2026 10:53:47 -0500
Message-ID: <20261216155347.895715-1-sashal@kernel.org>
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

A SendTargets discovery request calls mutex_lock() in atomic context
when a portal group has demo_mode_discovery set to 0 and
generate_node_acls left at its default of 0.
iscsit_build_sendtargets_response() walks the targets and their portal
groups under the spinlocks tiqn_lock and tiqn->tiqn_tpg_lock, and for
such a portal group it calls target_tpg_has_node_acl(), which takes the
mutex acl_node_mutex. On kernels with CONFIG_DEBUG_ATOMIC_SLEEP such a
request hits "BUG: sleeping function called from invalid context", and
lockdep reports:

  [ BUG: Invalid wait context ]
  7.4.0-rc7+ #1 Tainted: G        W
  -----------------------------
  iscsi_ttx/3334 is trying to lock:
  ffff88810f468108 (&se_tpg->acl_node_mutex){....}-{4:4}, at: target_tpg_has_node_acl+0x27/0xd0 [target_core_mod]
  other info that might help us debug this:
  context-{5:5}
  locks held by iscsi_ttx/3334: 2, on CPU#0:
   #0: ffffffffc0099a78 (tiqn_lock){+.+.}-{3:3}, at: iscsit_build_sendtargets_response.constprop.0+0x24f/0x9d0 [iscsi_target_mod]
   #1: ffff88810f46a170 (&tiqn->tiqn_tpg_lock){+.+.}-{3:3}, at: iscsit_build_sendtargets_response.constprop.0+0x3d4/0x9d0 [iscsi_target_mod]
  [...]
  Call Trace:
   target_tpg_has_node_acl+0x27/0xd0 [target_core_mod]
   iscsit_build_sendtargets_response.constprop.0+0x80d/0x9d0 [iscsi_target_mod]
   iscsit_build_text_rsp+0xa4/0x880 [iscsi_target_mod]
   iscsit_response_queue+0x6a1/0x1640 [iscsi_target_mod]
   iscsi_target_tx_thread+0x3fc/0x710 [iscsi_target_mod]
   kthread+0x35f/0x460

If the mutex is contended, the TX thread can schedule while holding
both spinlocks, and logins and other discovery requests spin on
tiqn_lock meanwhile.

Any initiator that can open a discovery session triggers this once an
administrator has set demo_mode_discovery to 0, which is the setting
that hides targets from initiators without an ACL.

All users of the two locks run in process context (configfs, the login
thread and the TX thread) and none of them holds another spinlock when
taking them, so turn both into mutexes. iscsit_add_tiqn() allocated its
IDR entry under idr_preload(), which disables preemption; allocate with
GFP_KERNEL under the mutex instead. Also drop the unused extern
declaration of tiqn_lock in iscsi_target_util.c.

Found with slockdep.

Fixes: 403edd78a285 ("target: Convert se_tpg->acl_node_lock to ->acl_node_mutex")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/target/iscsi/iscsi_target.c      | 37 +++++++++++-------------
 drivers/target/iscsi/iscsi_target_tpg.c  | 26 ++++++++---------
 drivers/target/iscsi/iscsi_target_util.c |  1 -
 include/target/iscsi/iscsi_target_core.h |  3 +-
 4 files changed, 32 insertions(+), 35 deletions(-)

diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index 2b4956f46c132..02277d19ab70f 100644
--- a/drivers/target/iscsi/iscsi_target.c
+++ b/drivers/target/iscsi/iscsi_target.c
@@ -46,7 +46,7 @@
 
 static LIST_HEAD(g_tiqn_list);
 static LIST_HEAD(g_np_list);
-static DEFINE_SPINLOCK(tiqn_lock);
+static DEFINE_MUTEX(tiqn_lock);
 static DEFINE_MUTEX(np_lock);
 
 static struct idr tiqn_idr;
@@ -67,7 +67,7 @@ struct iscsi_tiqn *iscsit_get_tiqn_for_login(unsigned char *buf)
 {
 	struct iscsi_tiqn *tiqn = NULL;
 
-	spin_lock(&tiqn_lock);
+	mutex_lock(&tiqn_lock);
 	list_for_each_entry(tiqn, &g_tiqn_list, tiqn_list) {
 		if (!strcmp(tiqn->tiqn, buf)) {
 
@@ -75,13 +75,13 @@ struct iscsi_tiqn *iscsit_get_tiqn_for_login(unsigned char *buf)
 			if (tiqn->tiqn_state == TIQN_STATE_ACTIVE) {
 				tiqn->tiqn_access_count++;
 				spin_unlock(&tiqn->tiqn_state_lock);
-				spin_unlock(&tiqn_lock);
+				mutex_unlock(&tiqn_lock);
 				return tiqn;
 			}
 			spin_unlock(&tiqn->tiqn_state_lock);
 		}
 	}
-	spin_unlock(&tiqn_lock);
+	mutex_unlock(&tiqn_lock);
 
 	return NULL;
 }
@@ -129,29 +129,26 @@ struct iscsi_tiqn *iscsit_add_tiqn(unsigned char *buf)
 	INIT_LIST_HEAD(&tiqn->tiqn_list);
 	INIT_LIST_HEAD(&tiqn->tiqn_tpg_list);
 	spin_lock_init(&tiqn->tiqn_state_lock);
-	spin_lock_init(&tiqn->tiqn_tpg_lock);
+	mutex_init(&tiqn->tiqn_tpg_lock);
 	spin_lock_init(&tiqn->sess_err_stats.lock);
 	spin_lock_init(&tiqn->login_stats.lock);
 	spin_lock_init(&tiqn->logout_stats.lock);
 
 	tiqn->tiqn_state = TIQN_STATE_ACTIVE;
 
-	idr_preload(GFP_KERNEL);
-	spin_lock(&tiqn_lock);
+	mutex_lock(&tiqn_lock);
 
-	ret = idr_alloc(&tiqn_idr, NULL, 0, 0, GFP_NOWAIT);
+	ret = idr_alloc(&tiqn_idr, NULL, 0, 0, GFP_KERNEL);
 	if (ret < 0) {
 		pr_err("idr_alloc() failed for tiqn->tiqn_index\n");
-		spin_unlock(&tiqn_lock);
-		idr_preload_end();
+		mutex_unlock(&tiqn_lock);
 		kfree(tiqn);
 		return ERR_PTR(ret);
 	}
 	tiqn->tiqn_index = ret;
 	list_add_tail(&tiqn->tiqn_list, &g_tiqn_list);
 
-	spin_unlock(&tiqn_lock);
-	idr_preload_end();
+	mutex_unlock(&tiqn_lock);
 
 	pr_debug("CORE[0] - Added iSCSI Target IQN: %s\n", tiqn->tiqn);
 
@@ -188,10 +185,10 @@ void iscsit_del_tiqn(struct iscsi_tiqn *tiqn)
 
 	iscsit_wait_for_tiqn(tiqn);
 
-	spin_lock(&tiqn_lock);
+	mutex_lock(&tiqn_lock);
 	list_del(&tiqn->tiqn_list);
 	idr_remove(&tiqn_idr, tiqn->tiqn_index);
-	spin_unlock(&tiqn_lock);
+	mutex_unlock(&tiqn_lock);
 
 	pr_debug("CORE[0] - Deleted iSCSI Target IQN: %s\n",
 			tiqn->tiqn);
@@ -3356,7 +3353,7 @@ iscsit_build_sendtargets_response(struct iscsit_cmd *cmd,
 		text_ptr += 1;
 	}
 
-	spin_lock(&tiqn_lock);
+	mutex_lock(&tiqn_lock);
 	list_for_each_entry(tiqn, &g_tiqn_list, tiqn_list) {
 		if ((cmd->cmd_flags & ICF_SENDTARGETS_SINGLE) &&
 		     strcmp(tiqn->tiqn, text_ptr)) {
@@ -3365,7 +3362,7 @@ iscsit_build_sendtargets_response(struct iscsit_cmd *cmd,
 
 		target_name_printed = 0;
 
-		spin_lock(&tiqn->tiqn_tpg_lock);
+		mutex_lock(&tiqn->tiqn_tpg_lock);
 		list_for_each_entry(tpg, &tiqn->tiqn_tpg_list, tpg_list) {
 
 			/* If demo_mode_discovery=0 and generate_node_acls=0
@@ -3403,7 +3400,7 @@ iscsit_build_sendtargets_response(struct iscsit_cmd *cmd,
 
 					if ((len + payload_len) > buffer_len) {
 						spin_unlock(&tpg->tpg_np_lock);
-						spin_unlock(&tiqn->tiqn_tpg_lock);
+						mutex_unlock(&tiqn->tiqn_tpg_lock);
 						end_of_buf = 1;
 						goto eob;
 					}
@@ -3432,7 +3429,7 @@ iscsit_build_sendtargets_response(struct iscsit_cmd *cmd,
 
 				if ((len + payload_len) > buffer_len) {
 					spin_unlock(&tpg->tpg_np_lock);
-					spin_unlock(&tiqn->tiqn_tpg_lock);
+					mutex_unlock(&tiqn->tiqn_tpg_lock);
 					end_of_buf = 1;
 					goto eob;
 				}
@@ -3448,7 +3445,7 @@ iscsit_build_sendtargets_response(struct iscsit_cmd *cmd,
 			}
 			spin_unlock(&tpg->tpg_np_lock);
 		}
-		spin_unlock(&tiqn->tiqn_tpg_lock);
+		mutex_unlock(&tiqn->tiqn_tpg_lock);
 eob:
 		if (end_of_buf) {
 			*completed = false;
@@ -3458,7 +3455,7 @@ iscsit_build_sendtargets_response(struct iscsit_cmd *cmd,
 		if (cmd->cmd_flags & ICF_SENDTARGETS_SINGLE)
 			break;
 	}
-	spin_unlock(&tiqn_lock);
+	mutex_unlock(&tiqn_lock);
 
 	cmd->buf_ptr = payload;
 
diff --git a/drivers/target/iscsi/iscsi_target_tpg.c b/drivers/target/iscsi/iscsi_target_tpg.c
index 99772364c88ef..3fee9681398b8 100644
--- a/drivers/target/iscsi/iscsi_target_tpg.c
+++ b/drivers/target/iscsi/iscsi_target_tpg.c
@@ -128,7 +128,7 @@ struct iscsi_portal_group *iscsit_get_tpg_from_np(
 	struct iscsi_portal_group *tpg = NULL;
 	struct iscsi_tpg_np *tpg_np;
 
-	spin_lock(&tiqn->tiqn_tpg_lock);
+	mutex_lock(&tiqn->tiqn_tpg_lock);
 	list_for_each_entry(tpg, &tiqn->tiqn_tpg_list, tpg_list) {
 
 		spin_lock(&tpg->tpg_state_lock);
@@ -144,13 +144,13 @@ struct iscsi_portal_group *iscsit_get_tpg_from_np(
 				*tpg_np_out = tpg_np;
 				kref_get(&tpg_np->tpg_np_kref);
 				spin_unlock(&tpg->tpg_np_lock);
-				spin_unlock(&tiqn->tiqn_tpg_lock);
+				mutex_unlock(&tiqn->tiqn_tpg_lock);
 				return tpg;
 			}
 		}
 		spin_unlock(&tpg->tpg_np_lock);
 	}
-	spin_unlock(&tiqn->tiqn_tpg_lock);
+	mutex_unlock(&tiqn->tiqn_tpg_lock);
 
 	return NULL;
 }
@@ -237,12 +237,12 @@ int iscsit_tpg_add_portal_group(struct iscsi_tiqn *tiqn, struct iscsi_portal_gro
 	tpg->tpg_state	= TPG_STATE_INACTIVE;
 	spin_unlock(&tpg->tpg_state_lock);
 
-	spin_lock(&tiqn->tiqn_tpg_lock);
+	mutex_lock(&tiqn->tiqn_tpg_lock);
 	list_add_tail(&tpg->tpg_list, &tiqn->tiqn_tpg_list);
 	tiqn->tiqn_ntpgs++;
 	pr_debug("CORE[%s]_TPG[%hu] - Added iSCSI Target Portal Group\n",
 			tiqn->tiqn, tpg->tpgt);
-	spin_unlock(&tiqn->tiqn_tpg_lock);
+	mutex_unlock(&tiqn->tiqn_tpg_lock);
 
 	return 0;
 err_out:
@@ -283,10 +283,10 @@ int iscsit_tpg_del_portal_group(
 	tpg->tpg_state = TPG_STATE_FREE;
 	spin_unlock(&tpg->tpg_state_lock);
 
-	spin_lock(&tiqn->tiqn_tpg_lock);
+	mutex_lock(&tiqn->tiqn_tpg_lock);
 	tiqn->tiqn_ntpgs--;
 	list_del(&tpg->tpg_list);
-	spin_unlock(&tiqn->tiqn_tpg_lock);
+	mutex_unlock(&tiqn->tiqn_tpg_lock);
 
 	pr_debug("CORE[%s]_TPG[%hu] - Deleted iSCSI Target Portal Group\n",
 			tiqn->tiqn, tpg->tpgt);
@@ -331,11 +331,11 @@ int iscsit_tpg_enable_portal_group(struct iscsi_portal_group *tpg)
 	tpg->tpg_state = TPG_STATE_ACTIVE;
 	spin_unlock(&tpg->tpg_state_lock);
 
-	spin_lock(&tiqn->tiqn_tpg_lock);
+	mutex_lock(&tiqn->tiqn_tpg_lock);
 	tiqn->tiqn_active_tpgs++;
 	pr_debug("iSCSI_TPG[%hu] - Enabled iSCSI Target Portal Group\n",
 			tpg->tpgt);
-	spin_unlock(&tiqn->tiqn_tpg_lock);
+	mutex_unlock(&tiqn->tiqn_tpg_lock);
 
 	return 0;
 
@@ -374,11 +374,11 @@ int iscsit_tpg_disable_portal_group(struct iscsi_portal_group *tpg, int force)
 	if (!tiqn || (tpg == iscsit_global->discovery_tpg))
 		return 0;
 
-	spin_lock(&tiqn->tiqn_tpg_lock);
+	mutex_lock(&tiqn->tiqn_tpg_lock);
 	tiqn->tiqn_active_tpgs--;
 	pr_debug("iSCSI_TPG[%hu] - Disabled iSCSI Target Portal Group\n",
 			tpg->tpgt);
-	spin_unlock(&tiqn->tiqn_tpg_lock);
+	mutex_unlock(&tiqn->tiqn_tpg_lock);
 
 	return 0;
 }
@@ -423,7 +423,7 @@ static bool iscsit_tpg_check_network_portal(
 	struct iscsi_np *np;
 	bool match = false;
 
-	spin_lock(&tiqn->tiqn_tpg_lock);
+	mutex_lock(&tiqn->tiqn_tpg_lock);
 	list_for_each_entry(tpg, &tiqn->tiqn_tpg_list, tpg_list) {
 
 		spin_lock(&tpg->tpg_np_lock);
@@ -440,7 +440,7 @@ static bool iscsit_tpg_check_network_portal(
 		if (match)
 			break;
 	}
-	spin_unlock(&tiqn->tiqn_tpg_lock);
+	mutex_unlock(&tiqn->tiqn_tpg_lock);
 
 	return match;
 }
diff --git a/drivers/target/iscsi/iscsi_target_util.c b/drivers/target/iscsi/iscsi_target_util.c
index c1888c42afdd5..f91457df88c91 100644
--- a/drivers/target/iscsi/iscsi_target_util.c
+++ b/drivers/target/iscsi/iscsi_target_util.c
@@ -29,7 +29,6 @@
 #include "iscsi_target.h"
 
 extern struct list_head g_tiqn_list;
-extern spinlock_t tiqn_lock;
 
 int iscsit_add_r2t_to_list(
 	struct iscsit_cmd *cmd,
diff --git a/include/target/iscsi/iscsi_target_core.h b/include/target/iscsi/iscsi_target_core.h
index 5cc688b3f7d14..4e2ddfdeddb0c 100644
--- a/include/target/iscsi/iscsi_target_core.h
+++ b/include/target/iscsi/iscsi_target_core.h
@@ -871,7 +871,8 @@ struct iscsi_tiqn {
 	struct list_head	tiqn_list;
 	struct list_head	tiqn_tpg_list;
 	spinlock_t		tiqn_state_lock;
-	spinlock_t		tiqn_tpg_lock;
+	/* protects tiqn_tpg_list, tiqn_ntpgs and tiqn_active_tpgs */
+	struct mutex		tiqn_tpg_lock;
 	struct se_wwn		tiqn_wwn;
 	struct iscsi_wwn_stat_grps tiqn_stat_grps;
 	int			tiqn_index;
-- 
2.53.0

